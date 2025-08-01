#!/bin/bash
# setup-auth.sh
# Sets up authentication for the Coaching724 application using Supabase
# This script is idempotent and can be run multiple times

set -e # Exit on error

echo "🔐 Setting up authentication for Coaching724..."

# Create auth context
if [ ! -f src/context/AuthContext.tsx ]; then
    echo "🔄 Creating auth context..."
    cat > src/context/AuthContext.tsx << EOF
import { createContext, useContext, useEffect, useState, ReactNode } from 'react'
import { Session, User } from '@supabase/supabase-js'
import { supabase } from '../services/supabase'

type AuthContextType = {
  session: Session | null
  user: User | null
  profile: any | null
  isLoading: boolean
  signUp: (email: string, password: string, metadata?: any) => Promise<any>
  signIn: (email: string, password: string) => Promise<any>
  signInWithProvider: (provider: 'google' | 'apple') => Promise<any>
  signInWithMagicLink: (email: string) => Promise<any>
  signOut: () => Promise<any>
  resetPassword: (email: string) => Promise<any>
  updatePassword: (password: string) => Promise<any>
  updateProfile: (profile: any) => Promise<any>
}

const AuthContext = createContext<AuthContextType | undefined>(undefined)

export function AuthProvider({ children }: { children: ReactNode }) {
  const [session, setSession] = useState<Session | null>(null)
  const [user, setUser] = useState<User | null>(null)
  const [profile, setProfile] = useState<any | null>(null)
  const [isLoading, setIsLoading] = useState<boolean>(true)

  useEffect(() => {
    // Get initial session
    supabase.auth.getSession().then(({ data: { session } }) => {
      setSession(session)
      setUser(session?.user ?? null)
      
      if (session?.user) {
        fetchProfile(session.user.id)
      } else {
        setIsLoading(false)
      }
    })

    // Listen for auth changes
    const { data: { subscription } } = supabase.auth.onAuthStateChange((_event, session) => {
      setSession(session)
      setUser(session?.user ?? null)
      
      if (session?.user) {
        fetchProfile(session.user.id)
      } else {
        setProfile(null)
        setIsLoading(false)
      }
    })

    // Cleanup function
    return () => {
      subscription.unsubscribe()
    }
  }, [])

  // Fetch user profile from profiles table
  const fetchProfile = async (userId: string) => {
    try {
      setIsLoading(true)
      const { data, error } = await supabase
        .from('profiles')
        .select('*')
        .eq('id', userId)
        .single()

      if (error) {
        console.error('Error fetching profile:', error)
      } else {
        setProfile(data)
      }
    } catch (error) {
      console.error('Error fetching profile:', error)
    } finally {
      setIsLoading(false)
    }
  }

  // Sign up with email and password
  const signUp = async (email: string, password: string, metadata?: any) => {
    try {
      const { data, error } = await supabase.auth.signUp({
        email,
        password,
        options: {
          data: metadata
        }
      })

      if (error) {
        throw error
      }

      return data
    } catch (error) {
      console.error('Error signing up:', error)
      throw error
    }
  }

  // Sign in with email and password
  const signIn = async (email: string, password: string) => {
    try {
      const { data, error } = await supabase.auth.signInWithPassword({
        email,
        password
      })

      if (error) {
        throw error
      }

      return data
    } catch (error) {
      console.error('Error signing in:', error)
      throw error
    }
  }

  // Sign in with OAuth provider
  const signInWithProvider = async (provider: 'google' | 'apple') => {
    try {
      const { data, error } = await supabase.auth.signInWithOAuth({
        provider
      })

      if (error) {
        throw error
      }

      return data
    } catch (error) {
      console.error(\`Error signing in with \${provider}:\`, error)
      throw error
    }
  }

  // Sign in with magic link
  const signInWithMagicLink = async (email: string) => {
    try {
      const { data, error } = await supabase.auth.signInWithOtp({
        email,
        options: {
          emailRedirectTo: window.location.origin
        }
      })

      if (error) {
        throw error
      }

      return data
    } catch (error) {
      console.error('Error sending magic link:', error)
      throw error
    }
  }

  // Sign out
  const signOut = async () => {
    try {
      const { error } = await supabase.auth.signOut()
      
      if (error) {
        throw error
      }
    } catch (error) {
      console.error('Error signing out:', error)
      throw error
    }
  }

  // Reset password (send password reset email)
  const resetPassword = async (email: string) => {
    try {
      const { data, error } = await supabase.auth.resetPasswordForEmail(email, {
        redirectTo: \`\${window.location.origin}/auth/update-password\`
      })

      if (error) {
        throw error
      }

      return data
    } catch (error) {
      console.error('Error resetting password:', error)
      throw error
    }
  }

  // Update password
  const updatePassword = async (password: string) => {
    try {
      const { data, error } = await supabase.auth.updateUser({
        password
      })

      if (error) {
        throw error
      }

      return data
    } catch (error) {
      console.error('Error updating password:', error)
      throw error
    }
  }

  // Update profile
  const updateProfile = async (profileData: any) => {
    try {
      if (!user) throw new Error('No user logged in')

      const { data, error } = await supabase
        .from('profiles')
        .update(profileData)
        .eq('id', user.id)
        .select()
        .single()

      if (error) {
        throw error
      }

      setProfile(data)
      return data
    } catch (error) {
      console.error('Error updating profile:', error)
      throw error
    }
  }

  const value = {
    session,
    user,
    profile,
    isLoading,
    signUp,
    signIn,
    signInWithProvider,
    signInWithMagicLink,
    signOut,
    resetPassword,
    updatePassword,
    updateProfile
  }

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>
}

export function useAuth() {
  const context = useContext(AuthContext)
  if (context === undefined) {
    throw new Error('useAuth must be used within an AuthProvider')
  }
  return context
}
EOF
else
    echo "✅ Auth context already exists"
fi

# Create auth hooks
mkdir -p src/hooks/auth
if [ ! -f src/hooks/auth/useRequireAuth.ts ]; then
    echo "🪝 Creating auth hooks..."
    cat > src/hooks/auth/useRequireAuth.ts << EOF
import { useEffect, useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { useAuth } from '../../context/AuthContext'
import { ROUTES } from '../../utils/constants'

export function useRequireAuth(redirectTo = ROUTES.AUTH.LOGIN) {
  const { user, isLoading } = useAuth()
  const navigate = useNavigate()
  const [isAuthorized, setIsAuthorized] = useState(false)

  useEffect(() => {
    if (!isLoading && !user) {
      // Redirect to login page if not authenticated
      navigate(redirectTo, { replace: true })
    } else if (!isLoading && user) {
      setIsAuthorized(true)
    }
  }, [user, isLoading, navigate, redirectTo])

  return { isAuthorized, isLoading, user }
}

export default useRequireAuth
EOF
    
    cat > src/hooks/auth/useRequireNoAuth.ts << EOF
import { useEffect, useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { useAuth } from '../../context/AuthContext'
import { ROUTES } from '../../utils/constants'

export function useRequireNoAuth(redirectTo = ROUTES.CLIENT.DASHBOARD) {
  const { user, isLoading } = useAuth()
  const navigate = useNavigate()
  const [isAuthorized, setIsAuthorized] = useState(false)

  useEffect(() => {
    if (!isLoading && user) {
      // Redirect to dashboard if already authenticated
      navigate(redirectTo, { replace: true })
    } else if (!isLoading && !user) {
      setIsAuthorized(true)
    }
  }, [user, isLoading, navigate, redirectTo])

  return { isAuthorized, isLoading }
}

export default useRequireNoAuth
EOF
    
    cat > src/hooks/auth/useRoleCheck.ts << EOF
import { useEffect, useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { useAuth } from '../../context/AuthContext'
import { ROUTES } from '../../utils/constants'

export type UserRole = 'admin' | 'coach' | 'client'

export function useRoleCheck(requiredRole: UserRole | UserRole[], redirectTo = ROUTES.CLIENT.DASHBOARD) {
  const { user, profile, isLoading } = useAuth()
  const navigate = useNavigate()
  const [hasRole, setHasRole] = useState(false)

  useEffect(() => {
    if (!isLoading && user && profile) {
      const userRole = profile.role as UserRole
      
      // Check if user has required role
      const isAuthorized = Array.isArray(requiredRole)
        ? requiredRole.includes(userRole)
        : userRole === requiredRole
      
      if (!isAuthorized) {
        // Redirect if user doesn't have the required role
        navigate(redirectTo, { replace: true })
      } else {
        setHasRole(true)
      }
    }
  }, [user, profile, isLoading, navigate, redirectTo, requiredRole])

  return { hasRole, isLoading, user, profile }
}

export default useRoleCheck
EOF
    
    # Update hooks index
    if [ -f src/hooks/index.ts ]; then
        echo "📝 Updating hooks index..."
        cat >> src/hooks/index.ts << EOF

// Auth Hooks
export { default as useRequireAuth } from './auth/useRequireAuth'
export { default as useRequireNoAuth } from './auth/useRequireNoAuth'
export { default as useRoleCheck } from './auth/useRoleCheck'
EOF
    fi
else
    echo "✅ Auth hooks already exist"
fi

# Create Supabase service
mkdir -p src/services/supabase
if [ ! -f src/services/supabase/index.ts ]; then
    echo "🔌 Creating Supabase service..."
    cat > src/services/supabase/index.ts << EOF
import { createClient } from '@supabase/supabase-js'
import { Database } from '../../types/supabase'

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL as string
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY as string

if (!supabaseUrl || !supabaseAnonKey) {
  console.error('Missing Supabase environment variables')
}

export const supabase = createClient<Database>(supabaseUrl, supabaseAnonKey)
EOF
else
    echo "✅ Supabase service already exists"
fi

# Create Supabase database types
mkdir -p src/types
if [ ! -f src/types/supabase.ts ]; then
    echo "📝 Creating Supabase database types..."
    cat > src/types/supabase.ts << EOF
export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export interface Database {
  public: {
    Tables: {
      profiles: {
        Row: {
          id: string
          created_at: string
          updated_at: string
          first_name: string | null
          last_name: string | null
          avatar_url: string | null
          bio: string | null
          role: 'admin' | 'coach' | 'client'
          phone: string | null
          timezone: string | null
          email: string
          is_active: boolean
          last_login: string | null
          stripe_customer_id: string | null
          onboarding_completed: boolean
        }
        Insert: {
          id: string
          created_at?: string
          updated_at?: string
          first_name?: string | null
          last_name?: string | null
          avatar_url?: string | null
          bio?: string | null
          role?: 'admin' | 'coach' | 'client'
          phone?: string | null
          timezone?: string | null
          email: string
          is_active?: boolean
          last_login?: string | null
          stripe_customer_id?: string | null
          onboarding_completed?: boolean
        }
        Update: {
          id?: string
          created_at?: string
          updated_at?: string
          first_name?: string | null
          last_name?: string | null
          avatar_url?: string | null
          bio?: string | null
          role?: 'admin' | 'coach' | 'client'
          phone?: string | null
          timezone?: string | null
          email?: string
          is_active?: boolean
          last_login?: string | null
          stripe_customer_id?: string | null
          onboarding_completed?: boolean
        }
      }
      coach_profiles: {
        Row: {
          id: string
          profile_id: string
          created_at: string
          updated_at: string
          specialties: string[] | null
          hourly_rate: number | null
          availability: Json | null
          years_experience: number | null
          education: Json[] | null
          certifications: Json[] | null
          rating: number | null
          bio: string | null
          stripe_account_id: string | null
          is_verified: boolean
        }
        Insert: {
          id?: string
          profile_id: string
          created_at?: string
          updated_at?: string
          specialties?: string[] | null
          hourly_rate?: number | null
          availability?: Json | null
          years_experience?: number | null
          education?: Json[] | null
          certifications?: Json[] | null
          rating?: number | null
          bio?: string | null
          stripe_account_id?: string | null
          is_verified?: boolean
        }
        Update: {
          id?: string
          profile_id?: string
          created_at?: string
          updated_at?: string
          specialties?: string[] | null
          hourly_rate?: number | null
          availability?: Json | null
          years_experience?: number | null
          education?: Json[] | null
          certifications?: Json[] | null
          rating?: number | null
          bio?: string | null
          stripe_account_id?: string | null
          is_verified?: boolean
        }
      }
      sessions: {
        Row: {
          id: string
          created_at: string
          updated_at: string
          client_id: string
          coach_id: string
          start_time: string
          end_time: string
          status: 'scheduled' | 'completed' | 'cancelled' | 'no_show'
          title: string | null
          description: string | null
          price: number | null
          payment_status: 'pending' | 'paid' | 'refunded' | 'failed'
          stripe_payment_id: string | null
          meeting_url: string | null
          notes: string | null
          recording_url: string | null
          feedback_rating: number | null
          feedback_comment: string | null
        }
        Insert: {
          id?: string
          created_at?: string
          updated_at?: string
          client_id: string
          coach_id: string
          start_time: string
          end_time: string
          status?: 'scheduled' | 'completed' | 'cancelled' | 'no_show'
          title?: string | null
          description?: string | null
          price?: number | null
          payment_status?: 'pending' | 'paid' | 'refunded' | 'failed'
          stripe_payment_id?: string | null
          meeting_url?: string | null
          notes?: string | null
          recording_url?: string | null
          feedback_rating?: number | null
          feedback_comment?: string | null
        }
        Update: {
          id?: string
          created_at?: string
          updated_at?: string
          client_id?: string
          coach_id?: string
          start_time?: string
          end_time?: string
          status?: 'scheduled' | 'completed' | 'cancelled' | 'no_show'
          title?: string | null
          description?: string | null
          price?: number | null
          payment_status?: 'pending' | 'paid' | 'refunded' | 'failed'
          stripe_payment_id?: string | null
          meeting_url?: string | null
          notes?: string | null
          recording_url?: string | null
          feedback_rating?: number | null
          feedback_comment?: string | null
        }
      }
      subscriptions: {
        Row: {
          id: string
          created_at: string
          updated_at: string
          user_id: string
          plan_id: string
          stripe_subscription_id: string
          status: 'active' | 'canceled' | 'past_due' | 'trialing' | 'unpaid'
          current_period_start: string
          current_period_end: string
          cancel_at_period_end: boolean
          canceled_at: string | null
          ended_at: string | null
          metadata: Json | null
        }
        Insert: {
          id?: string
          created_at?: string
          updated_at?: string
          user_id: string
          plan_id: string
          stripe_subscription_id: string
          status?: 'active' | 'canceled' | 'past_due' | 'trialing' | 'unpaid'
          current_period_start: string
          current_period_end: string
          cancel_at_period_end?: boolean
          canceled_at?: string | null
          ended_at?: string | null
          metadata?: Json | null
        }
        Update: {
          id?: string
          created_at?: string
          updated_at?: string
          user_id?: string
          plan_id?: string
          stripe_subscription_id?: string
          status?: 'active' | 'canceled' | 'past_due' | 'trialing' | 'unpaid'
          current_period_start?: string
          current_period_end?: string
          cancel_at_period_end?: boolean
          canceled_at?: string | null
          ended_at?: string | null
          metadata?: Json | null
        }
      }
      plans: {
        Row: {
          id: string
          created_at: string
          updated_at: string
          name: string
          description: string | null
          price: number
          currency: string
          interval: 'day' | 'week' | 'month' | 'year'
          interval_count: number
          stripe_price_id: string
          features: string[] | null
          is_active: boolean
          metadata: Json | null
        }
        Insert: {
          id?: string
          created_at?: string
          updated_at?: string
          name: string
          description?: string | null
          price: number
          currency: string
          interval: 'day' | 'week' | 'month' | 'year'
          interval_count: number
          stripe_price_id: string
          features?: string[] | null
          is_active?: boolean
          metadata?: Json | null
        }
        Update: {
          id?: string
          created_at?: string
          updated_at?: string
          name?: string
          description?: string | null
          price?: number
          currency?: string
          interval?: 'day' | 'week' | 'month' | 'year'
          interval_count?: number
          stripe_price_id?: string
          features?: string[] | null
          is_active?: boolean
          metadata?: Json | null
        }
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      [_ in never]: never
    }
  }
}
EOF
else
    echo "✅ Supabase database types already exist"
fi

# Install required packages
echo "📦 Installing authentication packages..."
pnpm add @supabase/supabase-js

# Create auth components
mkdir -p src/components/auth/LoginForm
if [ ! -f src/components/auth/LoginForm/LoginForm.tsx ]; then
    echo "🧩 Creating LoginForm component..."
    cat > src/components/auth/LoginForm/LoginForm.tsx << EOF
import React, { useState } from 'react'
import { Link } from 'react-router-dom'
import { useAuth } from '../../../context/AuthContext'
import { isValidEmail } from '../../../utils/validation'
import { ROUTES } from '../../../utils/constants'

export interface LoginFormProps {
  redirectTo?: string
  onSuccess?: () => void
  className?: string
}

export const LoginForm: React.FC<LoginFormProps> = ({
  redirectTo = ROUTES.CLIENT.DASHBOARD,
  onSuccess,
  className = '',
}) => {
  const { signIn, signInWithProvider, signInWithMagicLink } = useAuth()
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [isLoading, setIsLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [magicLinkSent, setMagicLinkSent] = useState(false)

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    
    if (!isValidEmail(email)) {
      setError('Please enter a valid email address')
      return
    }
    
    if (!password) {
      setError('Please enter your password')
      return
    }
    
    setIsLoading(true)
    setError(null)
    
    try {
      await signIn(email, password)
      if (onSuccess) {
        onSuccess()
      }
    } catch (error: any) {
      setError(error.message || 'Failed to sign in')
    } finally {
      setIsLoading(false)
    }
  }
  
  const handleMagicLinkSignIn = async () => {
    if (!isValidEmail(email)) {
      setError('Please enter a valid email address')
      return
    }
    
    setIsLoading(true)
    setError(null)
    
    try {
      await signInWithMagicLink(email)
      setMagicLinkSent(true)
    } catch (error: any) {
      setError(error.message || 'Failed to send magic link')
    } finally {
      setIsLoading(false)
    }
  }
  
  const handleProviderSignIn = async (provider: 'google' | 'apple') => {
    setIsLoading(true)
    setError(null)
    
    try {
      await signInWithProvider(provider)
    } catch (error: any) {
      setError(error.message || \`Failed to sign in with \${provider}\`)
      setIsLoading(false)
    }
  }
  
  if (magicLinkSent) {
    return (
      <div className="w-full max-w-md mx-auto p-6">
        <h2 className="text-2xl font-semibold mb-6 text-center">Check Your Email</h2>
        <p className="text-center mb-4">
          We've sent a magic link to <span className="font-medium">{email}</span>.
          Click the link in the email to sign in.
        </p>
        <button
          className="btn-ghost w-full mt-4"
          onClick={() => setMagicLinkSent(false)}
        >
          Back to Sign In
        </button>
      </div>
    )
  }
  
  return (
    <div className={\`w-full max-w-md mx-auto \${className}\`}>
      <h2 className="text-2xl font-semibold mb-6 text-center">Sign In</h2>
      
      {error && (
        <div className="bg-error/10 border border-error text-error p-3 rounded-lg mb-4">
          {error}
        </div>
      )}
      
      <form onSubmit={handleSubmit} className="space-y-4">
        <div className="form-control">
          <label htmlFor="email" className="label">
            Email
          </label>
          <input
            id="email"
            type="email"
            className="input"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            placeholder="your@email.com"
            disabled={isLoading}
            required
          />
        </div>
        
        <div className="form-control">
          <div className="flex justify-between items-center">
            <label htmlFor="password" className="label">
              Password
            </label>
            <Link
              to={ROUTES.AUTH.FORGOT_PASSWORD}
              className="text-sm text-primary hover:underline"
            >
              Forgot password?
            </Link>
          </div>
          <input
            id="password"
            type="password"
            className="input"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            placeholder="••••••••"
            disabled={isLoading}
            required
          />
        </div>
        
        <button
          type="submit"
          className="btn-primary w-full"
          disabled={isLoading}
        >
          {isLoading ? 'Signing in...' : 'Sign In'}
        </button>
      </form>
      
      <div className="mt-6">
        <div className="relative">
          <div className="absolute inset-0 flex items-center">
            <div className="w-full border-t border-muted/30"></div>
          </div>
          <div className="relative flex justify-center text-sm">
            <span className="px-2 bg-background text-muted">Or continue with</span>
          </div>
        </div>
        
        <div className="mt-6 grid grid-cols-2 gap-3">
          <button
            type="button"
            className="btn-outline flex items-center justify-center"
            onClick={() => handleProviderSignIn('google')}
            disabled={isLoading}
          >
            <svg className="w-5 h-5 mr-2" viewBox="0 0 24 24">
              <path
                d="M12.545 10.239v3.821h5.445c-.712 2.315-2.647 3.972-5.445 3.972a6.033 6.033 0 110-12.064c1.498 0 2.866.549 3.921 1.453l2.814-2.814A9.969 9.969 0 0012.545 2C7.021 2 2.543 6.477 2.543 12s4.478 10 10.002 10c8.396 0 10.249-7.85 9.426-11.748l-9.426-.013z"
                fill="currentColor"
              />
            </svg>
            Google
          </button>
          
          <button
            type="button"
            className="btn-outline flex items-center justify-center"
            onClick={() => handleProviderSignIn('apple')}
            disabled={isLoading}
          >
            <svg className="w-5 h-5 mr-2" viewBox="0 0 24 24">
              <path
                d="M16.6171 1C16.6917 1 16.7664 1 16.8506 1.00482C17.0285 1.78254 17.3041 2.58866 16.9539 3.40547C16.1611 4.77348 14.6126 4.57481 13.2197 3.81387C12.9347 3.07017 13.2755 2.24403 13.6688 1.74254C14.2549 1.13948 15.4068 1.00482 16.6171 1Z"
                fill="currentColor"
              />
              <path
                d="M21.9971 17.7609C21.5943 18.8014 21.3994 19.2938 20.8693 20.2828C20.1396 21.6567 19.0435 23.3308 17.5886 23.3356C16.2673 23.3404 15.9142 22.4071 14.1246 22.4023C12.335 22.3975 11.9394 23.3404 10.6133 23.3356C9.15845 23.3308 8.08674 21.7674 7.35224 20.3935C5.21024 16.4916 5.0153 12.4586 6.39655 10.0474C7.37683 8.33955 9.03053 7.35399 10.5714 7.35399C12.1454 7.35399 13.1446 8.28714 14.4802 8.28714C15.7733 8.28714 16.5565 7.35399 18.3983 7.35399C19.7609 7.35399 21.2344 8.13827 22.2145 9.50628C19.7371 10.9227 20.1991 14.5231 22.6766 15.4033C22.1941 16.2777 21.9971 16.7365 21.9971 17.7609Z"
                fill="currentColor"
              />
            </svg>
            Apple
          </button>
        </div>
        
        <div className="mt-4">
          <button
            type="button"
            className="btn-ghost w-full"
            onClick={handleMagicLinkSignIn}
            disabled={isLoading}
          >
            Sign in with Magic Link
          </button>
        </div>
      </div>
      
      <p className="mt-8 text-center text-sm text-muted">
        Don't have an account?{' '}
        <Link to={ROUTES.AUTH.REGISTER} className="text-primary font-medium hover:underline">
          Sign up
        </Link>
      </p>
    </div>
  )
}

export default LoginForm
EOF
    
    cat > src/components/auth/LoginForm/index.ts << EOF
export * from './LoginForm'
export { default } from './LoginForm'
EOF
else
    echo "✅ LoginForm component already exists"
fi

# Create RegisterForm component
mkdir -p src/components/auth/RegisterForm
if [ ! -f src/components/auth/RegisterForm/RegisterForm.tsx ]; then
    echo "🧩 Creating RegisterForm component..."
    cat > src/components/auth/RegisterForm/RegisterForm.tsx << EOF
import React, { useState } from 'react'
import { Link } from 'react-router-dom'
import { useAuth } from '../../../context/AuthContext'
import { isValidEmail, isValidPassword } from '../../../utils/validation'
import { ROUTES } from '../../../utils/constants'

export interface RegisterFormProps {
  redirectTo?: string
  onSuccess?: () => void
  className?: string
}

export const RegisterForm: React.FC<RegisterFormProps> = ({
  redirectTo = ROUTES.CLIENT.DASHBOARD,
  onSuccess,
  className = '',
}) => {
  const { signUp, signInWithProvider } = useAuth()
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [firstName, setFirstName] = useState('')
  const [lastName, setLastName] = useState('')
  const [isLoading, setIsLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [successMessage, setSuccessMessage] = useState<string | null>(null)

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    
    if (!isValidEmail(email)) {
      setError('Please enter a valid email address')
      return
    }
    
    if (!isValidPassword(password)) {
      setError('Password must be at least 8 characters with uppercase, lowercase, number, and special character')
      return
    }
    
    if (!firstName || !lastName) {
      setError('Please enter your name')
      return
    }
    
    setIsLoading(true)
    setError(null)
    
    try {
      await signUp(email, password, {
        first_name: firstName,
        last_name: lastName,
        role: 'client',
      })
      
      setSuccessMessage('Registration successful! Please check your email to confirm your account.')
      
      if (onSuccess) {
        onSuccess()
      }
    } catch (error: any) {
      setError(error.message || 'Failed to sign up')
    } finally {
      setIsLoading(false)
    }
  }
  
  const handleProviderSignUp = async (provider: 'google' | 'apple') => {
    setIsLoading(true)
    setError(null)
    
    try {
      await signInWithProvider(provider)
    } catch (error: any) {
      setError(error.message || \`Failed to sign up with \${provider}\`)
      setIsLoading(false)
    }
  }
  
  if (successMessage) {
    return (
      <div className="w-full max-w-md mx-auto p-6">
        <h2 className="text-2xl font-semibold mb-6 text-center">Registration Successful</h2>
        <div className="bg-success/10 border border-success text-success p-4 rounded-lg mb-6">
          {successMessage}
        </div>
        <Link to={ROUTES.AUTH.LOGIN} className="btn-primary w-full block text-center">
          Return to Sign In
        </Link>
      </div>
    )
  }
  
  return (
    <div className={\`w-full max-w-md mx-auto \${className}\`}>
      <h2 className="text-2xl font-semibold mb-6 text-center">Create an Account</h2>
      
      {error && (
        <div className="bg-error/10 border border-error text-error p-3 rounded-lg mb-4">
          {error}
        </div>
      )}
      
      <form onSubmit={handleSubmit} className="space-y-4">
        <div className="grid grid-cols-2 gap-4">
          <div className="form-control">
            <label htmlFor="firstName" className="label">
              First Name
            </label>
            <input
              id="firstName"
              type="text"
              className="input"
              value={firstName}
              onChange={(e) => setFirstName(e.target.value)}
              placeholder="John"
              disabled={isLoading}
              required
            />
          </div>
          
          <div className="form-control">
            <label htmlFor="lastName" className="label">
              Last Name
            </label>
            <input
              id="lastName"
              type="text"
              className="input"
              value={lastName}
              onChange={(e) => setLastName(e.target.value)}
              placeholder="Doe"
              disabled={isLoading}
              required
            />
          </div>
        </div>
        
        <div className="form-control">
          <label htmlFor="email" className="label">
            Email
          </label>
          <input
            id="email"
            type="email"
            className="input"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            placeholder="your@email.com"
            disabled={isLoading}
            required
          />
        </div>
        
        <div className="form-control">
          <label htmlFor="password" className="label">
            Password
          </label>
          <input
            id="password"
            type="password"
            className="input"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            placeholder="••••••••"
            disabled={isLoading}
            required
          />
          <p className="text-xs text-muted mt-1">
            Must be at least 8 characters with uppercase, lowercase, number, and special character.
          </p>
        </div>
        
        <button
          type="submit"
          className="btn-primary w-full"
          disabled={isLoading}
        >
          {isLoading ? 'Creating account...' : 'Create Account'}
        </button>
      </form>
      
      <div className="mt-6">
        <div className="relative">
          <div className="absolute inset-0 flex items-center">
            <div className="w-full border-t border-muted/30"></div>
          </div>
          <div className="relative flex justify-center text-sm">
            <span className="px-2 bg-background text-muted">Or continue with</span>
          </div>
        </div>
        
        <div className="mt-6 grid grid-cols-2 gap-3">
          <button
            type="button"
            className="btn-outline flex items-center justify-center"
            onClick={() => handleProviderSignUp('google')}
            disabled={isLoading}
          >
            <svg className="w-5 h-5 mr-2" viewBox="0 0 24 24">
              <path
                d="M12.545 10.239v3.821h5.445c-.712 2.315-2.647 3.972-5.445 3.972a6.033 6.033 0 110-12.064c1.498 0 2.866.549 3.921 1.453l2.814-2.814A9.969 9.969 0 0012.545 2C7.021 2 2.543 6.477 2.543 12s4.478 10 10.002 10c8.396 0 10.249-7.85 9.426-11.748l-9.426-.013z"
                fill="currentColor"
              />
            </svg>
            Google
          </button>
          
          <button
            type="button"
            className="btn-outline flex items-center justify-center"
            onClick={() => handleProviderSignUp('apple')}
            disabled={isLoading}
          >
            <svg className="w-5 h-5 mr-2" viewBox="0 0 24 24">
              <path
                d="M16.6171 1C16.6917 1 16.7664 1 16.8506 1.00482C17.0285 1.78254 17.3041 2.58866 16.9539 3.40547C16.1611 4.77348 14.6126 4.57481 13.2197 3.81387C12.9347 3.07017 13.2755 2.24403 13.6688 1.74254C14.2549 1.13948 15.4068 1.00482 16.6171 1Z"
                fill="currentColor"
              />
              <path
                d="M21.9971 17.7609C21.5943 18.8014 21.3994 19.2938 20.8693 20.2828C20.1396 21.6567 19.0435 23.3308 17.5886 23.3356C16.2673 23.3404 15.9142 22.4071 14.1246 22.4023C12.335 22.3975 11.9394 23.3404 10.6133 23.3356C9.15845 23.3308 8.08674 21.7674 7.35224 20.3935C5.21024 16.4916 5.0153 12.4586 6.39655 10.0474C7.37683 8.33955 9.03053 7.35399 10.5714 7.35399C12.1454 7.35399 13.1446 8.28714 14.4802 8.28714C15.7733 8.28714 16.5565 7.35399 18.3983 7.35399C19.7609 7.35399 21.2344 8.13827 22.2145 9.50628C19.7371 10.9227 20.1991 14.5231 22.6766 15.4033C22.1941 16.2777 21.9971 16.7365 21.9971 17.7609Z"
                fill="currentColor"
              />
            </svg>
            Apple
          </button>
        </div>
      </div>
      
      <p className="mt-8 text-center text-sm text-muted">
        Already have an account?{' '}
        <Link to={ROUTES.AUTH.LOGIN} className="text-primary font-medium hover:underline">
          Sign in
        </Link>
      </p>
    </div>
  )
}

export default RegisterForm
EOF
    
    cat > src/components/auth/RegisterForm/index.ts << EOF
export * from './RegisterForm'
export { default } from './RegisterForm'
EOF
else
    echo "✅ RegisterForm component already exists"
fi

# Create ForgotPasswordForm component
mkdir -p src/components/auth/ForgotPasswordForm
if [ ! -f src/components/auth/ForgotPasswordForm/ForgotPasswordForm.tsx ]; then
    echo "🧩 Creating ForgotPasswordForm component..."
    cat > src/components/auth/ForgotPasswordForm/ForgotPasswordForm.tsx << EOF
import React, { useState } from 'react'
import { Link } from 'react-router-dom'
import { useAuth } from '../../../context/AuthContext'
import { isValidEmail } from '../../../utils/validation'
import { ROUTES } from '../../../utils/constants'

export interface ForgotPasswordFormProps {
  className?: string
}

export const ForgotPasswordForm: React.FC<ForgotPasswordFormProps> = ({
  className = '',
}) => {
  const { resetPassword } = useAuth()
  const [email, setEmail] = useState('')
  const [isLoading, setIsLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [successMessage, setSuccessMessage] = useState<string | null>(null)

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    
    if (!isValidEmail(email)) {
      setError('Please enter a valid email address')
      return
    }
    
    setIsLoading(true)
    setError(null)
    
    try {
      await resetPassword(email)
      setSuccessMessage('Password reset link sent! Check your email.')
    } catch (error: any) {
      setError(error.message || 'Failed to send password reset email')
    } finally {
      setIsLoading(false)
    }
  }
  
  return (
    <div className={\`w-full max-w-md mx-auto \${className}\`}>
      <h2 className="text-2xl font-semibold mb-2 text-center">Reset Password</h2>
      <p className="text-muted text-center mb-6">
        Enter your email address and we'll send you a link to reset your password.
      </p>
      
      {error && (
        <div className="bg-error/10 border border-error text-error p-3 rounded-lg mb-4">
          {error}
        </div>
      )}
      
      {successMessage && (
        <div className="bg-success/10 border border-success text-success p-3 rounded-lg mb-4">
          {successMessage}
        </div>
      )}
      
      <form onSubmit={handleSubmit} className="space-y-4">
        <div className="form-control">
          <label htmlFor="email" className="label">
            Email
          </label>
          <input
            id="email"
            type="email"
            className="input"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            placeholder="your@email.com"
            disabled={isLoading}
            required
          />
        </div>
        
        <button
          type="submit"
          className="btn-primary w-full"
          disabled={isLoading}
        >
          {isLoading ? 'Sending...' : 'Send Reset Link'}
        </button>
      </form>
      
      <div className="mt-6 text-center">
        <Link to={ROUTES.AUTH.LOGIN} className="text-primary hover:underline">
          Back to Sign In
        </Link>
      </div>
    </div>
  )
}

export default ForgotPasswordForm
EOF
    
    cat > src/components/auth/ForgotPasswordForm/index.ts << EOF
export * from './ForgotPasswordForm'
export { default } from './ForgotPasswordForm'
EOF
else
    echo "✅ ForgotPasswordForm component already exists"
fi

# Create UpdatePasswordForm component
mkdir -p src/components/auth/UpdatePasswordForm
if [ ! -f src/components/auth/UpdatePasswordForm/UpdatePasswordForm.tsx ]; then
    echo "🧩 Creating UpdatePasswordForm component..."
    cat > src/components/auth/UpdatePasswordForm/UpdatePasswordForm.tsx << EOF
import React, { useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { useAuth } from '../../../context/AuthContext'
import { isValidPassword } from '../../../utils/validation'
import { ROUTES } from '../../../utils/constants'

export interface UpdatePasswordFormProps {
  redirectTo?: string
  className?: string
}

export const UpdatePasswordForm: React.FC<UpdatePasswordFormProps> = ({
  redirectTo = ROUTES.CLIENT.DASHBOARD,
  className = '',
}) => {
  const { updatePassword, user } = useAuth()
  const navigate = useNavigate()
  const [password, setPassword] = useState('')
  const [confirmPassword, setConfirmPassword] = useState('')
  const [isLoading, setIsLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [successMessage, setSuccessMessage] = useState<string | null>(null)

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    
    if (!isValidPassword(password)) {
      setError('Password must be at least 8 characters with uppercase, lowercase, number, and special character')
      return
    }
    
    if (password !== confirmPassword) {
      setError('Passwords do not match')
      return
    }
    
    setIsLoading(true)
    setError(null)
    
    try {
      await updatePassword(password)
      setSuccessMessage('Password updated successfully!')
      
      // Redirect after a short delay
      setTimeout(() => {
        navigate(redirectTo)
      }, 2000)
    } catch (error: any) {
      setError(error.message || 'Failed to update password')
    } finally {
      setIsLoading(false)
    }
  }
  
  if (!user) {
    return (
      <div className={\`w-full max-w-md mx-auto \${className}\`}>
        <div className="bg-warning/10 border border-warning text-warning p-4 rounded-lg">
          You need to be authenticated to update your password. Please check your email for the reset link.
        </div>
      </div>
    )
  }
  
  return (
    <div className={\`w-full max-w-md mx-auto \${className}\`}>
      <h2 className="text-2xl font-semibold mb-6 text-center">Update Password</h2>
      
      {error && (
        <div className="bg-error/10 border border-error text-error p-3 rounded-lg mb-4">
          {error}
        </div>
      )}
      
      {successMessage && (
        <div className="bg-success/10 border border-success text-success p-3 rounded-lg mb-4">
          {successMessage}
        </div>
      )}
      
      <form onSubmit={handleSubmit} className="space-y-4">
        <div className="form-control">
          <label htmlFor="password" className="label">
            New Password
          </label>
          <input
            id="password"
            type="password"
            className="input"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            placeholder="••••••••"
            disabled={isLoading}
            required
          />
          <p className="text-xs text-muted mt-1">
            Must be at least 8 characters with uppercase, lowercase, number, and special character.
          </p>
        </div>
        
        <div className="form-control">
          <label htmlFor="confirmPassword" className="label">
            Confirm New Password
          </label>
          <input
            id="confirmPassword"
            type="password"
            className="input"
            value={confirmPassword}
            onChange={(e) => setConfirmPassword(e.target.value)}
            placeholder="••••••••"
            disabled={isLoading}
            required
          />
        </div>
        
        <button
          type="submit"
          className="btn-primary w-full"
          disabled={isLoading}
        >
          {isLoading ? 'Updating...' : 'Update Password'}
        </button>
      </form>
    </div>
  )
}

export default UpdatePasswordForm
EOF
    
    cat > src/components/auth/UpdatePasswordForm/index.ts << EOF
export * from './UpdatePasswordForm'
export { default } from './UpdatePasswordForm'
EOF
else
    echo "✅ UpdatePasswordForm component already exists"
fi

# Create auth layout
mkdir -p src/components/layout/AuthLayout
if [ ! -f src/components/layout/AuthLayout/AuthLayout.tsx ]; then
    echo "📐 Creating AuthLayout component..."
    cat > src/components/layout/AuthLayout/AuthLayout.tsx << EOF
import React from 'react'
import { Link } from 'react-router-dom'
import { ThemeProvider } from '../../../context/ThemeContext'
import ThemeSwitch from '../../common/ThemeSwitch'

export interface AuthLayoutProps {
  children: React.ReactNode
  className?: string
}

export const AuthLayout: React.FC<AuthLayoutProps> = ({
  children,
  className = '',
}) => {
  return (
    <ThemeProvider>
      <div className="flex min-h-screen flex-col bg-gradient-to-br from-background to-primary/5">
        <header className="border-b border-muted/10 bg-white/80 backdrop-blur-sm dark:bg-background-dark/80">
          <div className="container flex items-center justify-between py-4">
            <Link to="/" className="flex items-center gap-2">
              <span className="font-display text-xl font-bold text-primary">Coaching724</span>
            </Link>
            <ThemeSwitch />
          </div>
        </header>

        <main className="flex flex-1 flex-col items-center justify-center py-12 px-4">
          <div className={\`w-full max-w-md rounded-xl bg-white p-8 shadow-xl dark:bg-background-dark/90 \${className}\`}>
            {children}
          </div>
        </main>

        <footer className="border-t border-muted/10 bg-white/80 py-6 backdrop-blur-sm dark:bg-background-dark/80">
          <div className="container text-center text-sm text-muted">
            &copy; {new Date().getFullYear()} Coaching724. All rights reserved.
          </div>
        </footer>
      </div>
    </ThemeProvider>
  )
}

export default AuthLayout
EOF
    
    cat > src/components/layout/AuthLayout/index.ts << EOF
export * from './AuthLayout'
export { default } from './AuthLayout'
EOF
else
    echo "✅ AuthLayout component already exists"
fi

# Create auth pages
mkdir -p src/pages/auth
if [ ! -f src/pages/auth/LoginPage.tsx ]; then
    echo "📄 Creating auth pages..."
    cat > src/pages/auth/LoginPage.tsx << EOF
import React from 'react'
import { Helmet } from 'react-helmet-async'
import AuthLayout from '../../components/layout/AuthLayout'
import LoginForm from '../../components/auth/LoginForm'
import { useRequireNoAuth } from '../../hooks/auth/useRequireNoAuth'

const LoginPage: React.FC = () => {
  const { isAuthorized, isLoading } = useRequireNoAuth()
  
  if (isLoading) {
    return (
      <AuthLayout>
        <div className="flex items-center justify-center py-12">
          <div className="animate-spin-slow text-primary">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
              <path fillRule="evenodd" d="M4.755 10.059a7.5 7.5 0 0112.548-3.364l1.903 1.903h-3.183a.75.75 0 100 1.5h4.992a.75.75 0 00.75-.75V4.356a.75.75 0 00-1.5 0v3.18l-1.9-1.9A9 9 0 003.306 9.67a.75.75 0 101.45.388zm15.408 3.352a.75.75 0 00-.919.53 7.5 7.5 0 01-12.548 3.364l-1.902-1.903h3.183a.75.75 0 000-1.5H2.984a.75.75 0 00-.75.75v4.992a.75.75 0 001.5 0v-3.18l1.9 1.9a9 9 0 0015.059-4.035.75.75 0 00-.53-.918z" clipRule="evenodd" />
            </svg>
          </div>
        </div>
      </AuthLayout>
    )
  }
  
  if (!isAuthorized) {
    return null
  }
  
  return (
    <>
      <Helmet>
        <title>Sign In | Coaching724</title>
      </Helmet>
      <AuthLayout>
        <LoginForm />
      </AuthLayout>
    </>
  )
}

export default LoginPage
EOF
    
    cat > src/pages/auth/RegisterPage.tsx << EOF
import React from 'react'
import { Helmet } from 'react-helmet-async'
import AuthLayout from '../../components/layout/AuthLayout'
import RegisterForm from '../../components/auth/RegisterForm'
import { useRequireNoAuth } from '../../hooks/auth/useRequireNoAuth'

const RegisterPage: React.FC = () => {
  const { isAuthorized, isLoading } = useRequireNoAuth()
  
  if (isLoading) {
    return (
      <AuthLayout>
        <div className="flex items-center justify-center py-12">
          <div className="animate-spin-slow text-primary">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
              <path fillRule="evenodd" d="M4.755 10.059a7.5 7.5 0 0112.548-3.364l1.903 1.903h-3.183a.75.75 0 100 1.5h4.992a.75.75 0 00.75-.75V4.356a.75.75 0 00-1.5 0v3.18l-1.9-1.9A9 9 0 003.306 9.67a.75.75 0 101.45.388zm15.408 3.352a.75.75 0 00-.919.53 7.5 7.5 0 01-12.548 3.364l-1.902-1.903h3.183a.75.75 0 000-1.5H2.984a.75.75 0 00-.75.75v4.992a.75.75 0 001.5 0v-3.18l1.9 1.9a9 9 0 0015.059-4.035.75.75 0 00-.53-.918z" clipRule="evenodd" />
            </svg>
          </div>
        </div>
      </AuthLayout>
    )
  }
  
  if (!isAuthorized) {
    return null
  }
  
  return (
    <>
      <Helmet>
        <title>Create Account | Coaching724</title>
      </Helmet>
      <AuthLayout>
        <RegisterForm />
      </AuthLayout>
    </>
  )
}

export default RegisterPage
EOF
    
    cat > src/pages/auth/ForgotPasswordPage.tsx << EOF
import React from 'react'
import { Helmet } from 'react-helmet-async'
import AuthLayout from '../../components/layout/AuthLayout'
import ForgotPasswordForm from '../../components/auth/ForgotPasswordForm'
import { useRequireNoAuth } from '../../hooks/auth/useRequireNoAuth'

const ForgotPasswordPage: React.FC = () => {
  const { isAuthorized, isLoading } = useRequireNoAuth()
  
  if (isLoading) {
    return (
      <AuthLayout>
        <div className="flex items-center justify-center py-12">
          <div className="animate-spin-slow text-primary">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
              <path fillRule="evenodd" d="M4.755 10.059a7.5 7.5 0 0112.548-3.364l1.903 1.903h-3.183a.75.75 0 100 1.5h4.992a.75.75 0 00.75-.75V4.356a.75.75 0 00-1.5 0v3.18l-1.9-1.9A9 9 0 003.306 9.67a.75.75 0 101.45.388zm15.408 3.352a.75.75 0 00-.919.53 7.5 7.5 0 01-12.548 3.364l-1.902-1.903h3.183a.75.75 0 000-1.5H2.984a.75.75 0 00-.75.75v4.992a.75.75 0 001.5 0v-3.18l1.9 1.9a9 9 0 0015.059-4.035.75.75 0 00-.53-.918z" clipRule="evenodd" />
            </svg>
          </div>
        </div>
      </AuthLayout>
    )
  }
  
  if (!isAuthorized) {
    return null
  }
  
  return (
    <>
      <Helmet>
        <title>Reset Password | Coaching724</title>
      </Helmet>
      <AuthLayout>
        <ForgotPasswordForm />
      </AuthLayout>
    </>
  )
}

export default ForgotPasswordPage
EOF
    
    cat > src/pages/auth/UpdatePasswordPage.tsx << EOF
import React from 'react'
import { Helmet } from 'react-helmet-async'
import AuthLayout from '../../components/layout/AuthLayout'
import UpdatePasswordForm from '../../components/auth/UpdatePasswordForm'

const UpdatePasswordPage: React.FC = () => {
  return (
    <>
      <Helmet>
        <title>Update Password | Coaching724</title>
      </Helmet>
      <AuthLayout>
        <UpdatePasswordForm />
      </AuthLayout>
    </>
  )
}

export default UpdatePasswordPage
EOF
else
    echo "✅ Auth pages already exist"
fi

# Update App.tsx to add auth routes
if [ -f src/App.tsx ]; then
    echo "📝 Updating App component with auth routes..."
    cat > src/App.tsx << EOF
import { Routes, Route } from 'react-router-dom'
import { Suspense, lazy } from 'react'
import { HelmetProvider } from 'react-helmet-async'
import { ThemeProvider } from './context/ThemeContext'
import { AuthProvider } from './context/AuthContext'
import { ROUTES } from './utils/constants'

// Lazy-loaded pages
const Home = lazy(() => import('./pages/Home'))
const NotFound = lazy(() => import('./pages/NotFound'))

// Auth pages
const LoginPage = lazy(() => import('./pages/auth/LoginPage'))
const RegisterPage = lazy(() => import('./pages/auth/RegisterPage'))
const ForgotPasswordPage = lazy(() => import('./pages/auth/ForgotPasswordPage'))
const UpdatePasswordPage = lazy(() => import('./pages/auth/UpdatePasswordPage'))

// Loading component
const Loading = () => (
  <div className="flex items-center justify-center min-h-screen">
    <div className="animate-spin-slow text-primary">
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
        <path fillRule="evenodd" d="M4.755 10.059a7.5 7.5 0 0112.548-3.364l1.903 1.903h-3.183a.75.75 0 100 1.5h4.992a.75.75 0 00.75-.75V4.356a.75.75 0 00-1.5 0v3.18l-1.9-1.9A9 9 0 003.306 9.67a.75.75 0 101.45.388zm15.408 3.352a.75.75 0 00-.919.53 7.5 7.5 0 01-12.548 3.364l-1.902-1.903h3.183a.75.75 0 000-1.5H2.984a.75.75 0 00-.75.75v4.992a.75.75 0 001.5 0v-3.18l1.9 1.9a9 9 0 0015.059-4.035.75.75 0 00-.53-.918z" clipRule="evenodd" />
      </svg>
    </div>
  </div>
)

function App() {
  return (
    <HelmetProvider>
      <ThemeProvider>
        <AuthProvider>
          <Suspense fallback={<Loading />}>
            <Routes>
              {/* Public routes */}
              <Route path={ROUTES.HOME} element={<Home />} />
              
              {/* Auth routes */}
              <Route path={ROUTES.AUTH.LOGIN} element={<LoginPage />} />
              <Route path={ROUTES.AUTH.REGISTER} element={<RegisterPage />} />
              <Route path={ROUTES.AUTH.FORGOT_PASSWORD} element={<ForgotPasswordPage />} />
              <Route path={ROUTES.AUTH.RESET_PASSWORD} element={<UpdatePasswordPage />} />
              
              {/* Catch-all route */}
              <Route path="*" element={<NotFound />} />
            </Routes>
          </Suspense>
        </AuthProvider>
      </ThemeProvider>
    </HelmetProvider>
  )
}

export default App
EOF
else
    echo "❌ src/App.tsx not found, skipping update"
fi

# Install react-helmet-async for SEO
echo "📦 Installing react-helmet-async for SEO..."
pnpm add react-helmet-async

# Create database migrations for Supabase
mkdir -p scripts/db/migrations
if [ ! -f scripts/db/migrations/00_init_auth_schema.sql ]; then
    echo "📝 Creating database migrations..."
    cat > scripts/db/migrations/00_init_auth_schema.sql << EOF
-- Create profiles table
CREATE TABLE IF NOT EXISTS public.profiles (
  id UUID REFERENCES auth.users(id) PRIMARY KEY,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  first_name TEXT,
  last_name TEXT,
  avatar_url TEXT,
  bio TEXT,
  role TEXT DEFAULT 'client' CHECK (role IN ('admin', 'coach', 'client')),
  phone TEXT,
  timezone TEXT DEFAULT 'UTC',
  email TEXT NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  last_login TIMESTAMP WITH TIME ZONE,
  stripe_customer_id TEXT,
  onboarding_completed BOOLEAN DEFAULT FALSE
);

-- Create coach_profiles table
CREATE TABLE IF NOT EXISTS public.coach_profiles (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  profile_id UUID REFERENCES public.profiles(id) NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  specialties TEXT[],
  hourly_rate DECIMAL(10, 2),
  availability JSONB,
  years_experience INTEGER,
  education JSONB[],
  certifications JSONB[],
  rating DECIMAL(3, 2),
  bio TEXT,
  stripe_account_id TEXT,
  is_verified BOOLEAN DEFAULT FALSE
);

-- Create sessions table
CREATE TABLE IF NOT EXISTS public.sessions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  client_id UUID REFERENCES public.profiles(id) NOT NULL,
  coach_id UUID REFERENCES public.profiles(id) NOT NULL,
  start_time TIMESTAMP WITH TIME ZONE NOT NULL,
  end_time TIMESTAMP WITH TIME ZONE NOT NULL,
  status TEXT DEFAULT 'scheduled' CHECK (status IN ('scheduled', 'completed', 'cancelled', 'no_show')),
  title TEXT,
  description TEXT,
  price DECIMAL(10, 2),
  payment_status TEXT DEFAULT 'pending' CHECK (payment_status IN ('pending', 'paid', 'refunded', 'failed')),
  stripe_payment_id TEXT,
  meeting_url TEXT,
  notes TEXT,
  recording_url TEXT,
  feedback_rating INTEGER,
  feedback_comment TEXT
);

-- Create plans table
CREATE TABLE IF NOT EXISTS public.plans (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  name TEXT NOT NULL,
  description TEXT,
  price DECIMAL(10, 2) NOT NULL,
  currency TEXT DEFAULT 'USD',
  interval TEXT NOT NULL CHECK (interval IN ('day', 'week', 'month', 'year')),
  interval_count INTEGER DEFAULT 1,
  stripe_price_id TEXT NOT NULL,
  features TEXT[],
  is_active BOOLEAN DEFAULT TRUE,
  metadata JSONB
);

-- Create subscriptions table
CREATE TABLE IF NOT EXISTS public.subscriptions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  user_id UUID REFERENCES public.profiles(id) NOT NULL,
  plan_id UUID REFERENCES public.plans(id) NOT NULL,
  stripe_subscription_id TEXT NOT NULL,
  status TEXT DEFAULT 'active' CHECK (status IN ('active', 'canceled', 'past_due', 'trialing', 'unpaid')),
  current_period_start TIMESTAMP WITH TIME ZONE NOT NULL,
  current_period_end TIMESTAMP WITH TIME ZONE NOT NULL,
  cancel_at_period_end BOOLEAN DEFAULT FALSE,
  canceled_at TIMESTAMP WITH TIME ZONE,
  ended_at TIMESTAMP WITH TIME ZONE,
  metadata JSONB
);

-- Create functions and triggers
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.profiles (id, email, first_name, last_name, role)
  VALUES (
    NEW.id,
    NEW.email,
    COALESCE((NEW.raw_user_meta_data->>'first_name')::TEXT, ''),
    COALESCE((NEW.raw_user_meta_data->>'last_name')::TEXT, ''),
    COALESCE((NEW.raw_user_meta_data->>'role')::TEXT, 'client')
  );
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger for new user creation
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- Function to update timestamp on profile update
CREATE OR REPLACE FUNCTION public.handle_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Triggers for updating timestamps
DROP TRIGGER IF EXISTS on_profile_updated ON public.profiles;
CREATE TRIGGER on_profile_updated
  BEFORE UPDATE ON public.profiles
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

DROP TRIGGER IF EXISTS on_coach_profile_updated ON public.coach_profiles;
CREATE TRIGGER on_coach_profile_updated
  BEFORE UPDATE ON public.coach_profiles
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

DROP TRIGGER IF EXISTS on_session_updated ON public.sessions;
CREATE TRIGGER on_session_updated
  BEFORE UPDATE ON public.sessions
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

DROP TRIGGER IF EXISTS on_plan_updated ON public.plans;
CREATE TRIGGER on_plan_updated
  BEFORE UPDATE ON public.plans
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

DROP TRIGGER IF EXISTS on_subscription_updated ON public.subscriptions;
CREATE TRIGGER on_subscription_updated
  BEFORE UPDATE ON public.subscriptions
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

-- Create Row Level Security (RLS) policies
-- Profiles RLS
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Public profiles are viewable by everyone"
  ON public.profiles
  FOR SELECT
  USING (true);

CREATE POLICY "Users can update their own profile"
  ON public.profiles
  FOR UPDATE
  USING (auth.uid() = id);

-- Coach Profiles RLS
ALTER TABLE public.coach_profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Coach profiles are viewable by everyone"
  ON public.coach_profiles
  FOR SELECT
  USING (true);

CREATE POLICY "Coaches can update their own profile"
  ON public.coach_profiles
  FOR UPDATE
  USING (
    profile_id IN (
      SELECT id FROM public.profiles 
      WHERE id = auth.uid() AND role = 'coach'
    )
  );

-- Sessions RLS
ALTER TABLE public.sessions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own sessions"
  ON public.sessions
  FOR SELECT
  USING (
    client_id = auth.uid() OR 
    coach_id = auth.uid()
  );

CREATE POLICY "Clients can create sessions"
  ON public.sessions
  FOR INSERT
  WITH CHECK (
    client_id = auth.uid()
  );

CREATE POLICY "Users can update their own sessions"
  ON public.sessions
  FOR UPDATE
  USING (
    client_id = auth.uid() OR 
    coach_id = auth.uid()
  );

-- Subscriptions RLS
ALTER TABLE public.subscriptions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own subscriptions"
  ON public.subscriptions
  FOR SELECT
  USING (
    user_id = auth.uid()
  );

-- Plans RLS
ALTER TABLE public.plans ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Plans are viewable by everyone"
  ON public.plans
  FOR SELECT
  USING (is_active = true);

-- Create indexes for performance
CREATE INDEX IF NOT EXISTS idx_profiles_role ON public.profiles(role);
CREATE INDEX IF NOT EXISTS idx_coach_profiles_profile_id ON public.coach_profiles(profile_id);
CREATE INDEX IF NOT EXISTS idx_sessions_client_id ON public.sessions(client_id);
CREATE INDEX IF NOT EXISTS idx_sessions_coach_id ON public.sessions(coach_id);
CREATE INDEX IF NOT EXISTS idx_sessions_start_time ON public.sessions(start_time);
CREATE INDEX IF NOT EXISTS idx_subscriptions_user_id ON public.subscriptions(user_id);
CREATE INDEX IF NOT EXISTS idx_subscriptions_status ON public.subscriptions(status);
EOF
    
    # Create db-migrations.sh
    cat > scripts/db/db-migrations.sh << EOF
#!/bin/bash
# db-migrations.sh
# Applies database migrations to Supabase

set -e # Exit on error

echo "🗃️ Applying database migrations..."

# Check if SUPABASE_URL and SUPABASE_SERVICE_KEY are set
if [ -z "\$SUPABASE_URL" ] || [ -z "\$SUPABASE_SERVICE_KEY" ]; then
    echo "❌ SUPABASE_URL and SUPABASE_SERVICE_KEY must be set"
    exit 1
fi

# Apply migrations
for migration in scripts/db/migrations/*.sql
do
    echo "📝 Applying migration: \$(basename "\$migration")"
    curl -X POST "\$SUPABASE_URL/rest/v1/rpc/pgexecute" \\
        -H "apikey: \$SUPABASE_SERVICE_KEY" \\
        -H "Authorization: Bearer \$SUPABASE_SERVICE_KEY" \\
        -H "Content-Type: application/json" \\
        -d "{\"query\": \"\$(cat "\$migration")\"}"
    
    if [ \$? -eq 0 ]; then
        echo "✅ Migration applied successfully"
    else
        echo "❌ Migration failed"
        exit 1
    fi
done

echo "✅ All migrations applied successfully!"
EOF
    chmod +x scripts/db/db-migrations.sh
else
    echo "✅ Database migrations already exist"
fi

# Create database seed data
if [ ! -f scripts/db/db-seed.sh ]; then
    echo "🌱 Creating database seed script..."
    cat > scripts/db/db-seed.sh << EOF
#!/bin/bash
# db-seed.sh
# Seeds the database with initial data

set -e # Exit on error

echo "🌱 Seeding database..."

# Check if SUPABASE_URL and SUPABASE_SERVICE_KEY are set
if [ -z "\$SUPABASE_URL" ] || [ -z "\$SUPABASE_SERVICE_KEY" ]; then
    echo "❌ SUPABASE_URL and SUPABASE_SERVICE_KEY must be set"
    exit 1
fi

# Insert default plans
echo "📝 Creating default plans..."
curl -X POST "\$SUPABASE_URL/rest/v1/plans" \\
    -H "apikey: \$SUPABASE_SERVICE_KEY" \\
    -H "Authorization: Bearer \$SUPABASE_SERVICE_KEY" \\
    -H "Content-Type: application/json" \\
    -d '[
  {
    "name": "Basic",
    "description": "Essential coaching features for individuals",
    "price": 49.99,
    "currency": "USD",
    "interval": "month",
    "interval_count": 1,
    "stripe_price_id": "price_basic_monthly",
    "features": ["1 session per month", "Chat support", "Resource library"],
    "is_active": true
  },
  {
    "name": "Professional",
    "description": "Advanced coaching for growing professionals",
    "price": 149.99,
    "currency": "USD",
    "interval": "month",
    "interval_count": 1,
    "stripe_price_id": "price_professional_monthly",
    "features": ["4 sessions per month", "Priority scheduling", "AI insights", "Video recordings"],
    "is_active": true
  },
  {
    "name": "Enterprise",
    "description": "Premium coaching for leadership teams",
    "price": 499.99,
    "currency": "USD",
    "interval": "month",
    "interval_count": 1,
    "stripe_price_id": "price_enterprise_monthly",
    "features": ["10 sessions per month", "Dedicated coach", "Team analytics", "Custom resources", "24/7 support"],
    "is_active": true
  }
]'

if [ \$? -eq 0 ]; then
    echo "✅ Plans created successfully"
else
    echo "❌ Failed to create plans"
    exit 1
fi

echo "✅ Database seeding completed successfully!"
EOF
    chmod +x scripts/db/db-seed.sh
else
    echo "✅ Database seed script already exists"
fi

# Update project status
if [ -f .project/STATUS.md ]; then
    # Update completed components
    sed -i '' '/### Completed Components:/a\\
- Authentication system setup complete\
- Supabase integration\
- Auth forms and pages\
- Database schema' .project/STATUS.md 2>/dev/null || sed -i '/### Completed Components:/a\
- Authentication system setup complete\
- Supabase integration\
- Auth forms and pages\
- Database schema' .project/STATUS.md
    
    # Update in progress
    sed -i '' 's/- Authentication system/- Public site implementation/' .project/STATUS.md 2>/dev/null || sed -i 's/- Authentication system/- Public site implementation/' .project/STATUS.md
fi

# Copy this script to the scripts directory if running from a different location
if [ ! -f scripts/setup/setup-auth.sh ]; then
    cp "$0" scripts/setup/setup-auth.sh 2>/dev/null || :
    chmod +x scripts/setup/setup-auth.sh
fi

echo "✅ Authentication setup complete!"
echo "🚀 Next steps:"
echo "  1. Run './scripts/setup/setup-public-site.sh' to set up the public site"
echo "  2. Run './scripts/setup/setup-client-portal.sh' to set up the client portal"
echo "  3. Run 'pnpm dev' to start the development server"

exit 0
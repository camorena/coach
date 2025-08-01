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
      setError(error.message || `Failed to sign in with ${provider}`)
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
    <div className={`w-full max-w-md mx-auto ${className}`}>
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

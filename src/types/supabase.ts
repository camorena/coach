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

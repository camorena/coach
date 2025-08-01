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
    <div className={`w-full max-w-md mx-auto ${className}`}>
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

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
      <div className={`w-full max-w-md mx-auto ${className}`}>
        <div className="bg-warning/10 border border-warning text-warning p-4 rounded-lg">
          You need to be authenticated to update your password. Please check your email for the reset link.
        </div>
      </div>
    )
  }
  
  return (
    <div className={`w-full max-w-md mx-auto ${className}`}>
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

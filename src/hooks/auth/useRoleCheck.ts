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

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

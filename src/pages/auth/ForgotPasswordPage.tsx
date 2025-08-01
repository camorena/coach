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

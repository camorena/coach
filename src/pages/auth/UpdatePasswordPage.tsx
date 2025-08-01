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

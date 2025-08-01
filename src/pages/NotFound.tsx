import React from 'react'
import { Link } from 'react-router-dom'
import MainLayout from '../components/layout/MainLayout'

const NotFound: React.FC = () => {
  return (
    <MainLayout>
      <div className="container flex flex-col items-center justify-center py-24">
        <div className="max-w-md mx-auto text-center">
          <h1 className="text-6xl font-bold mb-4">404</h1>
          <p className="text-xl mb-8">Page not found</p>
          <Link to="/" className="btn-primary">
            Go Home
          </Link>
        </div>
      </div>
    </MainLayout>
  )
}

export default NotFound

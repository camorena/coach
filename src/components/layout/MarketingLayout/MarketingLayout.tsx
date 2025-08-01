// src/components/layout/MarketingLayout/MarketingLayout.tsx
import React from 'react'
import MainNavigation from '../navigation/MainNavigation'
import Footer from '../footer/Footer'

export interface MarketingLayoutProps {
  children?: React.ReactNode
  showFooter?: boolean
  showNavigation?: boolean
}

export const MarketingLayout: React.FC<MarketingLayoutProps> = ({
  children,
  showFooter = true,
  showNavigation = true,
}) => {
  // Remove the auth context usage for now
  const isAuthenticated = false // Hardcode to false until auth is implemented

  return (
    <div className="min-h-screen flex flex-col">
      {showNavigation && <MainNavigation isAuthenticated={isAuthenticated} />}
      <main className="flex-1">{children}</main>
      {showFooter && <Footer />}
    </div>
  )
}

export default MarketingLayout

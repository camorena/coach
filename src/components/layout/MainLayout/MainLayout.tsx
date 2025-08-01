import React from 'react'
import { ThemeProvider } from '../../../context/ThemeContext'
import MainNavigation from '../navigation/MainNavigation'
import Footer from '../footer/Footer'

export interface MainLayoutProps {
  children?: React.ReactNode
  showFooter?: boolean
  showNavigation?: boolean
}

export const MainLayout: React.FC<MainLayoutProps> = ({ 
  children,
  showFooter = true,
  showNavigation = true,
}) => {
  return (
    <ThemeProvider>
      <div className="min-h-screen flex flex-col">
        {showNavigation && <MainNavigation />}
        <main className="flex-1">
          {children}
        </main>
        {showFooter && <Footer />}
      </div>
    </ThemeProvider>
  )
}

export default MainLayout

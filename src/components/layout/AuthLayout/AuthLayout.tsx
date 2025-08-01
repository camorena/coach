import React from 'react'
import { Link } from 'react-router-dom'
import { ThemeProvider } from '../../../context/ThemeContext'
import ThemeSwitch from '../../common/ThemeSwitch'

export interface AuthLayoutProps {
  children: React.ReactNode
  className?: string
}

export const AuthLayout: React.FC<AuthLayoutProps> = ({
  children,
  className = '',
}) => {
  return (
    <ThemeProvider>
      <div className="flex min-h-screen flex-col bg-gradient-to-br from-background to-primary/5">
        <header className="border-b border-muted/10 bg-white/80 backdrop-blur-sm dark:bg-background-dark/80">
          <div className="container flex items-center justify-between py-4">
            <Link to="/" className="flex items-center gap-2">
              <span className="font-display text-xl font-bold text-primary">Coaching724</span>
            </Link>
            <ThemeSwitch />
          </div>
        </header>

        <main className="flex flex-1 flex-col items-center justify-center py-12 px-4">
          <div className={`w-full max-w-md rounded-xl bg-white p-8 shadow-xl dark:bg-background-dark/90 ${className}`}>
            {children}
          </div>
        </main>

        <footer className="border-t border-muted/10 bg-white/80 py-6 backdrop-blur-sm dark:bg-background-dark/80">
          <div className="container text-center text-sm text-muted">
            &copy; {new Date().getFullYear()} Coaching724. All rights reserved.
          </div>
        </footer>
      </div>
    </ThemeProvider>
  )
}

export default AuthLayout

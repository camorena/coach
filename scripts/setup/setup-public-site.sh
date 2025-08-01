#!/bin/bash
# setup-public-site.sh
# Sets up the public marketing site for the Coaching724 application
# This script is idempotent and can be run multiple times

set -e # Exit on error

echo "🌐 Setting up public marketing site for Coaching724..."

# Create marketing layout component
mkdir -p src/components/layout/MarketingLayout
if [ ! -f src/components/layout/MarketingLayout/MarketingLayout.tsx ]; then
    echo "📐 Creating MarketingLayout component..."
    cat > src/components/layout/MarketingLayout/MarketingLayout.tsx << EOF
import React, { useState } from 'react'
import { Link, NavLink } from 'react-router-dom'
import { useThemeContext } from '../../../context/ThemeContext'
import ThemeSwitch from '../../common/ThemeSwitch'
import { ROUTES } from '../../../utils/constants'
import { useAuth } from '../../../context/AuthContext'

export interface MarketingLayoutProps {
  children: React.ReactNode
  className?: string
}

export const MarketingLayout: React.FC<MarketingLayoutProps> = ({
  children,
  className = '',
}) => {
  const { isDark } = useThemeContext()
  const { user } = useAuth()
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false)

  const toggleMobileMenu = () => {
    setMobileMenuOpen(prev => !prev)
  }

  const closeMobileMenu = () => {
    setMobileMenuOpen(false)
  }

  const navLinks = [
    { name: 'Features', path: ROUTES.PUBLIC.FEATURES },
    { name: 'Pricing', path: ROUTES.PUBLIC.PRICING },
    { name: 'About', path: ROUTES.PUBLIC.ABOUT },
    { name: 'Blog', path: ROUTES.PUBLIC.BLOG },
    { name: 'Contact', path: ROUTES.PUBLIC.CONTACT },
  ]

  return (
    <div className="flex min-h-screen flex-col bg-background text-foreground">
      <header className="sticky top-0 z-50 border-b border-muted/10 bg-white/80 backdrop-blur-md dark:bg-background-dark/80">
        <div className="container flex items-center justify-between py-4">
          <div className="flex items-center">
            <Link to={ROUTES.HOME} className="flex items-center gap-2">
              <div className="flex h-10 w-10 items-center justify-center rounded-lg bg-primary text-white">
                <span className="font-display text-xl font-bold">C7</span>
              </div>
              <span className="font-display text-xl font-bold text-foreground">Coaching724</span>
            </Link>
          </div>

          {/* Desktop navigation */}
          <nav className="hidden space-x-8 md:flex">
            {navLinks.map(link => (
              <NavLink
                key={link.name}
                to={link.path}
                className={({ isActive }) =>
                  \`font-medium hover:text-primary \${
                    isActive ? 'text-primary' : 'text-foreground/80'
                  }\`
                }
              >
                {link.name}
              </NavLink>
            ))}
          </nav>

          <div className="hidden items-center gap-4 md:flex">
            <ThemeSwitch />
            {user ? (
              <Link
                to={ROUTES.CLIENT.DASHBOARD}
                className="btn-primary"
              >
                Dashboard
              </Link>
            ) : (
              <div className="flex items-center gap-4">
                <Link
                  to={ROUTES.AUTH.LOGIN}
                  className="font-medium text-foreground/80 hover:text-primary"
                >
                  Sign In
                </Link>
                <Link
                  to={ROUTES.AUTH.REGISTER}
                  className="btn-primary"
                >
                  Get Started
                </Link>
              </div>
            )}
          </div>

          {/* Mobile menu button */}
          <div className="flex items-center gap-4 md:hidden">
            <ThemeSwitch />
            <button
              className="text-foreground/80 hover:text-primary"
              onClick={toggleMobileMenu}
              aria-label="Toggle mobile menu"
            >
              {mobileMenuOpen ? (
                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={1.5} stroke="currentColor" className="h-6 w-6">
                  <path strokeLinecap="round" strokeLinejoin="round" d="M6 18L18 6M6 6l12 12" />
                </svg>
              ) : (
                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={1.5} stroke="currentColor" className="h-6 w-6">
                  <path strokeLinecap="round" strokeLinejoin="round" d="M3.75 6.75h16.5M3.75 12h16.5m-16.5 5.25h16.5" />
                </svg>
              )}
            </button>
          </div>
        </div>

        {/* Mobile menu */}
        {mobileMenuOpen && (
          <div className="absolute inset-x-0 top-[73px] z-50 border-b border-muted/10 bg-white/95 py-3 backdrop-blur-md dark:bg-background-dark/95 md:hidden">
            <div className="container flex flex-col space-y-4">
              {navLinks.map(link => (
                <NavLink
                  key={link.name}
                  to={link.path}
                  className={({ isActive }) =>
                    \`font-medium hover:text-primary \${
                      isActive ? 'text-primary' : 'text-foreground/80'
                    }\`
                  }
                  onClick={closeMobileMenu}
                >
                  {link.name}
                </NavLink>
              ))}
              <div className="flex flex-col gap-4 pt-4">
                {user ? (
                  <Link
                    to={ROUTES.CLIENT.DASHBOARD}
                    className="btn-primary"
                    onClick={closeMobileMenu}
                  >
                    Dashboard
                  </Link>
                ) : (
                  <>
                    <Link
                      to={ROUTES.AUTH.LOGIN}
                      className="font-medium text-foreground/80 hover:text-primary"
                      onClick={closeMobileMenu}
                    >
                      Sign In
                    </Link>
                    <Link
                      to={ROUTES.AUTH.REGISTER}
                      className="btn-primary"
                      onClick={closeMobileMenu}
                    >
                      Get Started
                    </Link>
                  </>
                )}
              </div>
            </div>
          </div>
        )}
      </header>

      <main className="flex-1">
        {children}
      </main>

      <footer className="bg-foreground/5 py-12">
        <div className="container">
          <div className="grid grid-cols-2 gap-8 md:grid-cols-4 lg:grid-cols-5">
            <div className="col-span-2">
              <Link to={ROUTES.HOME} className="flex items-center gap-2">
                <div className="flex h-10 w-10 items-center justify-center rounded-lg bg-primary text-white">
                  <span className="font-display text-xl font-bold">C7</span>
                </div>
                <span className="font-display text-xl font-bold text-foreground">Coaching724</span>
              </Link>
              <p className="mt-4 max-w-md text-sm text-foreground/70">
                Coaching724 is an AI-powered coaching platform that connects clients with expert coaches for personalized guidance and support.
              </p>
              <div className="mt-6 flex space-x-4">
                <a href="#" className="text-foreground/70 hover:text-primary" aria-label="Twitter">
                  <svg className="h-5 w-5" fill="currentColor" viewBox="0 0 24 24" aria-hidden="true">
                    <path d="M8.29 20.251c7.547 0 11.675-6.253 11.675-11.675 0-.178 0-.355-.012-.53A8.348 8.348 0 0022 5.92a8.19 8.19 0 01-2.357.646 4.118 4.118 0 001.804-2.27 8.224 8.224 0 01-2.605.996 4.107 4.107 0 00-6.993 3.743 11.65 11.65 0 01-8.457-4.287 4.106 4.106 0 001.27 5.477A4.072 4.072 0 012.8 9.713v.052a4.105 4.105 0 003.292 4.022 4.095 4.095 0 01-1.853.07 4.108 4.108 0 003.834 2.85A8.233 8.233 0 012 18.407a11.616 11.616 0 006.29 1.84" />
                  </svg>
                </a>
                <a href="#" className="text-foreground/70 hover:text-primary" aria-label="LinkedIn">
                  <svg className="h-5 w-5" fill="currentColor" viewBox="0 0 24 24" aria-hidden="true">
                    <path d="M19 0h-14c-2.761 0-5 2.239-5 5v14c0 2.761 2.239 5 5 5h14c2.762 0 5-2.239 5-5v-14c0-2.761-2.238-5-5-5zm-11 19h-3v-11h3v11zm-1.5-12.268c-.966 0-1.75-.79-1.75-1.764s.784-1.764 1.75-1.764 1.75.79 1.75 1.764-.783 1.764-1.75 1.764zm13.5 12.268h-3v-5.604c0-3.368-4-3.113-4 0v5.604h-3v-11h3v1.765c1.396-2.586 7-2.777 7 2.476v6.759z" />
                  </svg>
                </a>
                <a href="#" className="text-foreground/70 hover:text-primary" aria-label="Facebook">
                  <svg className="h-5 w-5" fill="currentColor" viewBox="0 0 24 24" aria-hidden="true">
                    <path fillRule="evenodd" d="M22 12c0-5.523-4.477-10-10-10S2 6.477 2 12c0 4.991 3.657 9.128 8.438 9.878v-6.987h-2.54V12h2.54V9.797c0-2.506 1.492-3.89 3.777-3.89 1.094 0 2.238.195 2.238.195v2.46h-1.26c-1.243 0-1.63.771-1.63 1.562V12h2.773l-.443 2.89h-2.33v6.988C18.343 21.128 22 16.991 22 12z" clipRule="evenodd" />
                  </svg>
                </a>
                <a href="#" className="text-foreground/70 hover:text-primary" aria-label="Instagram">
                  <svg className="h-5 w-5" fill="currentColor" viewBox="0 0 24 24" aria-hidden="true">
                    <path fillRule="evenodd" d="M12.315 2c2.43 0 2.784.013 3.808.06 1.064.049 1.791.218 2.427.465a4.902 4.902 0 011.772 1.153 4.902 4.902 0 011.153 1.772c.247.636.416 1.363.465 2.427.048 1.067.06 1.407.06 4.123v.08c0 2.643-.012 2.987-.06 4.043-.049 1.064-.218 1.791-.465 2.427a4.902 4.902 0 01-1.153 1.772 4.902 4.902 0 01-1.772 1.153c-.636.247-1.363.416-2.427.465-1.067.048-1.407.06-4.123.06h-.08c-2.643 0-2.987-.012-4.043-.06-1.064-.049-1.791-.218-2.427-.465a4.902 4.902 0 01-1.772-1.153 4.902 4.902 0 01-1.153-1.772c-.247-.636-.416-1.363-.465-2.427-.047-1.024-.06-1.379-.06-3.808v-.63c0-2.43.013-2.784.06-3.808.049-1.064.218-1.791.465-2.427a4.902 4.902 0 011.153-1.772A4.902 4.902 0 015.45 2.525c.636-.247 1.363-.416 2.427-.465C8.901 2.013 9.256 2 11.685 2h.63zm-.081 1.802h-.468c-2.456 0-2.784.011-3.807.058-.975.045-1.504.207-1.857.344-.467.182-.8.398-1.15.748-.35.35-.566.683-.748 1.15-.137.353-.3.882-.344 1.857-.047 1.023-.058 1.351-.058 3.807v.468c0 2.456.011 2.784.058 3.807.045.975.207 1.504.344 1.857.182.466.399.8.748 1.15.35.35.683.566 1.15.748.353.137.882.3 1.857.344 1.054.048 1.37.058 4.041.058h.08c2.597 0 2.917-.01 3.96-.058.976-.045 1.505-.207 1.858-.344.466-.182.8-.398 1.15-.748.35-.35.566-.683.748-1.15.137-.353.3-.882.344-1.857.048-1.055.058-1.37.058-4.041v-.08c0-2.597-.01-2.917-.058-3.96-.045-.976-.207-1.505-.344-1.858a3.097 3.097 0 00-.748-1.15 3.098 3.098 0 00-1.15-.748c-.353-.137-.882-.3-1.857-.344-1.023-.047-1.351-.058-3.807-.058zM12 6.865a5.135 5.135 0 110 10.27 5.135 5.135 0 010-10.27zm0 1.802a3.333 3.333 0 100 6.666 3.333 3.333 0 000-6.666zm5.338-3.205a1.2 1.2 0 110 2.4 1.2 1.2 0 010-2.4z" clipRule="evenodd" />
                  </svg>
                </a>
              </div>
            </div>
            <div>
              <h3 className="text-sm font-semibold uppercase tracking-wider">Product</h3>
              <ul className="mt-4 space-y-2">
                <li>
                  <Link to={ROUTES.PUBLIC.FEATURES} className="text-sm text-foreground/70 hover:text-primary">Features</Link>
                </li>
                <li>
                  <Link to={ROUTES.PUBLIC.PRICING} className="text-sm text-foreground/70 hover:text-primary">Pricing</Link>
                </li>
                <li>
                  <a href="#" className="text-sm text-foreground/70 hover:text-primary">Testimonials</a>
                </li>
                <li>
                  <a href="#" className="text-sm text-foreground/70 hover:text-primary">Coaches</a>
                </li>
              </ul>
            </div>
            <div>
              <h3 className="text-sm font-semibold uppercase tracking-wider">Company</h3>
              <ul className="mt-4 space-y-2">
                <li>
                  <Link to={ROUTES.PUBLIC.ABOUT} className="text-sm text-foreground/70 hover:text-primary">About</Link>
                </li>
                <li>
                  <Link to={ROUTES.PUBLIC.BLOG} className="text-sm text-foreground/70 hover:text-primary">Blog</Link>
                </li>
                <li>
                  <a href="#" className="text-sm text-foreground/70 hover:text-primary">Careers</a>
                </li>
                <li>
                  <Link to={ROUTES.PUBLIC.CONTACT} className="text-sm text-foreground/70 hover:text-primary">Contact</Link>
                </li>
              </ul>
            </div>
            <div>
              <h3 className="text-sm font-semibold uppercase tracking-wider">Legal</h3>
              <ul className="mt-4 space-y-2">
                <li>
                  <a href="#" className="text-sm text-foreground/70 hover:text-primary">Privacy Policy</a>
                </li>
                <li>
                  <a href="#" className="text-sm text-foreground/70 hover:text-primary">Terms of Service</a>
                </li>
                <li>
                  <a href="#" className="text-sm text-foreground/70 hover:text-primary">Cookie Policy</a>
                </li>
                <li>
                  <a href="#" className="text-sm text-foreground/70 hover:text-primary">GDPR</a>
                </li>
              </ul>
            </div>
          </div>
          <div className="mt-12 border-t border-muted/20 pt-8">
            <p className="text-center text-sm text-foreground/70">
              &copy; {new Date().getFullYear()} Coaching724. All rights reserved.
            </p>
          </div>
        </div>
      </footer>
    </div>
  )
}

export default MarketingLayout
EOF
    
    cat > src/components/layout/MarketingLayout/index.ts << EOF
export * from './MarketingLayout'
export { default } from './MarketingLayout'
EOF
else
    echo "✅ MarketingLayout component already exists"
fi

# Create marketing components
# 1. Hero component
mkdir -p src/components/marketing/Hero
if [ ! -f src/components/marketing/Hero/Hero.tsx ]; then
    echo "🧩 Creating Hero component..."
    cat > src/components/marketing/Hero/Hero.tsx << EOF
import React from 'react'
import { Link } from 'react-router-dom'
import { ROUTES } from '../../../utils/constants'

export interface HeroProps {
  className?: string
}

export const Hero: React.FC<HeroProps> = ({
  className = '',
}) => {
  return (
    <div className={\`relative overflow-hidden bg-gradient-to-b from-primary/5 to-background py-16 sm:py-24 lg:py-32 \${className}\`}>
      <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
        <div className="grid grid-cols-1 gap-12 md:grid-cols-2">
          <div className="flex flex-col justify-center">
            <h1 className="text-4xl font-bold tracking-tight text-foreground sm:text-5xl md:text-6xl lg:max-w-2xl">
              AI-Powered Coaching that{' '}
              <span className="relative whitespace-nowrap">
                <span className="relative text-primary">Transforms</span>
              </span>{' '}
              Your Potential
            </h1>
            <p className="mt-6 max-w-lg text-lg text-foreground/70 sm:text-xl">
              Connect with expert coaches, get personalized guidance, and achieve your goals with our innovative AI-enhanced coaching platform.
            </p>
            <div className="mt-8 flex flex-col space-y-4 sm:flex-row sm:space-x-4 sm:space-y-0">
              <Link to={ROUTES.AUTH.REGISTER} className="btn-primary text-center">
                Get Started
              </Link>
              <Link to={ROUTES.PUBLIC.FEATURES} className="btn-outline text-center">
                Learn More
              </Link>
            </div>
            <div className="mt-8 flex items-center">
              <div className="flex -space-x-2">
                {[1, 2, 3, 4, 5].map(index => (
                  <div
                    key={index}
                    className="inline-flex h-8 w-8 items-center justify-center rounded-full bg-gray-200 ring-2 ring-white dark:ring-background-dark"
                  >
                    <span className="text-xs font-medium text-foreground">
                      {String.fromCharCode(64 + index)}
                    </span>
                  </div>
                ))}
              </div>
              <p className="ml-4 text-sm font-medium text-foreground/70">
                Join <span className="text-primary">10,000+</span> clients already transforming their lives
              </p>
            </div>
          </div>
          <div className="relative flex items-center justify-center">
            <div className="relative h-[400px] w-full max-w-md overflow-hidden rounded-2xl bg-gradient-to-br from-primary to-secondary p-1 shadow-2xl">
              <div className="h-full w-full rounded-xl bg-white p-4 dark:bg-background-dark">
                <div className="flex h-full flex-col rounded-lg border border-muted/20 bg-foreground/5 p-4 backdrop-blur-sm">
                  <div className="mb-4 flex items-center justify-between">
                    <h3 className="text-lg font-semibold text-foreground">Today's Coaching Session</h3>
                    <span className="rounded-full bg-primary/10 px-2 py-1 text-xs font-medium text-primary">In 15 minutes</span>
                  </div>
                  <div className="mb-6 flex-1 rounded-lg bg-white p-4 shadow-sm dark:bg-background-dark">
                    <h4 className="mb-2 font-medium text-foreground">Goal Setting Workshop</h4>
                    <p className="text-sm text-foreground/70">We'll discuss your career aspirations and develop a strategic plan with actionable steps.</p>
                    <div className="mt-4 flex items-center">
                      <div className="mr-3 h-10 w-10 overflow-hidden rounded-full bg-primary/20">
                        <div className="flex h-full w-full items-center justify-center text-sm font-medium text-primary">SC</div>
                      </div>
                      <div>
                        <p className="text-sm font-medium text-foreground">Sarah Chen</p>
                        <p className="text-xs text-foreground/70">Executive Coach, 8+ years</p>
                      </div>
                    </div>
                  </div>
                  <div className="mb-4 rounded-lg bg-white p-4 shadow-sm dark:bg-background-dark">
                    <h4 className="mb-2 font-medium text-foreground">AI Insights</h4>
                    <p className="text-sm text-foreground/70">Based on your progress, consider focusing on communication skills in your next session.</p>
                  </div>
                  <div className="flex space-x-2">
                    <button className="flex-1 rounded-md bg-primary py-2 text-sm font-medium text-white">Join Session</button>
                    <button className="rounded-md bg-foreground/10 p-2 text-foreground/70">
                      <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                        <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 5v.01M12 12v.01M12 19v.01M12 6a1 1 0 110-2 1 1 0 010 2zm0 7a1 1 0 110-2 1 1 0 010 2zm0 7a1 1 0 110-2 1 1 0 010 2z" />
                      </svg>
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  )
}

export default Hero
EOF
    
    cat > src/components/marketing/Hero/index.ts << EOF
export * from './Hero'
export { default } from './Hero'
EOF
else
    echo "✅ Hero component already exists"
fi

# 2. Features component
mkdir -p src/components/marketing/Features
if [ ! -f src/components/marketing/Features/Features.tsx ]; then
    echo "🧩 Creating Features component..."
    cat > src/components/marketing/Features/Features.tsx << EOF
import React from 'react'

export interface FeaturesProps {
  className?: string
}

export const Features: React.FC<FeaturesProps> = ({
  className = '',
}) => {
  const features = [
    {
      title: 'AI-Enhanced Coaching',
      description: 'Our platform combines human expertise with AI technology to provide personalized coaching experiences.',
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" className="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9.75 17L9 20l-1 1h8l-1-1-.75-3M3 13h18M5 17h14a2 2 0 002-2V5a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
        </svg>
      ),
    },
    {
      title: 'Expert Coaches',
      description: 'Connect with vetted, experienced coaches specialized in various fields and methodologies.',
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" className="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z" />
        </svg>
      ),
    },
    {
      title: 'Seamless Scheduling',
      description: 'Book sessions effortlessly with our intuitive calendar that syncs with your preferred tools.',
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" className="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
        </svg>
      ),
    },
    {
      title: 'HD Video Conferencing',
      description: 'Enjoy high-quality video sessions with screen sharing and recording capabilities.',
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" className="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
        </svg>
      ),
    },
    {
      title: 'Progress Tracking',
      description: 'Monitor your growth with comprehensive analytics and AI-powered insights.',
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" className="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z" />
        </svg>
      ),
    },
    {
      title: 'Resource Library',
      description: 'Access curated materials and exercises to supplement your coaching journey.',
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" className="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253" />
        </svg>
      ),
    },
  ]

  return (
    <div className={\`py-16 sm:py-24 \${className}\`}>
      <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
        <div className="text-center">
          <h2 className="text-3xl font-bold tracking-tight text-foreground sm:text-4xl">
            Comprehensive Features for Transformative Coaching
          </h2>
          <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
            Everything you need to connect, learn, and grow with professional coaches and AI-powered insights.
          </p>
        </div>

        <div className="mt-16 grid grid-cols-1 gap-8 sm:grid-cols-2 lg:grid-cols-3">
          {features.map((feature, index) => (
            <div
              key={index}
              className="rounded-xl border border-muted/20 bg-white p-6 shadow-sm transition-all hover:shadow-md dark:bg-background-dark/50"
            >
              <div className="mb-4 flex h-12 w-12 items-center justify-center rounded-lg bg-primary/10 text-primary">
                {feature.icon}
              </div>
              <h3 className="text-xl font-semibold text-foreground">{feature.title}</h3>
              <p className="mt-2 text-foreground/70">{feature.description}</p>
            </div>
          ))}
        </div>
      </div>
    </div>
  )
}

export default Features
EOF
    
    cat > src/components/marketing/Features/index.ts << EOF
export * from './Features'
export { default } from './Features'
EOF
else
    echo "✅ Features component already exists"
fi

# 3. Testimonials component
mkdir -p src/components/marketing/Testimonials
if [ ! -f src/components/marketing/Testimonials/Testimonials.tsx ]; then
    echo "🧩 Creating Testimonials component..."
    cat > src/components/marketing/Testimonials/Testimonials.tsx << EOF
import React from 'react'

export interface TestimonialsProps {
  className?: string
}

export const Testimonials: React.FC<TestimonialsProps> = ({
  className = '',
}) => {
  const testimonials = [
    {
      content: "Coaching724 transformed my leadership style. The AI insights complemented my coach's expertise perfectly, giving me actionable feedback between sessions.",
      author: "Maria Johnson",
      role: "CEO, TechInnovate",
      avatar: "MJ",
      rating: 5,
    },
    {
      content: "I've tried other coaching platforms, but none offer the seamless experience and technological edge of Coaching724. The progress tracking keeps me accountable.",
      author: "David Chen",
      role: "Senior Manager, Finance",
      avatar: "DC",
      rating: 5,
    },
    {
      content: "Finding the right coach was always challenging until I discovered Coaching724. Their matching algorithm paired me with someone who truly understands my goals.",
      author: "Priya Patel",
      role: "Marketing Director",
      avatar: "PP",
      rating: 4,
    },
  ]

  return (
    <div className={\`bg-foreground/5 py-16 sm:py-24 \${className}\`}>
      <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
        <div className="text-center">
          <h2 className="text-3xl font-bold tracking-tight text-foreground sm:text-4xl">
            What Our Clients Say
          </h2>
          <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
            Real stories from professionals who have experienced the transformative power of Coaching724.
          </p>
        </div>

        <div className="mt-16 grid grid-cols-1 gap-8 sm:grid-cols-2 lg:grid-cols-3">
          {testimonials.map((testimonial, index) => (
            <div
              key={index}
              className="relative rounded-xl bg-white p-6 shadow-md dark:bg-background-dark/80"
            >
              <div className="mb-4 flex">
                {[...Array(5)].map((_, i) => (
                  <svg
                    key={i}
                    className={\`h-5 w-5 \${
                      i < testimonial.rating ? 'text-highlight' : 'text-muted/30'
                    }\`}
                    fill="currentColor"
                    viewBox="0 0 20 20"
                  >
                    <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" />
                  </svg>
                ))}
              </div>
              <blockquote className="relative">
                <p className="text-lg font-medium text-foreground">"{testimonial.content}"</p>
              </blockquote>
              <div className="mt-6 flex items-center">
                <div className="flex h-10 w-10 items-center justify-center rounded-full bg-primary/10 text-primary">
                  <span className="text-sm font-medium">{testimonial.avatar}</span>
                </div>
                <div className="ml-3">
                  <p className="text-sm font-medium text-foreground">{testimonial.author}</p>
                  <p className="text-sm text-foreground/70">{testimonial.role}</p>
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>
    </div>
  )
}

export default Testimonials
EOF
    
    cat > src/components/marketing/Testimonials/index.ts << EOF
export * from './Testimonials'
export { default } from './Testimonials'
EOF
else
    echo "✅ Testimonials component already exists"
fi

# 4. Pricing component
mkdir -p src/components/marketing/Pricing
if [ ! -f src/components/marketing/Pricing/Pricing.tsx ]; then
    echo "🧩 Creating Pricing component..."
    cat > src/components/marketing/Pricing/Pricing.tsx << EOF
import React, { useState } from 'react'
import { Link } from 'react-router-dom'
import { ROUTES } from '../../../utils/constants'

export interface PricingProps {
  className?: string
}

export const Pricing: React.FC<PricingProps> = ({
  className = '',
}) => {
  const [annual, setAnnual] = useState(false)

  const plans = [
    {
      name: 'Basic',
      description: 'Essential coaching features for individuals',
      price: annual ? 39.99 : 49.99,
      discount: annual ? '20% off' : null,
      featured: false,
      features: [
        '1 coaching session per month',
        'AI-powered chat support',
        'Goal tracking dashboard',
        'Resource library access',
        'Email support',
      ],
      cta: 'Get Started',
      ctaLink: ROUTES.AUTH.REGISTER,
    },
    {
      name: 'Professional',
      description: 'Advanced coaching for growing professionals',
      price: annual ? 119.99 : 149.99,
      discount: annual ? '20% off' : null,
      featured: true,
      features: [
        '4 coaching sessions per month',
        'Priority scheduling',
        'AI insights and recommendations',
        'Session recordings',
        'Personalized action plans',
        'Progress analytics',
        'Priority support',
      ],
      cta: 'Get Started',
      ctaLink: ROUTES.AUTH.REGISTER,
    },
    {
      name: 'Enterprise',
      description: 'Premium coaching for leadership teams',
      price: annual ? 399.99 : 499.99,
      discount: annual ? '20% off' : null,
      featured: false,
      features: [
        '10 coaching sessions per month',
        'Dedicated coach assignment',
        'Team analytics dashboard',
        'Custom resource development',
        'Organizational insights',
        'API access',
        '24/7 priority support',
        'Quarterly strategy sessions',
      ],
      cta: 'Contact Sales',
      ctaLink: ROUTES.PUBLIC.CONTACT,
    },
  ]

  return (
    <div className={\`py-16 sm:py-24 \${className}\`}>
      <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
        <div className="text-center">
          <h2 className="text-3xl font-bold tracking-tight text-foreground sm:text-4xl">
            Simple, Transparent Pricing
          </h2>
          <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
            Choose the plan that's right for your coaching journey.
          </p>

          <div className="mt-10 flex items-center justify-center">
            <div className="relative flex rounded-full bg-foreground/10 p-1">
              <button
                className={\`rounded-full py-2 px-6 text-sm font-medium \${
                  !annual ? 'bg-white shadow-sm dark:bg-background-dark' : 'text-foreground/70'
                }\`}
                onClick={() => setAnnual(false)}
              >
                Monthly
              </button>
              <button
                className={\`ml-1 rounded-full py-2 px-6 text-sm font-medium \${
                  annual ? 'bg-white shadow-sm dark:bg-background-dark' : 'text-foreground/70'
                }\`}
                onClick={() => setAnnual(true)}
              >
                Annual
              </button>
            </div>
          </div>
        </div>

        <div className="mt-16 grid grid-cols-1 gap-8 lg:grid-cols-3">
          {plans.map((plan, index) => (
            <div
              key={index}
              className={\`relative flex flex-col overflow-hidden rounded-2xl \${
                plan.featured
                  ? 'border-2 border-primary shadow-xl'
                  : 'border border-muted/20 shadow-md'
              }\`}
            >
              {plan.featured && (
                <div className="absolute right-0 top-0 mr-4 mt-4 rounded-full bg-primary px-3 py-1 text-xs font-medium text-white">
                  Most Popular
                </div>
              )}
              <div className="bg-white p-6 dark:bg-background-dark/50">
                <h3 className="text-2xl font-bold text-foreground">{plan.name}</h3>
                <p className="mt-2 text-foreground/70">{plan.description}</p>
                <div className="mt-6">
                  <div className="flex items-baseline">
                    <span className="text-4xl font-bold text-foreground">\${plan.price}</span>
                    <span className="ml-1 text-foreground/70">/month</span>
                  </div>
                  {plan.discount && (
                    <p className="mt-1 text-sm font-medium text-primary">{plan.discount}</p>
                  )}
                </div>
                <Link
                  to={plan.ctaLink}
                  className={\`mt-6 block w-full rounded-lg py-3 text-center font-medium \${
                    plan.featured
                      ? 'bg-primary text-white hover:bg-primary-hover'
                      : 'bg-foreground/10 text-foreground hover:bg-foreground/20'
                  }\`}
                >
                  {plan.cta}
                </Link>
              </div>
              <div className="flex flex-1 flex-col justify-between bg-white p-6 dark:bg-background-dark/50">
                <ul className="space-y-4">
                  {plan.features.map((feature, featureIndex) => (
                    <li key={featureIndex} className="flex items-start">
                      <svg
                        className="h-6 w-6 flex-shrink-0 text-primary"
                        fill="none"
                        viewBox="0 0 24 24"
                        stroke="currentColor"
                      >
                        <path
                          strokeLinecap="round"
                          strokeLinejoin="round"
                          strokeWidth={2}
                          d="M5 13l4 4L19 7"
                        />
                      </svg>
                      <span className="ml-3 text-foreground/80">{feature}</span>
                    </li>
                  ))}
                </ul>
              </div>
            </div>
          ))}
        </div>

        <div className="mt-16 rounded-xl border border-muted/20 bg-white p-8 shadow-sm dark:bg-background-dark/50">
          <div className="flex flex-col items-center text-center sm:flex-row sm:text-left">
            <div className="sm:flex-1">
              <h3 className="text-2xl font-bold text-foreground">Enterprise Solutions</h3>
              <p className="mt-2 text-foreground/70">
                Need a custom solution for your organization? We offer tailored coaching programs for teams of all sizes.
              </p>
            </div>
            <div className="mt-6 sm:mt-0 sm:ml-6">
              <Link
                to={ROUTES.PUBLIC.CONTACT}
                className="btn-primary inline-block px-8"
              >
                Contact Sales
              </Link>
            </div>
          </div>
        </div>
      </div>
    </div>
  )
}

export default Pricing
EOF
    
    cat > src/components/marketing/Pricing/index.ts << EOF
export * from './Pricing'
export { default } from './Pricing'
EOF
else
    echo "✅ Pricing component already exists"
fi

# 5. CTA component
mkdir -p src/components/marketing/CTA
if [ ! -f src/components/marketing/CTA/CTA.tsx ]; then
    echo "🧩 Creating CTA component..."
    cat > src/components/marketing/CTA/CTA.tsx << EOF
import React from 'react'
import { Link } from 'react-router-dom'
import { ROUTES } from '../../../utils/constants'

export interface CTAProps {
  className?: string
}

export const CTA: React.FC<CTAProps> = ({
  className = '',
}) => {
  return (
    <div className={\`bg-gradient-to-b from-primary/10 to-background py-16 sm:py-24 \${className}\`}>
      <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
        <div className="rounded-2xl bg-primary p-10 shadow-xl sm:p-16">
          <div className="mx-auto max-w-2xl text-center">
            <h2 className="text-3xl font-bold tracking-tight text-white sm:text-4xl">
              Ready to Transform Your Potential?
            </h2>
            <p className="mx-auto mt-4 max-w-xl text-lg text-white/80">
              Join thousands of professionals who are achieving their goals with personalized coaching and AI insights.
            </p>
            <div className="mt-10 flex flex-col items-center justify-center gap-4 sm:flex-row">
              <Link
                to={ROUTES.AUTH.REGISTER}
                className="inline-flex items-center justify-center rounded-lg bg-white px-6 py-3 text-lg font-medium text-primary shadow-sm hover:bg-white/90"
              >
                Get Started
              </Link>
              <Link
                to={ROUTES.PUBLIC.CONTACT}
                className="inline-flex items-center justify-center rounded-lg border border-white/30 bg-transparent px-6 py-3 text-lg font-medium text-white hover:bg-white/10"
              >
                Talk to Sales
              </Link>
            </div>
          </div>
        </div>
      </div>
    </div>
  )
}

export default CTA
EOF
    
    cat > src/components/marketing/CTA/index.ts << EOF
export * from './CTA'
export { default } from './CTA'
EOF
else
    echo "✅ CTA component already exists"
fi

# 6. About component
mkdir -p src/components/marketing/About
if [ ! -f src/components/marketing/About/About.tsx ]; then
    echo "🧩 Creating About component..."
    cat > src/components/marketing/About/About.tsx << EOF
import React from 'react'

export interface AboutProps {
  className?: string
}

export const About: React.FC<AboutProps> = ({
  className = '',
}) => {
  return (
    <div className={\`py-16 sm:py-24 \${className}\`}>
      <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
        <div className="mx-auto max-w-3xl text-center">
          <h2 className="text-3xl font-bold tracking-tight text-foreground sm:text-4xl">
            Our Mission
          </h2>
          <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
            We're on a mission to democratize access to high-quality coaching through technology that amplifies human expertise.
          </p>
        </div>

        <div className="mt-16 grid grid-cols-1 gap-12 lg:grid-cols-2">
          <div className="flex flex-col justify-center">
            <h3 className="text-2xl font-bold text-foreground">The Coaching724 Story</h3>
            <div className="mt-6 space-y-4 text-foreground/70">
              <p>
                Coaching724 was founded in 2022 by a team of coaching professionals and AI engineers who saw an opportunity to transform the coaching industry.
              </p>
              <p>
                We recognized that while one-on-one coaching is incredibly powerful, it's often limited by accessibility, cost, and the challenge of finding the right coach. At the same time, we were witnessing the rapid advancement of AI and its potential to enhance human capabilities.
              </p>
              <p>
                Our platform was born from the vision that AI shouldn't replace human coaches but rather amplify their expertise, making quality coaching more accessible, personalized, and effective for everyone.
              </p>
              <p>
                Today, Coaching724 connects thousands of clients with expert coaches across various disciplines, supported by our proprietary AI technology that provides insights, recommendations, and continuous support between sessions.
              </p>
            </div>
          </div>
          <div className="order-first lg:order-last">
            <div className="aspect-square overflow-hidden rounded-2xl bg-foreground/5">
              <div className="h-full w-full bg-gradient-to-br from-primary/20 to-secondary/20 p-8">
                <div className="flex h-full flex-col items-center justify-center">
                  <div className="flex h-24 w-24 items-center justify-center rounded-full bg-primary">
                    <span className="font-display text-3xl font-bold text-white">C7</span>
                  </div>
                  <p className="mt-8 text-center font-display text-2xl font-semibold text-foreground">
                    "Making exceptional coaching accessible to everyone, everywhere."
                  </p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div className="mt-24">
          <h3 className="text-2xl font-bold text-foreground text-center">Our Core Values</h3>
          <div className="mt-12 grid grid-cols-1 gap-8 sm:grid-cols-2 lg:grid-cols-4">
            {[
              {
                title: 'Human-Centered',
                description: 'We believe in the irreplaceable value of human connection, empathy, and expertise.',
              },
              {
                title: 'Technology-Enhanced',
                description: 'We leverage AI to amplify human potential, not replace it.',
              },
              {
                title: 'Continuous Growth',
                description: 'We're committed to lifelong learning and constant improvement.',
              },
              {
                title: 'Accessible Excellence',
                description: 'We strive to make world-class coaching available to everyone.',
              },
            ].map((value, index) => (
              <div
                key={index}
                className="rounded-xl border border-muted/20 bg-white p-6 shadow-sm dark:bg-background-dark/50"
              >
                <h4 className="text-xl font-semibold text-foreground">{value.title}</h4>
                <p className="mt-2 text-foreground/70">{value.description}</p>
              </div>
            ))}
          </div>
        </div>

        <div className="mt-24">
          <h3 className="text-2xl font-bold text-foreground text-center">Leadership Team</h3>
          <div className="mt-12 grid grid-cols-1 gap-8 sm:grid-cols-2 lg:grid-cols-3">
            {[
              {
                name: 'Alexandra Chen',
                role: 'CEO & Co-Founder',
                bio: 'Former executive coach with 15+ years of experience working with Fortune 500 leaders.',
                initials: 'AC',
              },
              {
                name: 'Marcus Johnson',
                role: 'CTO & Co-Founder',
                bio: 'AI researcher and engineer with previous experience at leading tech companies.',
                initials: 'MJ',
              },
              {
                name: 'Sophia Rodriguez',
                role: 'Chief Coaching Officer',
                bio: 'Certified master coach who oversees our coaching methodology and quality standards.',
                initials: 'SR',
              },
            ].map((person, index) => (
              <div
                key={index}
                className="rounded-xl border border-muted/20 bg-white p-6 shadow-sm dark:bg-background-dark/50"
              >
                <div className="flex h-16 w-16 items-center justify-center rounded-full bg-primary/10">
                  <span className="text-lg font-semibold text-primary">{person.initials}</span>
                </div>
                <h4 className="mt-4 text-xl font-semibold text-foreground">{person.name}</h4>
                <p className="text-sm font-medium text-primary">{person.role}</p>
                <p className="mt-2 text-foreground/70">{person.bio}</p>
              </div>
            ))}
          </div>
        </div>
      </div>
    </div>
  )
}

export default About
EOF
    
    cat > src/components/marketing/About/index.ts << EOF
export * from './About'
export { default } from './About'
EOF
else
    echo "✅ About component already exists"
fi

# 7. Contact component
mkdir -p src/components/marketing/Contact
if [ ! -f src/components/marketing/Contact/Contact.tsx ]; then
    echo "🧩 Creating Contact component..."
    cat > src/components/marketing/Contact/Contact.tsx << EOF
import React, { useState } from 'react'

export interface ContactProps {
  className?: string
}

export const Contact: React.FC<ContactProps> = ({
  className = '',
}) => {
  const [formData, setFormData] = useState({
    name: '',
    email: '',
    phone: '',
    subject: '',
    message: '',
  })

  const [isSubmitting, setIsSubmitting] = useState(false)
  const [success, setSuccess] = useState(false)
  const [error, setError] = useState<string | null>(null)

  const handleChange = (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement | HTMLSelectElement>) => {
    const { name, value } = e.target
    setFormData(prev => ({ ...prev, [name]: value }))
  }

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    setIsSubmitting(true)
    setError(null)

    // Simulate API call
    setTimeout(() => {
      setIsSubmitting(false)
      setSuccess(true)
      // Reset form
      setFormData({
        name: '',
        email: '',
        phone: '',
        subject: '',
        message: '',
      })
    }, 1500)
  }

  return (
    <div className={\`py-16 sm:py-24 \${className}\`}>
      <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
        <div className="mx-auto max-w-3xl text-center">
          <h2 className="text-3xl font-bold tracking-tight text-foreground sm:text-4xl">
            Get in Touch
          </h2>
          <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
            Have questions about Coaching724? Our team is here to help.
          </p>
        </div>

        <div className="mt-16 grid grid-cols-1 gap-16 lg:grid-cols-2">
          <div>
            <h3 className="text-2xl font-bold text-foreground">Contact Information</h3>
            <p className="mt-4 text-foreground/70">
              Reach out to us through the form or use the contact information below.
            </p>

            <div className="mt-8 space-y-6">
              <div className="flex items-start">
                <div className="flex-shrink-0">
                  <svg className="h-6 w-6 text-primary" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
                  </svg>
                </div>
                <div className="ml-3 text-foreground/70">
                  <p className="text-sm font-medium text-foreground">Email</p>
                  <p>support@coaching724.com</p>
                </div>
              </div>

              <div className="flex items-start">
                <div className="flex-shrink-0">
                  <svg className="h-6 w-6 text-primary" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" />
                  </svg>
                </div>
                <div className="ml-3 text-foreground/70">
                  <p className="text-sm font-medium text-foreground">Phone</p>
                  <p>+1 (555) 123-4567</p>
                </div>
              </div>

              <div className="flex items-start">
                <div className="flex-shrink-0">
                  <svg className="h-6 w-6 text-primary" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
                  </svg>
                </div>
                <div className="ml-3 text-foreground/70">
                  <p className="text-sm font-medium text-foreground">Office</p>
                  <p>123 Innovation Way</p>
                  <p>San Francisco, CA 94107</p>
                </div>
              </div>
            </div>

            <div className="mt-12">
              <h3 className="text-lg font-semibold text-foreground">Follow Us</h3>
              <div className="mt-4 flex space-x-6">
                <a href="#" className="text-foreground/70 hover:text-primary">
                  <span className="sr-only">Twitter</span>
                  <svg className="h-6 w-6" fill="currentColor" viewBox="0 0 24 24" aria-hidden="true">
                    <path d="M8.29 20.251c7.547 0 11.675-6.253 11.675-11.675 0-.178 0-.355-.012-.53A8.348 8.348 0 0022 5.92a8.19 8.19 0 01-2.357.646 4.118 4.118 0 001.804-2.27 8.224 8.224 0 01-2.605.996 4.107 4.107 0 00-6.993 3.743 11.65 11.65 0 01-8.457-4.287 4.106 4.106 0 001.27 5.477A4.072 4.072 0 012.8 9.713v.052a4.105 4.105 0 003.292 4.022 4.095 4.095 0 01-1.853.07 4.108 4.108 0 003.834 2.85A8.233 8.233 0 012 18.407a11.616 11.616 0 006.29 1.84" />
                  </svg>
                </a>
                <a href="#" className="text-foreground/70 hover:text-primary">
                  <span className="sr-only">LinkedIn</span>
                  <svg className="h-6 w-6" fill="currentColor" viewBox="0 0 24 24" aria-hidden="true">
                    <path d="M19 0h-14c-2.761 0-5 2.239-5 5v14c0 2.761 2.239 5 5 5h14c2.762 0 5-2.239 5-5v-14c0-2.761-2.238-5-5-5zm-11 19h-3v-11h3v11zm-1.5-12.268c-.966 0-1.75-.79-1.75-1.764s.784-1.764 1.75-1.764 1.75.79 1.75 1.764-.783 1.764-1.75 1.764zm13.5 12.268h-3v-5.604c0-3.368-4-3.113-4 0v5.604h-3v-11h3v1.765c1.396-2.586 7-2.777 7 2.476v6.759z" />
                  </svg>
                </a>
                <a href="#" className="text-foreground/70 hover:text-primary">
                  <span className="sr-only">Facebook</span>
                  <svg className="h-6 w-6" fill="currentColor" viewBox="0 0 24 24" aria-hidden="true">
                    <path fillRule="evenodd" d="M22 12c0-5.523-4.477-10-10-10S2 6.477 2 12c0 4.991 3.657 9.128 8.438 9.878v-6.987h-2.54V12h2.54V9.797c0-2.506 1.492-3.89 3.777-3.89 1.094 0 2.238.195 2.238.195v2.46h-1.26c-1.243 0-1.63.771-1.63 1.562V12h2.773l-.443 2.89h-2.33v6.988C18.343 21.128 22 16.991 22 12z" clipRule="evenodd" />
                  </svg>
                </a>
                <a href="#" className="text-foreground/70 hover:text-primary">
                  <span className="sr-only">Instagram</span>
                  <svg className="h-6 w-6" fill="currentColor" viewBox="0 0 24 24" aria-hidden="true">
                    <path fillRule="evenodd" d="M12.315 2c2.43 0 2.784.013 3.808.06 1.064.049 1.791.218 2.427.465a4.902 4.902 0 011.772 1.153 4.902 4.902 0 011.153 1.772c.247.636.416 1.363.465 2.427.048 1.067.06 1.407.06 4.123v.08c0 2.643-.012 2.987-.06 4.043-.049 1.064-.218 1.791-.465 2.427a4.902 4.902 0 01-1.153 1.772 4.902 4.902 0 01-1.772 1.153c-.636.247-1.363.416-2.427.465-1.067.048-1.407.06-4.123.06h-.08c-2.643 0-2.987-.012-4.043-.06-1.064-.049-1.791-.218-2.427-.465a4.902 4.902 0 01-1.772-1.153 4.902 4.902 0 01-1.153-1.772c-.247-.636-.416-1.363-.465-2.427-.047-1.024-.06-1.379-.06-3.808v-.63c0-2.43.013-2.784.06-3.808.049-1.064.218-1.791.465-2.427a4.902 4.902 0 011.153-1.772A4.902 4.902 0 015.45 2.525c.636-.247 1.363-.416 2.427-.465C8.901 2.013 9.256 2 11.685 2h.63zm-.081 1.802h-.468c-2.456 0-2.784.011-3.807.058-.975.045-1.504.207-1.857.344-.467.182-.8.398-1.15.748-.35.35-.566.683-.748 1.15-.137.353-.3.882-.344 1.857-.047 1.023-.058 1.351-.058 3.807v.468c0 2.456.011 2.784.058 3.807.045.975.207 1.504.344 1.857.182.466.399.8.748 1.15.35.35.683.566 1.15.748.353.137.882.3 1.857.344 1.054.048 1.37.058 4.041.058h.08c2.597 0 2.917-.01 3.96-.058.976-.045 1.505-.207 1.858-.344.466-.182.8-.398 1.15-.748.35-.35.566-.683.748-1.15.137-.353.3-.882.344-1.857.048-1.055.058-1.37.058-4.041v-.08c0-2.597-.01-2.917-.058-3.96-.045-.976-.207-1.505-.344-1.858a3.097 3.097 0 00-.748-1.15 3.098 3.098 0 00-1.15-.748c-.353-.137-.882-.3-1.857-.344-1.023-.047-1.351-.058-3.807-.058zM12 6.865a5.135 5.135 0 110 10.27 5.135 5.135 0 010-10.27zm0 1.802a3.333 3.333 0 100 6.666 3.333 3.333 0 000-6.666zm5.338-3.205a1.2 1.2 0 110 2.4 1.2 1.2 0 010-2.4z" clipRule="evenodd" />
                  </svg>
                </a>
              </div>
            </div>
          </div>

          <div>
            <h3 className="text-2xl font-bold text-foreground">Send Us a Message</h3>
            <p className="mt-4 text-foreground/70">
              Fill out the form below and we'll get back to you as soon as possible.
            </p>

            {success ? (
              <div className="mt-8 rounded-lg bg-success/10 p-6 text-success">
                <div className="flex items-center">
                  <svg className="h-6 w-6 flex-shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M5 13l4 4L19 7" />
                  </svg>
                  <span className="ml-3 text-lg font-medium">Message sent successfully!</span>
                </div>
                <p className="mt-2">Thank you for reaching out. We'll respond to your inquiry shortly.</p>
                <button
                  className="mt-4 text-sm font-medium text-success hover:underline"
                  onClick={() => setSuccess(false)}
                >
                  Send another message
                </button>
              </div>
            ) : (
              <form onSubmit={handleSubmit} className="mt-8 space-y-6">
                {error && (
                  <div className="rounded-lg bg-error/10 p-4 text-error">
                    <p>{error}</p>
                  </div>
                )}

                <div className="grid grid-cols-1 gap-6 sm:grid-cols-2">
                  <div className="form-control">
                    <label htmlFor="name" className="label">
                      Name
                    </label>
                    <input
                      type="text"
                      id="name"
                      name="name"
                      className="input"
                      value={formData.name}
                      onChange={handleChange}
                      required
                    />
                  </div>

                  <div className="form-control">
                    <label htmlFor="email" className="label">
                      Email
                    </label>
                    <input
                      type="email"
                      id="email"
                      name="email"
                      className="input"
                      value={formData.email}
                      onChange={handleChange}
                      required
                    />
                  </div>
                </div>

                <div className="grid grid-cols-1 gap-6 sm:grid-cols-2">
                  <div className="form-control">
                    <label htmlFor="phone" className="label">
                      Phone (Optional)
                    </label>
                    <input
                      type="tel"
                      id="phone"
                      name="phone"
                      className="input"
                      value={formData.phone}
                      onChange={handleChange}
                    />
                  </div>

                  <div className="form-control">
                    <label htmlFor="subject" className="label">
                      Subject
                    </label>
                    <select
                      id="subject"
                      name="subject"
                      className="select"
                      value={formData.subject}
                      onChange={handleChange}
                      required
                    >
                      <option value="">Select a subject</option>
                      <option value="General Inquiry">General Inquiry</option>
                      <option value="Pricing & Plans">Pricing & Plans</option>
                      <option value="Technical Support">Technical Support</option>
                      <option value="Become a Coach">Become a Coach</option>
                      <option value="Enterprise Solutions">Enterprise Solutions</option>
                      <option value="Other">Other</option>
                    </select>
                  </div>
                </div>

                <div className="form-control">
                  <label htmlFor="message" className="label">
                    Message
                  </label>
                  <textarea
                    id="message"
                    name="message"
                    rows={5}
                    className="textarea"
                    value={formData.message}
                    onChange={handleChange}
                    required
                  ></textarea>
                </div>

                <div>
                  <button
                    type="submit"
                    className="btn-primary w-full"
                    disabled={isSubmitting}
                  >
                    {isSubmitting ? 'Sending...' : 'Send Message'}
                  </button>
                </div>
              </form>
            )}
          </div>
        </div>
      </div>
    </div>
  )
}

export default Contact
EOF
    
    cat > src/components/marketing/Contact/index.ts << EOF
export * from './Contact'
export { default } from './Contact'
EOF
else
    echo "✅ Contact component already exists"
fi

# 8. BlogPost component
mkdir -p src/components/marketing/BlogPost
if [ ! -f src/components/marketing/BlogPost/BlogPost.tsx ]; then
    echo "🧩 Creating BlogPost component..."
    cat > src/components/marketing/BlogPost/BlogPost.tsx << EOF
import React from 'react'
import { Link } from 'react-router-dom'

export interface BlogPostProps {
  className?: string
  title: string
  excerpt: string
  date: string
  author: {
    name: string
    avatar: string
  }
  category: string
  slug: string
  image?: string
  featured?: boolean
}

export const BlogPost: React.FC<BlogPostProps> = ({
  className = '',
  title,
  excerpt,
  date,
  author,
  category,
  slug,
  image,
  featured = false,
}) => {
  return (
    <div
      className={\`group overflow-hidden rounded-xl border border-muted/20 bg-white shadow-sm transition-all hover:shadow-md dark:bg-background-dark/50 \${
        featured ? 'sm:col-span-2' : ''
      } \${className}\`}
    >
      {image && (
        <div className="aspect-video w-full overflow-hidden">
          <img
            src={image}
            alt={title}
            className="h-full w-full object-cover transition-transform duration-300 group-hover:scale-105"
          />
        </div>
      )}
      <div className="p-6">
        <div className="flex items-center justify-between">
          <span className="inline-flex items-center rounded-full bg-primary/10 px-3 py-1 text-xs font-medium text-primary">
            {category}
          </span>
          <span className="text-sm text-foreground/60">{date}</span>
        </div>
        <Link to={\`/blog/\${slug}\`}>
          <h3 className="mt-4 text-xl font-bold text-foreground group-hover:text-primary">
            {title}
          </h3>
        </Link>
        <p className="mt-2 line-clamp-3 text-foreground/70">{excerpt}</p>
        <div className="mt-6 flex items-center">
          <div className="flex h-10 w-10 items-center justify-center overflow-hidden rounded-full bg-primary/10 text-primary">
            {author.avatar ? (
              <img src={author.avatar} alt={author.name} className="h-full w-full object-cover" />
            ) : (
              <span className="text-sm font-medium">{author.name.charAt(0)}</span>
            )}
          </div>
          <div className="ml-3">
            <p className="text-sm font-medium text-foreground">{author.name}</p>
          </div>
        </div>
      </div>
    </div>
  )
}

export default BlogPost
EOF
    
    cat > src/components/marketing/BlogPost/index.ts << EOF
export * from './BlogPost'
export { default } from './BlogPost'
EOF
else
    echo "✅ BlogPost component already exists"
fi

# Create marketing pages
# 1. Home page
mkdir -p src/pages/public
if [ ! -f src/pages/public/HomePage.tsx ]; then
    echo "📄 Creating HomePage..."
    cat > src/pages/public/HomePage.tsx << EOF
import React from 'react'
import { Helmet } from 'react-helmet-async'
import MarketingLayout from '../../components/layout/MarketingLayout'
import Hero from '../../components/marketing/Hero'
import Features from '../../components/marketing/Features'
import Testimonials from '../../components/marketing/Testimonials'
import Pricing from '../../components/marketing/Pricing'
import CTA from '../../components/marketing/CTA'

const HomePage: React.FC = () => {
  return (
    <>
      <Helmet>
        <title>Coaching724 | AI-Enhanced Professional Coaching Platform</title>
        <meta name="description" content="Connect with expert coaches and accelerate your personal and professional growth with our AI-enhanced coaching platform." />
      </Helmet>
      
      <MarketingLayout>
        <Hero />
        <Features />
        <Testimonials />
        <Pricing />
        <CTA />
      </MarketingLayout>
    </>
  )
}

export default HomePage
EOF
else
    echo "✅ HomePage already exists"
fi

# 2. Features page
if [ ! -f src/pages/public/FeaturesPage.tsx ]; then
    echo "📄 Creating FeaturesPage..."
    cat > src/pages/public/FeaturesPage.tsx << EOF
import React from 'react'
import { Helmet } from 'react-helmet-async'
import MarketingLayout from '../../components/layout/MarketingLayout'
import Features from '../../components/marketing/Features'
import CTA from '../../components/marketing/CTA'

const FeaturesPage: React.FC = () => {
  return (
    <>
      <Helmet>
        <title>Features | Coaching724</title>
        <meta name="description" content="Explore the powerful features of Coaching724's AI-enhanced coaching platform." />
      </Helmet>
      
      <MarketingLayout>
        <div className="bg-gradient-to-b from-primary/5 to-background py-16 sm:py-24">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="mx-auto max-w-3xl text-center">
              <h1 className="text-4xl font-bold tracking-tight text-foreground sm:text-5xl">
                Powerful Features for Transformative Coaching
              </h1>
              <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
                Discover the comprehensive tools and technologies that make Coaching724 the premier platform for professional coaching.
              </p>
            </div>
          </div>
        </div>
        
        <Features />
        
        <div className="py-16">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="grid grid-cols-1 gap-16 lg:grid-cols-2">
              <div>
                <h2 className="text-2xl font-bold text-foreground">AI-Enhanced Coaching</h2>
                <div className="mt-6 space-y-4 text-foreground/70">
                  <p>
                    Our platform combines human expertise with cutting-edge AI technology to provide a coaching experience that's more personalized, accessible, and effective than traditional coaching alone.
                  </p>
                  <p>
                    The Coaching724 AI system works alongside human coaches to:
                  </p>
                  <ul className="ml-6 list-disc space-y-2">
                    <li>Analyze coaching sessions to identify patterns and insights</li>
                    <li>Provide personalized recommendations based on your progress</li>
                    <li>Offer continuous support between scheduled sessions</li>
                    <li>Help coaches tailor their approach to your specific needs</li>
                    <li>Track your progress and adapt strategies as you grow</li>
                  </ul>
                </div>
              </div>
              <div className="order-first lg:order-last">
                <div className="aspect-square overflow-hidden rounded-2xl bg-foreground/5">
                  <div className="h-full w-full bg-gradient-to-br from-primary/20 to-secondary/20 p-8">
                    <div className="flex h-full flex-col items-center justify-center">
                      <svg xmlns="http://www.w3.org/2000/svg" className="h-24 w-24 text-primary" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                        <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M9.75 17L9 20l-1 1h8l-1-1-.75-3M3 13h18M5 17h14a2 2 0 002-2V5a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
                      </svg>
                      <p className="mt-8 text-center font-display text-2xl font-semibold text-foreground">
                        AI that enhances human connection, not replaces it.
                      </p>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
        
        <div className="bg-foreground/5 py-16">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="mx-auto max-w-3xl text-center">
              <h2 className="text-3xl font-bold tracking-tight text-foreground">
                Seamless Technology Integration
              </h2>
              <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
                Our platform integrates with your favorite tools to make coaching fit seamlessly into your life.
              </p>
            </div>
            
            <div className="mt-16 grid grid-cols-2 gap-8 md:grid-cols-4">
              {['Google Calendar', 'Outlook', 'Zoom', 'Microsoft Teams', 'Slack', 'Notion', 'Asana', 'Salesforce'].map((tool, index) => (
                <div key={index} className="flex items-center justify-center rounded-lg bg-white p-6 shadow-sm dark:bg-background-dark/50">
                  <span className="text-lg font-medium text-foreground">{tool}</span>
                </div>
              ))}
            </div>
          </div>
        </div>
        
        <CTA />
      </MarketingLayout>
    </>
  )
}

export default FeaturesPage
EOF
else
    echo "✅ FeaturesPage already exists"
fi

# 3. Pricing page
if [ ! -f src/pages/public/PricingPage.tsx ]; then
    echo "📄 Creating PricingPage..."
    cat > src/pages/public/PricingPage.tsx << EOF
import React from 'react'
import { Helmet } from 'react-helmet-async'
import MarketingLayout from '../../components/layout/MarketingLayout'
import Pricing from '../../components/marketing/Pricing'

const PricingPage: React.FC = () => {
  return (
    <>
      <Helmet>
        <title>Pricing | Coaching724</title>
        <meta name="description" content="Transparent pricing options for Coaching724's AI-enhanced coaching platform." />
      </Helmet>
      
      <MarketingLayout>
        <div className="bg-gradient-to-b from-primary/5 to-background py-16 sm:py-24">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="mx-auto max-w-3xl text-center">
              <h1 className="text-4xl font-bold tracking-tight text-foreground sm:text-5xl">
                Simple, Transparent Pricing
              </h1>
              <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
                Choose the plan that's right for your coaching journey. No hidden fees, no surprises.
              </p>
            </div>
          </div>
        </div>
        
        <Pricing />
        
        <div className="py-16">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="mx-auto max-w-3xl">
              <h2 className="text-2xl font-bold text-foreground text-center">Frequently Asked Questions</h2>
              <div className="mt-8 space-y-8">
                {[
                  {
                    question: 'Can I change plans later?',
                    answer: 'Yes, you can upgrade or downgrade your plan at any time. Changes take effect at the start of the next billing cycle.',
                  },
                  {
                    question: 'Is there a free trial?',
                    answer: 'Yes, we offer a 7-day free trial on all plans so you can experience the platform before committing.',
                  },
                  {
                    question: 'How do coaching sessions work?',
                    answer: 'Sessions are conducted via our integrated video platform. You can book sessions with your preferred coach based on their availability.',
                  },
                  {
                    question: 'What is the cancellation policy?',
                    answer: 'You can cancel your subscription at any time. For coaching sessions, we request at least 24 hours notice for cancellations or rescheduling.',
                  },
                  {
                    question: 'Do you offer refunds?',
                    answer: 'If you're not satisfied with your experience, contact us within 14 days of your purchase for a full refund.',
                  },
                  {
                    question: 'What payment methods do you accept?',
                    answer: 'We accept all major credit cards, PayPal, and Apple Pay.',
                  },
                ].map((faq, index) => (
                  <div key={index} className="rounded-lg border border-muted/20 bg-white p-6 shadow-sm dark:bg-background-dark/50">
                    <h3 className="text-lg font-semibold text-foreground">{faq.question}</h3>
                    <p className="mt-2 text-foreground/70">{faq.answer}</p>
                  </div>
                ))}
              </div>
            </div>
          </div>
        </div>
      </MarketingLayout>
    </>
  )
}

export default PricingPage
EOF
else
    echo "✅ PricingPage already exists"
fi

# 4. About page
if [ ! -f src/pages/public/AboutPage.tsx ]; then
    echo "📄 Creating AboutPage..."
    cat > src/pages/public/AboutPage.tsx << EOF
import React from 'react'
import { Helmet } from 'react-helmet-async'
import MarketingLayout from '../../components/layout/MarketingLayout'
import About from '../../components/marketing/About'
import CTA from '../../components/marketing/CTA'

const AboutPage: React.FC = () => {
  return (
    <>
      <Helmet>
        <title>About Us | Coaching724</title>
        <meta name="description" content="Learn about Coaching724's mission to transform professional coaching through AI technology." />
      </Helmet>
      
      <MarketingLayout>
        <div className="bg-gradient-to-b from-primary/5 to-background py-16 sm:py-24">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="mx-auto max-w-3xl text-center">
              <h1 className="text-4xl font-bold tracking-tight text-foreground sm:text-5xl">
                About Coaching724
              </h1>
              <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
                We're on a mission to democratize access to high-quality coaching through technology that amplifies human expertise.
              </p>
            </div>
          </div>
        </div>
        
        <About />
        <CTA />
      </MarketingLayout>
    </>
  )
}

export default AboutPage
EOF
else
    echo "✅ AboutPage already exists"
fi

# 5. Contact page
if [ ! -f src/pages/public/ContactPage.tsx ]; then
    echo "📄 Creating ContactPage..."
    cat > src/pages/public/ContactPage.tsx << EOF
import React from 'react'
import { Helmet } from 'react-helmet-async'
import MarketingLayout from '../../components/layout/MarketingLayout'
import Contact from '../../components/marketing/Contact'

const ContactPage: React.FC = () => {
  return (
    <>
      <Helmet>
        <title>Contact Us | Coaching724</title>
        <meta name="description" content="Get in touch with the Coaching724 team. We're here to help with any questions about our AI-enhanced coaching platform." />
      </Helmet>
      
      <MarketingLayout>
        <div className="bg-gradient-to-b from-primary/5 to-background py-16 sm:py-24">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="mx-auto max-w-3xl text-center">
              <h1 className="text-4xl font-bold tracking-tight text-foreground sm:text-5xl">
                Contact Us
              </h1>
              <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
                Have questions about Coaching724? Our team is here to help.
              </p>
            </div>
          </div>
        </div>
        
        <Contact />
      </MarketingLayout>
    </>
  )
}

export default ContactPage
EOF
else
    echo "✅ ContactPage already exists"
fi

# 6. Blog page
if [ ! -f src/pages/public/BlogPage.tsx ]; then
    echo "📄 Creating BlogPage..."
    cat > src/pages/public/BlogPage.tsx << EOF
import React from 'react'
import { Helmet } from 'react-helmet-async'
import MarketingLayout from '../../components/layout/MarketingLayout'
import BlogPost from '../../components/marketing/BlogPost'

const BlogPage: React.FC = () => {
  // Sample blog posts data
  const blogPosts = [
    {
      title: 'How AI is Transforming the Coaching Industry',
      excerpt: 'Explore the ways artificial intelligence is enhancing traditional coaching methodologies and creating more personalized experiences.',
      date: 'May 15, 2023',
      author: {
        name: 'Alexandra Chen',
        avatar: '',
      },
      category: 'AI & Coaching',
      slug: 'how-ai-is-transforming-coaching-industry',
      image: 'https://images.unsplash.com/photo-1531482615713-2afd69097998?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1470&q=80',
      featured: true,
    },
    {
      title: '5 Key Skills Every Modern Leader Needs to Develop',
      excerpt: 'In today's rapidly changing business landscape, leaders need to cultivate these essential skills to stay ahead.',
      date: 'April 28, 2023',
      author: {
        name: 'Marcus Johnson',
        avatar: '',
      },
      category: 'Leadership',
      slug: '5-key-skills-modern-leaders-need',
      image: 'https://images.unsplash.com/photo-1552664730-d307ca884978?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1470&q=80',
    },
    {
      title: 'The Science Behind Effective Goal Setting',
      excerpt: 'Learn the psychological principles that make some goals more achievable than others and how to apply them to your own objectives.',
      date: 'April 12, 2023',
      author: {
        name: 'Sophia Rodriguez',
        avatar: '',
      },
      category: 'Personal Growth',
      slug: 'science-behind-effective-goal-setting',
      image: 'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1470&q=80',
    },
    {
      title: 'Balancing Work and Personal Growth: A Coach's Perspective',
      excerpt: 'Professional coaches share their insights on how to maintain a healthy balance between career ambitions and personal development.',
      date: 'March 30, 2023',
      author: {
        name: 'David Chen',
        avatar: '',
      },
      category: 'Work-Life Balance',
      slug: 'balancing-work-personal-growth',
      image: 'https://images.unsplash.com/photo-1471107340929-a87cd0f5b5f3?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1473&q=80',
    },
    {
      title: 'Client Success Story: From Burnout to Breakthrough',
      excerpt: 'Read how one executive used coaching to overcome burnout and rediscover purpose in their career and personal life.',
      date: 'March 15, 2023',
      author: {
        name: 'Priya Patel',
        avatar: '',
      },
      category: 'Success Stories',
      slug: 'client-success-burnout-breakthrough',
      image: 'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1471&q=80',
    },
    {
      title: 'The Role of Emotional Intelligence in Leadership',
      excerpt: 'Discover why emotional intelligence has become a critical factor in leadership effectiveness and how to develop it.',
      date: 'February 28, 2023',
      author: {
        name: 'Alexandra Chen',
        avatar: '',
      },
      category: 'Leadership',
      slug: 'emotional-intelligence-leadership',
      image: 'https://images.unsplash.com/photo-1521791136064-7986c2920216?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1469&q=80',
    },
  ]

  // Categories for filtering
  const categories = ['All', 'Leadership', 'Personal Growth', 'AI & Coaching', 'Work-Life Balance', 'Success Stories']

  return (
    <>
      <Helmet>
        <title>Blog | Coaching724</title>
        <meta name="description" content="Insights, tips, and stories from the world of professional coaching and personal development." />
      </Helmet>
      
      <MarketingLayout>
        <div className="bg-gradient-to-b from-primary/5 to-background py-16 sm:py-24">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="mx-auto max-w-3xl text-center">
              <h1 className="text-4xl font-bold tracking-tight text-foreground sm:text-5xl">
                Coaching Insights
              </h1>
              <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
                Articles, guides, and success stories from our coaches and AI research team.
              </p>
            </div>
          </div>
        </div>
        
        <div className="py-16">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="mb-12 flex flex-wrap items-center justify-center gap-3">
              {categories.map((category, index) => (
                <button
                  key={index}
                  className={\`rounded-full px-4 py-2 text-sm font-medium \${
                    index === 0
                      ? 'bg-primary text-white'
                      : 'bg-foreground/5 text-foreground/70 hover:bg-foreground/10'
                  }\`}
                >
                  {category}
                </button>
              ))}
            </div>
            
            <div className="grid grid-cols-1 gap-8 sm:grid-cols-2 lg:grid-cols-3">
              {blogPosts.map((post, index) => (
                <BlogPost
                  key={index}
                  {...post}
                  className={index === 0 ? 'sm:col-span-2' : ''}
                  featured={index === 0}
                />
              ))}
            </div>
            
            <div className="mt-12 flex justify-center">
              <button className="btn-outline">Load More Articles</button>
            </div>
          </div>
        </div>
      </MarketingLayout>
    </>
  )
}

export default BlogPage
EOF
else
    echo "✅ BlogPage already exists"
fi

# Update App.tsx to add public routes
if [ -f src/App.tsx ]; then
    echo "📝 Updating App component with public routes..."
    cat > src/App.tsx << EOF
import { Routes, Route } from 'react-router-dom'
import { Suspense, lazy } from 'react'
import { HelmetProvider } from 'react-helmet-async'
import { ThemeProvider } from './context/ThemeContext'
import { AuthProvider } from './context/AuthContext'
import { ROUTES } from './utils/constants'

// Lazy-loaded pages
// Public pages
const HomePage = lazy(() => import('./pages/public/HomePage'))
const FeaturesPage = lazy(() => import('./pages/public/FeaturesPage'))
const PricingPage = lazy(() => import('./pages/public/PricingPage'))
const AboutPage = lazy(() => import('./pages/public/AboutPage'))
const ContactPage = lazy(() => import('./pages/public/ContactPage'))
const BlogPage = lazy(() => import('./pages/public/BlogPage'))

// Auth pages
const LoginPage = lazy(() => import('./pages/auth/LoginPage'))
const RegisterPage = lazy(() => import('./pages/auth/RegisterPage'))
const ForgotPasswordPage = lazy(() => import('./pages/auth/ForgotPasswordPage'))
const UpdatePasswordPage = lazy(() => import('./pages/auth/UpdatePasswordPage'))

// Other pages
const NotFound = lazy(() => import('./pages/NotFound'))

// Loading component
const Loading = () => (
  <div className="flex items-center justify-center min-h-screen">
    <div className="animate-spin-slow text-primary">
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
        <path fillRule="evenodd" d="M4.755 10.059a7.5 7.5 0 0112.548-3.364l1.903 1.903h-3.183a.75.75 0 100 1.5h4.992a.75.75 0 00.75-.75V4.356a.75.75 0 00-1.5 0v3.18l-1.9-1.9A9 9 0 003.306 9.67a.75.75 0 101.45.388zm15.408 3.352a.75.75 0 00-.919.53 7.5 7.5 0 01-12.548 3.364l-1.902-1.903h3.183a.75.75 0 000-1.5H2.984a.75.75 0 00-.75.75v4.992a.75.75 0 001.5 0v-3.18l1.9 1.9a9 9 0 0015.059-4.035.75.75 0 00-.53-.918z" clipRule="evenodd" />
      </svg>
    </div>
  </div>
)

function App() {
  return (
    <HelmetProvider>
      <ThemeProvider>
        <AuthProvider>
          <Suspense fallback={<Loading />}>
            <Routes>
              {/* Public routes */}
              <Route path={ROUTES.HOME} element={<HomePage />} />
              <Route path={ROUTES.PUBLIC.FEATURES} element={<FeaturesPage />} />
              <Route path={ROUTES.PUBLIC.PRICING} element={<PricingPage />} />
              <Route path={ROUTES.PUBLIC.ABOUT} element={<AboutPage />} />
              <Route path={ROUTES.PUBLIC.CONTACT} element={<ContactPage />} />
              <Route path={ROUTES.PUBLIC.BLOG} element={<BlogPage />} />
              
              {/* Auth routes */}
              <Route path={ROUTES.AUTH.LOGIN} element={<LoginPage />} />
              <Route path={ROUTES.AUTH.REGISTER} element={<RegisterPage />} />
              <Route path={ROUTES.AUTH.FORGOT_PASSWORD} element={<ForgotPasswordPage />} />
              <Route path={ROUTES.AUTH.RESET_PASSWORD} element={<UpdatePasswordPage />} />
              
              {/* Catch-all route */}
              <Route path="*" element={<NotFound />} />
            </Routes>
          </Suspense>
        </AuthProvider>
      </ThemeProvider>
    </HelmetProvider>
  )
}

export default App
EOF
else
    echo "❌ src/App.tsx not found, skipping update"
fi

# Update utils/constants.ts for public routes
if [ -f src/utils/constants/index.ts ]; then
    echo "📝 Updating constants with public routes..."
    cat > src/utils/constants/index.ts << EOF
// Routes
export const ROUTES = {
  HOME: '/',
  PUBLIC: {
    FEATURES: '/features',
    PRICING: '/pricing',
    ABOUT: '/about',
    BLOG: '/blog',
    CONTACT: '/contact',
  },
  AUTH: {
    LOGIN: '/auth/login',
    REGISTER: '/auth/register',
    FORGOT_PASSWORD: '/auth/forgot-password',
    RESET_PASSWORD: '/auth/reset-password',
  },
  CLIENT: {
    DASHBOARD: '/client/dashboard',
    SESSIONS: '/client/sessions',
    COACHES: '/client/coaches',
    PROFILE: '/client/profile',
  },
  COACH: {
    DASHBOARD: '/coach/dashboard',
    CLIENTS: '/coach/clients',
    SESSIONS: '/coach/sessions',
    PROFILE: '/coach/profile',
  },
  ADMIN: {
    DASHBOARD: '/admin/dashboard',
    USERS: '/admin/users',
    COACHES: '/admin/coaches',
    SETTINGS: '/admin/settings',
  },
}

// API Endpoints
export const API_ENDPOINTS = {
  AUTH: {
    LOGIN: '/auth/login',
    REGISTER: '/auth/register',
    LOGOUT: '/auth/logout',
    FORGOT_PASSWORD: '/auth/forgot-password',
    RESET_PASSWORD: '/auth/reset-password',
  },
  USERS: {
    GET: '/users',
    GET_BY_ID: (id: string) => \`/users/\${id}\`,
    CREATE: '/users',
    UPDATE: (id: string) => \`/users/\${id}\`,
    DELETE: (id: string) => \`/users/\${id}\`,
  },
  COACHES: {
    GET: '/coaches',
    GET_BY_ID: (id: string) => \`/coaches/\${id}\`,
    CREATE: '/coaches',
    UPDATE: (id: string) => \`/coaches/\${id}\`,
    DELETE: (id: string) => \`/coaches/\${id}\`,
  },
  SESSIONS: {
    GET: '/sessions',
    GET_BY_ID: (id: string) => \`/sessions/\${id}\`,
    CREATE: '/sessions',
    UPDATE: (id: string) => \`/sessions/\${id}\`,
    DELETE: (id: string) => \`/sessions/\${id}\`,
  },
}

// Error codes
export const ERROR_CODES = {
  AUTHENTICATION_ERROR: 'auth/error',
  PERMISSION_DENIED: 'permission-denied',
  NOT_FOUND: 'not-found',
  VALIDATION_ERROR: 'validation-error',
  SERVER_ERROR: 'server-error',
}

// Local storage keys
export const STORAGE_KEYS = {
  AUTH_TOKEN: 'auth_token',
  USER: 'user',
  THEME: 'theme',
}

// Regex patterns
export const REGEX = {
  EMAIL: /^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/,
  PASSWORD: /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$/,
  PHONE: /^\+?[0-9]{10,15}$/,
  URL: /^(https?:\/\/)?([\da-z.-]+)\.([a-z.]{2,6})([/\w .-]*)*\/?$/,
}
EOF
else
    echo "❌ src/utils/constants/index.ts not found, skipping update"
fi

# Add SEO optimization
echo "🔍 Setting up SEO optimization..."
if [ ! -f public/robots.txt ]; then
    cat > public/robots.txt << EOF
# robots.txt file for Coaching724
User-agent: *
Allow: /

Sitemap: https://coaching724.com/sitemap.xml
EOF
fi

if [ ! -f public/sitemap.xml ]; then
    cat > public/sitemap.xml << EOF
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url>
    <loc>https://coaching724.com/</loc>
    <changefreq>weekly</changefreq>
    <priority>1.0</priority>
  </url>
  <url>
    <loc>https://coaching724.com/features</loc>
    <changefreq>monthly</changefreq>
    <priority>0.8</priority>
  </url>
  <url>
    <loc>https://coaching724.com/pricing</loc>
    <changefreq>monthly</changefreq>
    <priority>0.8</priority>
  </url>
  <url>
    <loc>https://coaching724.com/about</loc>
    <changefreq>monthly</changefreq>
    <priority>0.7</priority>
  </url>
  <url>
    <loc>https://coaching724.com/blog</loc>
    <changefreq>weekly</changefreq>
    <priority>0.6</priority>
  </url>
  <url>
    <loc>https://coaching724.com/contact</loc>
    <changefreq>monthly</changefreq>
    <priority>0.5</priority>
  </url>
  <url>
    <loc>https://coaching724.com/auth/login</loc>
    <changefreq>monthly</changefreq>
    <priority>0.5</priority>
  </url>
  <url>
    <loc>https://coaching724.com/auth/register</loc>
    <changefreq>monthly</changefreq>
    <priority>0.5</priority>
  </url>
</urlset>
EOF
fi

if [ ! -f public/manifest.json ]; then
    cat > public/manifest.json << EOF
{
  "name": "Coaching724",
  "short_name": "Coaching724",
  "description": "AI-Enhanced Professional Coaching Platform",
  "start_url": "/",
  "display": "standalone",
  "background_color": "#ffffff",
  "theme_color": "#17A79D",
  "icons": [
    {
      "src": "/icons/icon-192x192.png",
      "sizes": "192x192",
      "type": "image/png"
    },
    {
      "src": "/icons/icon-512x512.png",
      "sizes": "512x512",
      "type": "image/png"
    }
  ]
}
EOF
fi

# Create necessary directories for PWA icons
mkdir -p public/icons

# Update project status
if [ -f .project/STATUS.md ]; then
    # Update completed components
    sed -i '' '/### Completed Components:/a\\
- Public site implementation complete\
- Marketing pages (Home, Features, Pricing, etc.)\
- Marketing components (Hero, Features, Testimonials, etc.)\
- SEO optimization' .project/STATUS.md 2>/dev/null || sed -i '/### Completed Components:/a\
- Public site implementation complete\
- Marketing pages (Home, Features, Pricing, etc.)\
- Marketing components (Hero, Features, Testimonials, etc.)\
- SEO optimization' .project/STATUS.md
    
    # Update in progress
    sed -i '' 's/- Public site implementation/- Localization implementation/' .project/STATUS.md 2>/dev/null || sed -i 's/- Public site implementation/- Localization implementation/' .project/STATUS.md
fi

# Copy this script to the scripts directory if running from a different location
if [ ! -f scripts/setup/setup-public-site.sh ]; then
    cp "$0" scripts/setup/setup-public-site.sh 2>/dev/null || :
    chmod +x scripts/setup/setup-public-site.sh
fi

echo "✅ Public marketing site setup complete!"
echo "🚀 Next steps:"
echo "  1. Run './scripts/setup/setup-localization.sh' to set up internationalization"
echo "  2. Run './scripts/setup/setup-client-portal.sh' to set up the client portal"
echo "  3. Run 'pnpm dev' to start the development server and view the public site"

exit 0
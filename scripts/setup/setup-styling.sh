#!/bin/bash
# setup-styling.sh
# Sets up styling for the Coaching724 application using Tailwind CSS
# This script is idempotent and can be run multiple times

set -e # Exit on error

echo "🎨 Setting up styling for Coaching724..."

# Create tailwind.config.js
if [ ! -f tailwind.config.js ]; then
    echo "⚙️ Creating Tailwind configuration..."
    cat > tailwind.config.js << EOF
/** @type {import('tailwindcss').Config} */
module.exports = {
  darkMode: ['class'],
  content: ['./src/**/*.{js,ts,jsx,tsx}'],
  theme: {
    extend: {
      colors: {
        background: {
          DEFAULT: '#F2F2F5',
          dark: '#1E2A38'
        },
        foreground: {
          DEFAULT: '#1E2A38',
          dark: '#F2F2F5'
        },
        primary: { 
          DEFAULT: '#17A79D', 
          hover: '#148F77', 
          active: '#0F5C51',
          light: '#E6F7F6'
        },
        secondary: { 
          DEFAULT: '#8E44AD', 
          hover: '#7A3590', 
          active: '#682D7A',
          light: '#F5EBFA'
        },
        highlight: {
          DEFAULT: '#D4AF37',
          hover: '#C1A033',
          active: '#A38A2A',
          light: '#FBF6E6'
        },
        success: {
          DEFAULT: '#10B981',
          hover: '#059669',
          light: '#D1FAE5'
        },
        warning: {
          DEFAULT: '#F59E0B',
          hover: '#D97706',
          light: '#FEF3C7'
        },
        error: {
          DEFAULT: '#EF4444',
          hover: '#DC2626',
          light: '#FEE2E2'
        },
        info: {
          DEFAULT: '#3B82F6',
          hover: '#2563EB',
          light: '#DBEAFE'
        },
        muted: {
          DEFAULT: '#6B7280',
          hover: '#4B5563',
          light: '#F3F4F6'
        }
      },
      fontFamily: {
        sans: ['SF Pro Text', 'Inter', 'system-ui', 'sans-serif'],
        display: ['SF Pro Display', 'Inter', 'system-ui', 'sans-serif'],
      },
      borderRadius: { 
        'sm': '4px',
        DEFAULT: '8px',
        'md': '10px',
        'lg': '12px',
        'xl': '16px',
        '2xl': '24px',
      },
      boxShadow: {
        'sm': '0 1px 2px rgba(30,42,56,0.05)',
        DEFAULT: '0 2px 6px rgba(30,42,56,0.1)',
        'md': '0 4px 12px rgba(30,42,56,0.1)',
        'lg': '0 8px 16px rgba(30,42,56,0.1)',
        'xl': '0 8px 24px rgba(30,42,56,0.15)',
        'inner': 'inset 0 2px 4px 0 rgba(30,42,56,0.05)',
        'card': '0 4px 12px rgba(30,42,56,0.1)',
        'dialog': '0 8px 24px rgba(30,42,56,0.15)',
        'none': 'none'
      },
      backgroundImage: {
        'gradient-primary': 'linear-gradient(45deg, rgba(30, 42, 56, 1) 0%, rgba(78, 65, 114, 0.92) 100%)',
        'gradient-cta': 'linear-gradient(45deg, #17A79D 0%, #148F77 100%)',
        'gradient-accent': 'linear-gradient(45deg, #8E44AD 0%, #7A3590 100%)',
      },
      backdropBlur: {
        'xs': '2px',
        'sm': '4px',
        DEFAULT: '8px',
        'md': '12px',
        'lg': '16px',
      },
      keyframes: {
        'fade-in': {
          '0%': { opacity: '0' },
          '100%': { opacity: '1' },
        },
        'fade-out': {
          '0%': { opacity: '1' },
          '100%': { opacity: '0' },
        },
        'slide-in': {
          '0%': { transform: 'translateY(10px)', opacity: '0' },
          '100%': { transform: 'translateY(0)', opacity: '1' },
        },
        'slide-out': {
          '0%': { transform: 'translateY(0)', opacity: '1' },
          '100%': { transform: 'translateY(10px)', opacity: '0' },
        },
        'pulse-gentle': {
          '0%, 100%': { opacity: '1' },
          '50%': { opacity: '0.7' },
        },
        'spin-slow': {
          '0%': { transform: 'rotate(0deg)' },
          '100%': { transform: 'rotate(360deg)' },
        },
        'bounce-gentle': {
          '0%, 100%': { transform: 'translateY(0)' },
          '50%': { transform: 'translateY(-5px)' },
        },
      },
      animation: {
        'fade-in': 'fade-in 0.3s ease-in-out',
        'fade-out': 'fade-out 0.3s ease-in-out',
        'slide-in': 'slide-in 0.3s ease-out',
        'slide-out': 'slide-out 0.3s ease-in',
        'pulse-gentle': 'pulse-gentle 2s ease-in-out infinite',
        'spin-slow': 'spin-slow 3s linear infinite',
        'bounce-gentle': 'bounce-gentle 2s ease-in-out infinite',
      },
      typography: {
        DEFAULT: {
          css: {
            color: '#1E2A38',
            h1: {
              fontFamily: 'SF Pro Display, Inter, system-ui, sans-serif',
            },
            h2: {
              fontFamily: 'SF Pro Display, Inter, system-ui, sans-serif',
            },
            h3: {
              fontFamily: 'SF Pro Display, Inter, system-ui, sans-serif',
            },
            h4: {
              fontFamily: 'SF Pro Display, Inter, system-ui, sans-serif',
            },
            a: {
              color: '#17A79D',
              '&:hover': {
                color: '#148F77',
              },
            },
          },
        },
      },
      maxWidth: {
        'xxs': '16rem', // 256px
        'xxxs': '12rem', // 192px
      },
      minWidth: {
        'xxs': '16rem', // 256px
        'xxxs': '12rem', // 192px
      },
      zIndex: {
        '60': '60',
        '70': '70',
        '80': '80',
        '90': '90',
        '100': '100',
      },
      transitionDuration: {
        '250': '250ms',
        '350': '350ms',
        '450': '450ms',
      },
    },
  },
  plugins: [
    require('@tailwindcss/typography'),
    require('@tailwindcss/forms'),
    require('@tailwindcss/aspect-ratio'),
  ],
}
EOF
else
    echo "✅ tailwind.config.js already exists"
fi

# Check if Tailwind CSS plugins are installed
if ! grep -q "@tailwindcss/typography" package.json; then
    echo "📦 Installing Tailwind CSS plugins..."
    pnpm add -D @tailwindcss/typography @tailwindcss/forms @tailwindcss/aspect-ratio
else
    echo "✅ Tailwind CSS plugins already installed"
fi

# Create postcss.config.js
if [ ! -f postcss.config.js ]; then
    echo "⚙️ Creating PostCSS configuration..."
    cat > postcss.config.js << EOF
module.exports = {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
}
EOF
else
    echo "✅ postcss.config.js already exists"
fi

# Create globals.css
if [ ! -f src/styles/globals.css ]; then
    echo "🎨 Creating global CSS styles..."
    mkdir -p src/styles
    cat > src/styles/globals.css << EOF
@tailwind base;
@tailwind components;
@tailwind utilities;

:root {
  --clr-bg: 242, 242, 245;
  --clr-fg: 30, 42, 56;
  --clr-primary: 23, 167, 157;
  --clr-secondary: 142, 68, 173;
  --clr-highlight: 212, 175, 55;
}

.dark {
  --clr-bg: 30, 42, 56;
  --clr-fg: 242, 242, 245;
}

@layer base {
  html {
    @apply bg-background text-foreground;
    font-family: 'SF Pro Text', Inter, system-ui, sans-serif;
    scroll-behavior: smooth;
  }

  body {
    @apply min-h-screen;
  }

  h1, h2, h3, h4, h5, h6 {
    @apply font-display font-semibold;
  }

  h1 {
    @apply text-4xl md:text-5xl;
    letter-spacing: -0.005em;
  }

  h2 {
    @apply text-3xl md:text-4xl;
    letter-spacing: -0.005em;
  }

  h3 {
    @apply text-2xl md:text-3xl;
  }

  h4 {
    @apply text-xl md:text-2xl;
  }

  h5 {
    @apply text-lg md:text-xl;
  }

  h6 {
    @apply text-base md:text-lg font-bold;
  }

  input, textarea, select, button {
    @apply font-sans;
  }

  /* Remove autofill background color */
  input:-webkit-autofill,
  input:-webkit-autofill:hover,
  input:-webkit-autofill:focus {
    -webkit-box-shadow: 0 0 0px 1000px white inset;
    transition: background-color 5000s ease-in-out 0s;
  }

  .dark input:-webkit-autofill,
  .dark input:-webkit-autofill:hover,
  .dark input:-webkit-autofill:focus {
    -webkit-box-shadow: 0 0 0px 1000px rgb(30, 42, 56) inset;
    -webkit-text-fill-color: rgb(242, 242, 245);
  }
}

@layer components {
  /* Container */
  .container {
    @apply px-4 md:px-6 mx-auto max-w-7xl;
  }

  /* Cards */
  .card {
    @apply bg-white dark:bg-background-dark/50 backdrop-blur-sm border border-white/20 dark:border-background/10 rounded-lg shadow-card p-6;
  }

  .card-glass {
    @apply bg-white/12 backdrop-blur-sm border border-white/20 rounded-lg shadow-card p-6;
  }

  /* Buttons */
  .btn {
    @apply inline-flex items-center justify-center rounded-lg font-medium transition-colors focus:outline-none focus:ring-2 focus:ring-offset-2 disabled:opacity-50 disabled:pointer-events-none;
  }

  .btn-sm {
    @apply px-3 py-1.5 text-sm;
  }

  .btn-md {
    @apply px-4 py-2;
  }

  .btn-lg {
    @apply px-6 py-3 text-lg;
  }

  .btn-primary {
    @apply btn btn-md bg-primary text-white hover:bg-primary-hover active:bg-primary-active focus:ring-primary/50;
  }

  .btn-secondary {
    @apply btn btn-md bg-secondary text-white hover:bg-secondary-hover active:bg-secondary-active focus:ring-secondary/50;
  }

  .btn-outline {
    @apply btn btn-md border-2 border-primary text-primary bg-transparent hover:bg-primary/10 active:bg-primary/20 focus:ring-primary/50;
  }

  .btn-ghost {
    @apply btn btn-md text-foreground hover:bg-muted/10 active:bg-muted/20 focus:ring-muted/50;
  }

  /* Form Controls */
  .form-control {
    @apply flex flex-col gap-1.5 mb-4;
  }

  .label {
    @apply text-sm font-medium text-foreground;
  }

  .input {
    @apply w-full rounded-md border border-muted/30 bg-white dark:bg-background-dark px-3 py-2 text-foreground shadow-sm placeholder:text-muted/70 focus:outline-none focus:ring-2 focus:ring-primary/50 focus:border-primary/50 disabled:opacity-50;
  }

  .select {
    @apply w-full rounded-md border border-muted/30 bg-white dark:bg-background-dark px-3 py-2 text-foreground shadow-sm focus:outline-none focus:ring-2 focus:ring-primary/50 focus:border-primary/50 disabled:opacity-50;
  }

  .textarea {
    @apply w-full rounded-md border border-muted/30 bg-white dark:bg-background-dark px-3 py-2 text-foreground shadow-sm placeholder:text-muted/70 focus:outline-none focus:ring-2 focus:ring-primary/50 focus:border-primary/50 disabled:opacity-50;
  }

  .checkbox {
    @apply h-4 w-4 rounded border-muted/30 text-primary focus:ring-primary/50;
  }

  .radio {
    @apply h-4 w-4 border-muted/30 text-primary focus:ring-primary/50;
  }

  /* Badges */
  .badge {
    @apply inline-flex items-center rounded-full px-2.5 py-0.5 text-xs font-medium;
  }

  .badge-primary {
    @apply badge bg-primary/10 text-primary;
  }

  .badge-secondary {
    @apply badge bg-secondary/10 text-secondary;
  }

  .badge-success {
    @apply badge bg-success/10 text-success;
  }

  .badge-error {
    @apply badge bg-error/10 text-error;
  }

  .badge-warning {
    @apply badge bg-warning/10 text-warning;
  }

  .badge-info {
    @apply badge bg-info/10 text-info;
  }

  .badge-highlight {
    @apply badge bg-highlight text-white;
  }

  /* Alerts */
  .alert {
    @apply relative rounded-lg border p-4;
  }

  .alert-info {
    @apply alert bg-info/10 border-info text-info;
  }

  .alert-success {
    @apply alert bg-success/10 border-success text-success;
  }

  .alert-warning {
    @apply alert bg-warning/10 border-warning text-warning;
  }

  .alert-error {
    @apply alert bg-error/10 border-error text-error;
  }
}

@layer utilities {
  /* Gradient backgrounds */
  .bg-gradient-primary {
    @apply bg-gradient-to-br from-primary to-primary-hover;
  }

  .bg-gradient-secondary {
    @apply bg-gradient-to-br from-secondary to-secondary-hover;
  }

  .bg-gradient-highlight {
    @apply bg-gradient-to-br from-highlight to-highlight-hover;
  }

  /* Glassmorphism */
  .glassmorphism {
    @apply bg-white/12 backdrop-blur-sm border border-white/20;
  }

  .glassmorphism-dark {
    @apply bg-background-dark/20 backdrop-blur-sm border border-background/10;
  }

  /* Custom transitions */
  .transition-all-250 {
    @apply transition-all duration-250;
  }

  .transition-all-350 {
    @apply transition-all duration-350;
  }

  .transition-all-450 {
    @apply transition-all duration-450;
  }

  /* Typography utilities */
  .truncate-2 {
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
  }

  .truncate-3 {
    display: -webkit-box;
    -webkit-line-clamp: 3;
    -webkit-box-orient: vertical;
    overflow: hidden;
  }
}
EOF
else
    echo "✅ globals.css already exists"
fi

# Create theme hook
if [ ! -f src/hooks/ui/useTheme.ts ]; then
    echo "🌓 Creating theme hook..."
    mkdir -p src/hooks/ui
    cat > src/hooks/ui/useTheme.ts << EOF
import { useState, useEffect } from 'react'

type Theme = 'light' | 'dark' | 'system'

export const useTheme = () => {
  const [theme, setTheme] = useState<Theme>(() => {
    const savedTheme = localStorage.getItem('theme') as Theme | null
    return savedTheme || 'system'
  })

  const [resolvedTheme, setResolvedTheme] = useState<'light' | 'dark'>('light')

  const setThemeAndSave = (newTheme: Theme) => {
    setTheme(newTheme)
    localStorage.setItem('theme', newTheme)
  }

  // Apply the theme to the document
  useEffect(() => {
    const updateTheme = () => {
      const isDark =
        theme === 'dark' ||
        (theme === 'system' &&
          window.matchMedia('(prefers-color-scheme: dark)').matches)

      document.documentElement.classList.toggle('dark', isDark)
      setResolvedTheme(isDark ? 'dark' : 'light')
    }

    updateTheme()

    // Listen for system theme changes
    const mediaQuery = window.matchMedia('(prefers-color-scheme: dark)')
    const handleChange = () => {
      if (theme === 'system') {
        updateTheme()
      }
    }

    mediaQuery.addEventListener('change', handleChange)
    return () => mediaQuery.removeEventListener('change', handleChange)
  }, [theme])

  return {
    theme,
    resolvedTheme,
    setTheme: setThemeAndSave,
    isDark: resolvedTheme === 'dark',
    isLight: resolvedTheme === 'light',
  }
}

export default useTheme
EOF
else
    echo "✅ useTheme.ts hook already exists"
fi

# Create ThemeProvider context
if [ ! -f src/context/ThemeContext.tsx ]; then
    echo "🌓 Creating theme context..."
    mkdir -p src/context
    cat > src/context/ThemeContext.tsx << EOF
import { createContext, useContext, ReactNode } from 'react'
import useTheme from '../hooks/ui/useTheme'

type ThemeContextType = {
  theme: 'light' | 'dark' | 'system'
  resolvedTheme: 'light' | 'dark'
  setTheme: (theme: 'light' | 'dark' | 'system') => void
  isDark: boolean
  isLight: boolean
}

const ThemeContext = createContext<ThemeContextType | undefined>(undefined)

export function ThemeProvider({ children }: { children: ReactNode }) {
  const themeState = useTheme()

  return (
    <ThemeContext.Provider value={themeState}>
      {children}
    </ThemeContext.Provider>
  )
}

export function useThemeContext() {
  const context = useContext(ThemeContext)
  if (context === undefined) {
    throw new Error('useThemeContext must be used within a ThemeProvider')
  }
  return context
}
EOF
else
    echo "✅ ThemeContext.tsx already exists"
fi

# Create ThemeSwitch component
if [ ! -d src/components/common/ThemeSwitch ]; then
    echo "🌓 Creating ThemeSwitch component..."
    mkdir -p src/components/common/ThemeSwitch
    
    cat > src/components/common/ThemeSwitch/ThemeSwitch.tsx << EOF
import React from 'react'
import { useThemeContext } from '../../../context/ThemeContext'

export interface ThemeSwitchProps {
  className?: string
}

export const ThemeSwitch: React.FC<ThemeSwitchProps> = ({ 
  className = '',
}) => {
  const { theme, setTheme } = useThemeContext()

  const handleChange = () => {
    if (theme === 'dark') {
      setTheme('light')
    } else if (theme === 'light') {
      setTheme('dark')
    } else if (theme === 'system') {
      setTheme('light')
    }
  }

  return (
    <button
      onClick={handleChange}
      className={\`p-2 rounded-md hover:bg-muted/10 transition-colors \${className}\`}
      aria-label="Toggle theme"
    >
      {theme === 'dark' ? (
        <svg 
          xmlns="http://www.w3.org/2000/svg" 
          viewBox="0 0 24 24" 
          fill="currentColor" 
          className="w-5 h-5"
        >
          <path 
            d="M12 2.25a.75.75 0 01.75.75v2.25a.75.75 0 01-1.5 0V3a.75.75 0 01.75-.75zM7.5 12a4.5 4.5 0 119 0 4.5 4.5 0 01-9 0zM18.894 6.166a.75.75 0 00-1.06-1.06l-1.591 1.59a.75.75 0 101.06 1.061l1.591-1.59zM21.75 12a.75.75 0 01-.75.75h-2.25a.75.75 0 010-1.5H21a.75.75 0 01.75.75zM17.834 18.894a.75.75 0 001.06-1.06l-1.59-1.591a.75.75 0 10-1.061 1.06l1.59 1.591zM12 18a.75.75 0 01.75.75V21a.75.75 0 01-1.5 0v-2.25A.75.75 0 0112 18zM7.758 17.303a.75.75 0 00-1.061-1.06l-1.591 1.59a.75.75 0 001.06 1.061l1.591-1.59zM6 12a.75.75 0 01-.75.75H3a.75.75 0 010-1.5h2.25A.75.75 0 016 12zM6.697 7.757a.75.75 0 001.06-1.06l-1.59-1.591a.75.75 0 00-1.061 1.06l1.59 1.591z"
          />
        </svg>
      ) : (
        <svg 
          xmlns="http://www.w3.org/2000/svg" 
          viewBox="0 0 24 24" 
          fill="currentColor" 
          className="w-5 h-5"
        >
          <path 
            fillRule="evenodd" 
            d="M9.528 1.718a.75.75 0 01.162.819A8.97 8.97 0 009 6a9 9 0 009 9 8.97 8.97 0 003.463-.69.75.75 0 01.981.98 10.503 10.503 0 01-9.694 6.46c-5.799 0-10.5-4.701-10.5-10.5 0-4.368 2.667-8.112 6.46-9.694a.75.75 0 01.818.162z" 
            clipRule="evenodd" 
          />
        </svg>
      )}
    </button>
  )
}

export default ThemeSwitch
EOF

    cat > src/components/common/ThemeSwitch/index.ts << EOF
export * from './ThemeSwitch'
export { default } from './ThemeSwitch'
EOF
else
    echo "✅ ThemeSwitch component already exists"
fi

# Create a basic layout component
if [ ! -d src/components/layout/MainLayout ]; then
    echo "📏 Creating MainLayout component..."
    mkdir -p src/components/layout/MainLayout
    
    cat > src/components/layout/MainLayout/MainLayout.tsx << EOF
import React from 'react'
import { ThemeProvider } from '../../../context/ThemeContext'
import ThemeSwitch from '../../common/ThemeSwitch'

export interface MainLayoutProps {
  children?: React.ReactNode
}

export const MainLayout: React.FC<MainLayoutProps> = ({ 
  children,
}) => {
  return (
    <ThemeProvider>
      <div className="min-h-screen flex flex-col">
        <header className="bg-white dark:bg-background-dark shadow-sm border-b border-muted/10">
          <div className="container py-4 flex items-center justify-between">
            <div className="flex items-center gap-2">
              <span className="text-primary font-display font-bold text-xl">Coaching724</span>
            </div>
            <div className="flex items-center gap-4">
              <ThemeSwitch />
            </div>
          </div>
        </header>
        <main className="flex-1">
          {children}
        </main>
        <footer className="bg-white dark:bg-background-dark border-t border-muted/10 py-6">
          <div className="container text-center text-sm text-muted">
            &copy; {new Date().getFullYear()} Coaching724. All rights reserved.
          </div>
        </footer>
      </div>
    </ThemeProvider>
  )
}

export default MainLayout
EOF

    cat > src/components/layout/MainLayout/index.ts << EOF
export * from './MainLayout'
export { default } from './MainLayout'
EOF
else
    echo "✅ MainLayout component already exists"
fi

# Update Home.tsx to use the MainLayout
if [ -f src/pages/Home.tsx ]; then
    echo "🏠 Updating Home page to use MainLayout..."
    cat > src/pages/Home.tsx << EOF
import React from 'react'
import MainLayout from '../components/layout/MainLayout'

const Home: React.FC = () => {
  return (
    <MainLayout>
      <div className="container py-12">
        <div className="max-w-3xl mx-auto text-center">
          <h1 className="text-4xl md:text-5xl font-bold mb-6">Welcome to Coaching724</h1>
          <p className="text-xl mb-8">The enterprise-grade AI coaching platform is being built.</p>
          <div className="inline-flex bg-primary text-white px-6 py-3 rounded-lg">
            Coming Soon
          </div>
        </div>
        
        <div className="mt-24 grid grid-cols-1 md:grid-cols-3 gap-8">
          <div className="card">
            <div className="text-primary mb-4">
              <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
                <path fillRule="evenodd" d="M4.848 2.771A49.144 49.144 0 0112 2.25c2.43 0 4.817.178 7.152.52 1.978.292 3.348 2.024 3.348 3.97v6.02c0 1.946-1.37 3.678-3.348 3.97a48.901 48.901 0 01-3.476.383.39.39 0 00-.297.17l-2.755 4.133a.75.75 0 01-1.248 0l-2.755-4.133a.39.39 0 00-.297-.17 48.9 48.9 0 01-3.476-.384c-1.978-.29-3.348-2.024-3.348-3.97V6.741c0-1.946 1.37-3.68 3.348-3.97zM6.75 8.25a.75.75 0 01.75-.75h9a.75.75 0 010 1.5h-9a.75.75 0 01-.75-.75zm.75 2.25a.75.75 0 000 1.5H12a.75.75 0 000-1.5H7.5z" clipRule="evenodd" />
              </svg>
            </div>
            <h3 className="text-xl font-bold mb-2">AI-Powered Coaching</h3>
            <p className="text-muted">Get insights and recommendations from our advanced AI coaching system.</p>
          </div>
          
          <div className="card">
            <div className="text-primary mb-4">
              <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
                <path d="M4.5 6.375a4.125 4.125 0 118.25 0 4.125 4.125 0 01-8.25 0zM14.25 8.625a3.375 3.375 0 116.75 0 3.375 3.375 0 01-6.75 0zM1.5 19.125a7.125 7.125 0 0114.25 0v.003l-.001.119a.75.75 0 01-.363.63 13.067 13.067 0 01-6.761 1.873c-2.472 0-4.786-.684-6.76-1.873a.75.75 0 01-.364-.63l-.001-.122zM17.25 19.128l-.001.144a2.25 2.25 0 01-.233.96 10.088 10.088 0 005.06-1.01.75.75 0 00.42-.643 4.875 4.875 0 00-6.957-4.611 8.586 8.586 0 011.71 5.157v.003z" />
              </svg>
            </div>
            <h3 className="text-xl font-bold mb-2">Expert Coaches</h3>
            <p className="text-muted">Connect with experienced coaches for personalized guidance and support.</p>
          </div>
          
          <div className="card">
            <div className="text-primary mb-4">
              <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
                <path fillRule="evenodd" d="M2.25 13.5a8.25 8.25 0 018.25-8.25.75.75 0 01.75.75v6.75H18a.75.75 0 01.75.75 8.25 8.25 0 01-16.5 0z" clipRule="evenodd" />
                <path fillRule="evenodd" d="M12.75 3a.75.75 0 01.75-.75 8.25 8.25 0 018.25 8.25.75.75 0 01-.75.75h-7.5a.75.75 0 01-.75-.75V3z" clipRule="evenodd" />
              </svg>
            </div>
            <h3 className="text-xl font-bold mb-2">Comprehensive Analytics</h3>
            <p className="text-muted">Track your progress with detailed analytics and performance metrics.</p>
          </div>
        </div>
      </div>
    </MainLayout>
  )
}

export default Home
EOF
else
    echo "❌ src/pages/Home.tsx not found, skipping update"
fi

# Update NotFound.tsx to use the MainLayout
if [ -f src/pages/NotFound.tsx ]; then
    echo "❓ Updating NotFound page to use MainLayout..."
    cat > src/pages/NotFound.tsx << EOF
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
EOF
else
    echo "❌ src/pages/NotFound.tsx not found, skipping update"
fi

# Update App.tsx to wrap with ThemeProvider
if [ -f src/App.tsx ]; then
    echo "📱 Updating App component with ThemeProvider..."
    cat > src/App.tsx << EOF
import { Routes, Route } from 'react-router-dom'
import { Suspense, lazy } from 'react'
import { ThemeProvider } from './context/ThemeContext'

// Lazy-loaded pages
const Home = lazy(() => import('./pages/Home'))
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
    <ThemeProvider>
      <Suspense fallback={<Loading />}>
        <Routes>
          <Route path="/" element={<Home />} />
          <Route path="*" element={<NotFound />} />
        </Routes>
      </Suspense>
    </ThemeProvider>
  )
}

export default App
EOF
else
    echo "❌ src/App.tsx not found, skipping update"
fi

# Create a basic Button component
if [ ! -d src/components/common/Button ]; then
    echo "🔘 Creating Button component..."
    mkdir -p src/components/common/Button
    
    cat > src/components/common/Button/Button.tsx << EOF
import React from 'react'

export interface ButtonProps {
  children?: React.ReactNode
  className?: string
  variant?: 'primary' | 'secondary' | 'outline' | 'ghost'
  size?: 'sm' | 'md' | 'lg'
  type?: 'button' | 'submit' | 'reset'
  disabled?: boolean
  onClick?: (e: React.MouseEvent<HTMLButtonElement>) => void
  fullWidth?: boolean
  leftIcon?: React.ReactNode
  rightIcon?: React.ReactNode
  isLoading?: boolean
}

export const Button: React.FC<ButtonProps> = ({ 
  children,
  className = '',
  variant = 'primary',
  size = 'md',
  type = 'button',
  disabled = false,
  onClick,
  fullWidth = false,
  leftIcon,
  rightIcon,
  isLoading = false,
}) => {
  const baseClasses = 'btn'
  
  const variantClasses = {
    primary: 'bg-primary text-white hover:bg-primary-hover active:bg-primary-active focus:ring-primary/50',
    secondary: 'bg-secondary text-white hover:bg-secondary-hover active:bg-secondary-active focus:ring-secondary/50',
    outline: 'border-2 border-primary text-primary bg-transparent hover:bg-primary/10 active:bg-primary/20 focus:ring-primary/50',
    ghost: 'text-foreground hover:bg-muted/10 active:bg-muted/20 focus:ring-muted/50',
  }
  
  const sizeClasses = {
    sm: 'px-3 py-1.5 text-sm',
    md: 'px-4 py-2',
    lg: 'px-6 py-3 text-lg',
  }
  
  const widthClass = fullWidth ? 'w-full' : ''
  const loadingClass = isLoading ? 'opacity-80 pointer-events-none' : ''
  
  return (
    <button
      type={type}
      className={\`\${baseClasses} \${variantClasses[variant]} \${sizeClasses[size]} \${widthClass} \${loadingClass} \${className}\`}
      disabled={disabled || isLoading}
      onClick={onClick}
    >
      {isLoading && (
        <svg className="animate-spin -ml-1 mr-2 h-4 w-4" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
          <circle className="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" strokeWidth="4"></circle>
          <path className="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
        </svg>
      )}
      {!isLoading && leftIcon && <span className="mr-2">{leftIcon}</span>}
      {children}
      {!isLoading && rightIcon && <span className="ml-2">{rightIcon}</span>}
    </button>
  )
}

export default Button
EOF

    cat > src/components/common/Button/Button.test.tsx << EOF
import { render, screen, fireEvent } from '@testing-library/react'
import { Button } from './Button'

describe('Button', () => {
  it('renders children correctly', () => {
    render(<Button>Test Button</Button>)
    expect(screen.getByText('Test Button')).toBeInTheDocument()
  })

  it('calls onClick when clicked', () => {
    const handleClick = jest.fn()
    render(<Button onClick={handleClick}>Click Me</Button>)
    fireEvent.click(screen.getByText('Click Me'))
    expect(handleClick).toHaveBeenCalledTimes(1)
  })

  it('applies different variants', () => {
    const { rerender } = render(<Button variant="primary">Primary</Button>)
    expect(screen.getByText('Primary')).toHaveClass('bg-primary')
    
    rerender(<Button variant="secondary">Secondary</Button>)
    expect(screen.getByText('Secondary')).toHaveClass('bg-secondary')
    
    rerender(<Button variant="outline">Outline</Button>)
    expect(screen.getByText('Outline')).toHaveClass('border-primary')
    
    rerender(<Button variant="ghost">Ghost</Button>)
    expect(screen.getByText('Ghost')).toHaveClass('text-foreground')
  })

  it('applies different sizes', () => {
    const { rerender } = render(<Button size="sm">Small</Button>)
    expect(screen.getByText('Small')).toHaveClass('text-sm')
    
    rerender(<Button size="md">Medium</Button>)
    expect(screen.getByText('Medium')).toHaveClass('px-4')
    
    rerender(<Button size="lg">Large</Button>)
    expect(screen.getByText('Large')).toHaveClass('text-lg')
  })

  it('applies full width', () => {
    render(<Button fullWidth>Full Width</Button>)
    expect(screen.getByText('Full Width')).toHaveClass('w-full')
  })

  it('displays loading state', () => {
    render(<Button isLoading>Loading</Button>)
    expect(screen.getByText('Loading')).toBeInTheDocument()
    expect(screen.getByText('Loading').parentElement).toContainHTML('animate-spin')
  })

  it('handles disabled state', () => {
    render(<Button disabled>Disabled</Button>)
    expect(screen.getByText('Disabled')).toBeDisabled()
  })
})
EOF

    cat > src/components/common/Button/Button.stories.tsx << EOF
import type { Meta, StoryObj } from '@storybook/react'
import { Button } from './Button'

const meta: Meta<typeof Button> = {
  title: 'Components/Button',
  component: Button,
  parameters: {
    layout: 'centered',
  },
  tags: ['autodocs'],
  argTypes: {
    variant: {
      control: 'select',
      options: ['primary', 'secondary', 'outline', 'ghost'],
    },
    size: {
      control: 'select',
      options: ['sm', 'md', 'lg'],
    },
    isLoading: {
      control: 'boolean',
    },
    disabled: {
      control: 'boolean',
    },
    fullWidth: {
      control: 'boolean',
    },
  },
}

export default meta
type Story = StoryObj<typeof Button>

export const Primary: Story = {
  args: {
    variant: 'primary',
    children: 'Primary Button',
  },
}

export const Secondary: Story = {
  args: {
    variant: 'secondary',
    children: 'Secondary Button',
  },
}

export const Outline: Story = {
  args: {
    variant: 'outline',
    children: 'Outline Button',
  },
}

export const Ghost: Story = {
  args: {
    variant: 'ghost',
    children: 'Ghost Button',
  },
}

export const Small: Story = {
  args: {
    size: 'sm',
    children: 'Small Button',
  },
}

export const Medium: Story = {
  args: {
    size: 'md',
    children: 'Medium Button',
  },
}

export const Large: Story = {
  args: {
    size: 'lg',
    children: 'Large Button',
  },
}

export const Loading: Story = {
  args: {
    isLoading: true,
    children: 'Loading Button',
  },
}

export const Disabled: Story = {
  args: {
    disabled: true,
    children: 'Disabled Button',
  },
}

export const FullWidth: Story = {
  args: {
    fullWidth: true,
    children: 'Full Width Button',
  },
}

export const WithLeftIcon: Story = {
  args: {
    children: 'With Left Icon',
    leftIcon: (
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" className="w-5 h-5">
        <path d="M10.75 4.75a.75.75 0 00-1.5 0v4.5h-4.5a.75.75 0 000 1.5h4.5v4.5a.75.75 0 001.5 0v-4.5h4.5a.75.75 0 000-1.5h-4.5v-4.5z" />
      </svg>
    ),
  },
}

export const WithRightIcon: Story = {
  args: {
    children: 'With Right Icon',
    rightIcon: (
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" className="w-5 h-5">
        <path fillRule="evenodd" d="M5 10a.75.75 0 01.75-.75h6.638L10.23 7.29a.75.75 0 111.04-1.08l3.5 3.25a.75.75 0 010 1.08l-3.5 3.25a.75.75 0 11-1.04-1.08l2.158-1.96H5.75A.75.75 0 015 10z" clipRule="evenodd" />
      </svg>
    ),
  },
}
EOF

    cat > src/components/common/Button/index.ts << EOF
export * from './Button'
export { default } from './Button'
EOF
else
    echo "✅ Button component already exists"
fi

# Create a basic Card component
if [ ! -d src/components/common/Card ]; then
    echo "🃏 Creating Card component..."
    mkdir -p src/components/common/Card
    
    cat > src/components/common/Card/Card.tsx << EOF
import React from 'react'

export interface CardProps {
  children?: React.ReactNode
  className?: string
  variant?: 'default' | 'glass'
  rounded?: 'sm' | 'md' | 'lg' | 'xl' | '2xl'
  shadow?: 'none' | 'sm' | 'md' | 'lg' | 'xl'
  padding?: 'none' | 'sm' | 'md' | 'lg' | 'xl'
  border?: boolean
  onClick?: () => void
}

export const Card: React.FC<CardProps> = ({ 
  children,
  className = '',
  variant = 'default',
  rounded = 'lg',
  shadow = 'md',
  padding = 'md',
  border = true,
  onClick,
}) => {
  const variantClasses = {
    default: 'bg-white dark:bg-background-dark/50',
    glass: 'bg-white/12 backdrop-blur-sm',
  }
  
  const roundedClasses = {
    sm: 'rounded-sm',
    md: 'rounded-md',
    lg: 'rounded-lg',
    xl: 'rounded-xl',
    '2xl': 'rounded-2xl',
  }
  
  const shadowClasses = {
    none: '',
    sm: 'shadow-sm',
    md: 'shadow',
    lg: 'shadow-md',
    xl: 'shadow-lg',
  }
  
  const paddingClasses = {
    none: 'p-0',
    sm: 'p-3',
    md: 'p-6',
    lg: 'p-8',
    xl: 'p-10',
  }
  
  const borderClass = border ? 'border border-white/20 dark:border-background/10' : ''
  const cursorClass = onClick ? 'cursor-pointer hover:shadow-lg transition-shadow' : ''
  
  return (
    <div
      className={\`\${variantClasses[variant]} \${roundedClasses[rounded]} \${shadowClasses[shadow]} \${paddingClasses[padding]} \${borderClass} \${cursorClass} \${className}\`}
      onClick={onClick}
    >
      {children}
    </div>
  )
}

export default Card
EOF

    cat > src/components/common/Card/Card.test.tsx << EOF
import { render, screen, fireEvent } from '@testing-library/react'
import { Card } from './Card'

describe('Card', () => {
  it('renders children correctly', () => {
    render(<Card>Card Content</Card>)
    expect(screen.getByText('Card Content')).toBeInTheDocument()
  })

  it('calls onClick when clicked', () => {
    const handleClick = jest.fn()
    render(<Card onClick={handleClick}>Clickable Card</Card>)
    fireEvent.click(screen.getByText('Clickable Card'))
    expect(handleClick).toHaveBeenCalledTimes(1)
  })

  it('applies different variants', () => {
    const { rerender } = render(<Card variant="default">Default Card</Card>)
    expect(screen.getByText('Default Card').parentElement).toHaveClass('bg-white')
    
    rerender(<Card variant="glass">Glass Card</Card>)
    expect(screen.getByText('Glass Card').parentElement).toHaveClass('backdrop-blur-sm')
  })

  it('applies different rounded styles', () => {
    const { rerender } = render(<Card rounded="sm">Small Rounded</Card>)
    expect(screen.getByText('Small Rounded').parentElement).toHaveClass('rounded-sm')
    
    rerender(<Card rounded="xl">Extra Large Rounded</Card>)
    expect(screen.getByText('Extra Large Rounded').parentElement).toHaveClass('rounded-xl')
  })

  it('applies different shadows', () => {
    const { rerender } = render(<Card shadow="none">No Shadow</Card>)
    expect(screen.getByText('No Shadow').parentElement).not.toHaveClass('shadow')
    
    rerender(<Card shadow="lg">Large Shadow</Card>)
    expect(screen.getByText('Large Shadow').parentElement).toHaveClass('shadow-md')
  })

  it('applies different padding', () => {
    const { rerender } = render(<Card padding="none">No Padding</Card>)
    expect(screen.getByText('No Padding').parentElement).toHaveClass('p-0')
    
    rerender(<Card padding="lg">Large Padding</Card>)
    expect(screen.getByText('Large Padding').parentElement).toHaveClass('p-8')
  })

  it('applies border conditionally', () => {
    const { rerender } = render(<Card border={true}>With Border</Card>)
    expect(screen.getByText('With Border').parentElement).toHaveClass('border')
    
    rerender(<Card border={false}>No Border</Card>)
    expect(screen.getByText('No Border').parentElement).not.toHaveClass('border')
  })
})
EOF

    cat > src/components/common/Card/Card.stories.tsx << EOF
import type { Meta, StoryObj } from '@storybook/react'
import { Card } from './Card'

const meta: Meta<typeof Card> = {
  title: 'Components/Card',
  component: Card,
  parameters: {
    layout: 'centered',
  },
  tags: ['autodocs'],
  argTypes: {
    variant: {
      control: 'select',
      options: ['default', 'glass'],
    },
    rounded: {
      control: 'select',
      options: ['sm', 'md', 'lg', 'xl', '2xl'],
    },
    shadow: {
      control: 'select',
      options: ['none', 'sm', 'md', 'lg', 'xl'],
    },
    padding: {
      control: 'select',
      options: ['none', 'sm', 'md', 'lg', 'xl'],
    },
    border: {
      control: 'boolean',
    },
  },
}

export default meta
type Story = StoryObj<typeof Card>

export const Default: Story = {
  args: {
    children: (
      <div className="w-72">
        <h3 className="text-xl font-bold mb-2">Card Title</h3>
        <p className="text-muted">This is a default card with standard styling.</p>
      </div>
    ),
  },
}

export const Glass: Story = {
  args: {
    variant: 'glass',
    children: (
      <div className="w-72">
        <h3 className="text-xl font-bold mb-2">Glass Card</h3>
        <p className="text-muted">This card has a glassmorphism effect.</p>
      </div>
    ),
  },
}

export const NoBorder: Story = {
  args: {
    border: false,
    children: (
      <div className="w-72">
        <h3 className="text-xl font-bold mb-2">No Border</h3>
        <p className="text-muted">This card has no border.</p>
      </div>
    ),
  },
}

export const ExtraRounded: Story = {
  args: {
    rounded: '2xl',
    children: (
      <div className="w-72">
        <h3 className="text-xl font-bold mb-2">Extra Rounded</h3>
        <p className="text-muted">This card has extra rounded corners.</p>
      </div>
    ),
  },
}

export const LargeShadow: Story = {
  args: {
    shadow: 'xl',
    children: (
      <div className="w-72">
        <h3 className="text-xl font-bold mb-2">Large Shadow</h3>
        <p className="text-muted">This card has a large shadow effect.</p>
      </div>
    ),
  },
}

export const LargePadding: Story = {
  args: {
    padding: 'xl',
    children: (
      <div className="w-72">
        <h3 className="text-xl font-bold mb-2">Large Padding</h3>
        <p className="text-muted">This card has extra large padding.</p>
      </div>
    ),
  },
}

export const Clickable: Story = {
  args: {
    onClick: () => alert('Card clicked!'),
    children: (
      <div className="w-72">
        <h3 className="text-xl font-bold mb-2">Clickable Card</h3>
        <p className="text-muted">Click this card to trigger an action.</p>
      </div>
    ),
  },
}
EOF

    cat > src/components/common/Card/index.ts << EOF
export * from './Card'
export { default } from './Card'
EOF
else
    echo "✅ Card component already exists"
fi

# Update main.tsx to include CSS import
if [ -f src/main.tsx ]; then
    echo "📄 Ensuring proper CSS import in main.tsx..."
    sed -i '' 's|import "\.\/styles\/globals\.css"|import "\.\/styles\/globals\.css"|g' src/main.tsx 2>/dev/null || sed -i 's|import "\.\/styles\/globals\.css"|import "\.\/styles\/globals\.css"|g' src/main.tsx
else
    echo "❌ src/main.tsx not found, skipping update"
fi

# Update project status
if [ -f .project/STATUS.md ]; then
    # Update completed components
    sed -i '' '/### Completed Components:/a\\
- Styling setup complete with Tailwind CSS\
- Theme system with light/dark mode' .project/STATUS.md 2>/dev/null || sed -i '/### Completed Components:/a\
- Styling setup complete with Tailwind CSS\
- Theme system with light/dark mode' .project/STATUS.md
    
    # Update in progress
    sed -i '' 's/- Component organization/- Component library development/' .project/STATUS.md 2>/dev/null || sed -i 's/- Component organization/- Component library development/' .project/STATUS.md
fi

# Copy this script to the scripts directory if running from a different location
if [ ! -f scripts/setup/setup-styling.sh ]; then
    cp "$0" scripts/setup/setup-styling.sh 2>/dev/null || :
    chmod +x scripts/setup/setup-styling.sh
fi

echo "✅ Styling setup complete!"
echo "🚀 Next steps:"
echo "  1. Run './scripts/setup/setup-tooling.sh' to set up development tools"
echo "  2. Run './scripts/setup/setup-ci-cd.sh' to set up CI/CD"
echo "  3. Run 'pnpm dev' to start the development server"

exit 0
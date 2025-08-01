#!/bin/bash
# setup-public-site.sh
# Sets up the public site components for Coaching724
# This script is idempotent and can be run multiple times

set -e # Exit on error

echo "🌐 Setting up public site for Coaching724..."

# Create public directory structure
mkdir -p src/components/layout/navigation
mkdir -p src/components/layout/footer
mkdir -p src/components/marketing
mkdir -p src/components/marketing/hero
mkdir -p src/components/marketing/features
mkdir -p src/components/marketing/testimonials
mkdir -p src/components/marketing/pricing
mkdir -p src/components/marketing/cta
mkdir -p src/components/marketing/contact
mkdir -p src/components/marketing/faq
mkdir -p src/components/marketing/blog
mkdir -p src/pages/public
mkdir -p src/hooks/marketing
mkdir -p public/images/avatars
mkdir -p public/images/logos
mkdir -p public/images/illustrations

# Create Navigation component
if [ ! -f src/components/layout/navigation/MainNavigation.tsx ]; then
    echo "🧭 Creating MainNavigation component..."
    cat > src/components/layout/navigation/MainNavigation.tsx << 'EOF'
import React, { useState } from 'react'
import { Link, useLocation } from 'react-router-dom'
import { useTranslation } from 'react-i18next'
import ThemeSwitch from '../../common/ThemeSwitch'
import Button from '../../common/Button'

export interface MainNavigationProps {
  className?: string
}

export const MainNavigation: React.FC<MainNavigationProps> = ({
  className = '',
}) => {
  const { t } = useTranslation()
  const location = useLocation()
  const [isMenuOpen, setIsMenuOpen] = useState(false)

  const isActive = (path: string) => {
    return location.pathname === path
  }

  const navLinks = [
    { name: t('nav.home'), path: '/' },
    { name: t('nav.services'), path: '/services' },
    { name: t('nav.pricing'), path: '/pricing' },
    { name: t('nav.about'), path: '/about' },
    { name: t('nav.blog'), path: '/blog' },
    { name: t('nav.contact'), path: '/contact' },
  ]

  return (
    <nav className={`w-full ${className}`}>
      <div className="container mx-auto px-4 md:px-6 py-4">
        <div className="flex items-center justify-between">
          {/* Logo */}
          <Link to="/" className="flex items-center gap-2">
            <div className="text-primary">
              <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
                <path fillRule="evenodd" d="M12 2.25c-5.385 0-9.75 4.365-9.75 9.75s4.365 9.75 9.75 9.75 9.75-4.365 9.75-9.75S17.385 2.25 12 2.25zm-2.625 6c-.54 0-.828.419-.936.634a1.96 1.96 0 00-.189.866c0 .298.059.605.189.866.108.215.395.634.936.634.54 0 .828-.419.936-.634.13-.26.189-.568.189-.866 0-.298-.059-.605-.189-.866-.108-.215-.395-.634-.936-.634zm4.314.634c.108-.215.395-.634.936-.634.54 0 .828.419.936.634.13.26.189.568.189.866 0 .298-.059.605-.189.866-.108.215-.395.634-.936.634-.54 0-.828-.419-.936-.634a1.96 1.96 0 01-.189-.866c0-.298.059-.605.189-.866zm2.023 6.828a.75.75 0 10-1.06-1.06 3.75 3.75 0 01-5.304 0 .75.75 0 00-1.06 1.06 5.25 5.25 0 007.424 0z" clipRule="evenodd" />
              </svg>
            </div>
            <span className="text-foreground dark:text-foreground-dark font-display font-bold text-xl">Coaching724</span>
          </Link>

          {/* Desktop Menu */}
          <div className="hidden md:flex items-center space-x-1">
            {navLinks.map((link) => (
              <Link
                key={link.path}
                to={link.path}
                className={`px-3 py-2 rounded-md text-sm font-medium transition-colors ${
                  isActive(link.path)
                    ? 'text-primary'
                    : 'text-foreground dark:text-foreground-dark hover:text-primary dark:hover:text-primary'
                }`}
              >
                {link.name}
              </Link>
            ))}
          </div>

          {/* Right side actions */}
          <div className="hidden md:flex items-center space-x-4">
            <ThemeSwitch />
            <Link to="/login">
              <Button variant="outline" size="sm">{t('nav.login')}</Button>
            </Link>
            <Link to="/signup">
              <Button size="sm">{t('nav.signup')}</Button>
            </Link>
          </div>

          {/* Mobile menu button */}
          <div className="md:hidden flex items-center gap-2">
            <ThemeSwitch />
            <button
              onClick={() => setIsMenuOpen(!isMenuOpen)}
              className="text-foreground dark:text-foreground-dark p-2 rounded-md hover:bg-muted/10"
              aria-expanded={isMenuOpen}
            >
              {isMenuOpen ? (
                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={1.5} stroke="currentColor" className="w-6 h-6">
                  <path strokeLinecap="round" strokeLinejoin="round" d="M6 18L18 6M6 6l12 12" />
                </svg>
              ) : (
                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={1.5} stroke="currentColor" className="w-6 h-6">
                  <path strokeLinecap="round" strokeLinejoin="round" d="M3.75 6.75h16.5M3.75 12h16.5m-16.5 5.25h16.5" />
                </svg>
              )}
            </button>
          </div>
        </div>
      </div>

      {/* Mobile Menu */}
      {isMenuOpen && (
        <div className="md:hidden absolute left-0 right-0 bg-white dark:bg-background-dark shadow-lg z-50 animate-fade-in">
          <div className="container mx-auto px-4 py-4 space-y-1">
            {navLinks.map((link) => (
              <Link
                key={link.path}
                to={link.path}
                className={`block px-3 py-2 rounded-md text-base font-medium ${
                  isActive(link.path)
                    ? 'text-primary'
                    : 'text-foreground dark:text-foreground-dark'
                }`}
                onClick={() => setIsMenuOpen(false)}
              >
                {link.name}
              </Link>
            ))}
            <div className="pt-4 space-y-2">
              <Link to="/login" className="block w-full">
                <Button variant="outline" fullWidth>{t('nav.login')}</Button>
              </Link>
              <Link to="/signup" className="block w-full">
                <Button fullWidth>{t('nav.signup')}</Button>
              </Link>
            </div>
          </div>
        </div>
      )}
    </nav>
  )
}

export default MainNavigation
EOF

    cat > src/components/layout/navigation/index.ts << 'EOF'
export * from './MainNavigation'
export { default } from './MainNavigation'
EOF
else
    echo "✅ MainNavigation component already exists"
fi

# Create Footer component
if [ ! -f src/components/layout/footer/Footer.tsx ]; then
    echo "👣 Creating Footer component..."
    cat > src/components/layout/footer/Footer.tsx << 'EOF'
import React from 'react'
import { Link } from 'react-router-dom'
import { useTranslation } from 'react-i18next'

export interface FooterProps {
  className?: string
}

export const Footer: React.FC<FooterProps> = ({
  className = '',
}) => {
  const { t } = useTranslation()
  const currentYear = new Date().getFullYear()

  const footerLinks = {
    company: [
      { name: t('footer.about'), path: '/about' },
      { name: t('footer.careers'), path: '/careers' },
      { name: t('footer.press'), path: '/press' },
      { name: t('footer.contact'), path: '/contact' },
    ],
    product: [
      { name: t('footer.features'), path: '/features' },
      { name: t('footer.pricing'), path: '/pricing' },
      { name: t('footer.testimonials'), path: '/testimonials' },
      { name: t('footer.faq'), path: '/faq' },
    ],
    resources: [
      { name: t('footer.blog'), path: '/blog' },
      { name: t('footer.support'), path: '/support' },
      { name: t('footer.documentation'), path: '/docs' },
      { name: t('footer.terms'), path: '/terms' },
      { name: t('footer.privacy'), path: '/privacy' },
    ],
    socials: [
      { name: 'Twitter', path: 'https://twitter.com' },
      { name: 'LinkedIn', path: 'https://linkedin.com' },
      { name: 'Instagram', path: 'https://instagram.com' },
      { name: 'Facebook', path: 'https://facebook.com' },
    ],
  }

  return (
    <footer className={`bg-white dark:bg-background-dark border-t border-muted/10 py-12 ${className}`}>
      <div className="container mx-auto px-4 md:px-6">
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-5 gap-8">
          <div className="lg:col-span-2">
            <Link to="/" className="flex items-center gap-2 mb-4">
              <div className="text-primary">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
                  <path fillRule="evenodd" d="M12 2.25c-5.385 0-9.75 4.365-9.75 9.75s4.365 9.75 9.75 9.75 9.75-4.365 9.75-9.75S17.385 2.25 12 2.25zm-2.625 6c-.54 0-.828.419-.936.634a1.96 1.96 0 00-.189.866c0 .298.059.605.189.866.108.215.395.634.936.634.54 0 .828-.419.936-.634.13-.26.189-.568.189-.866 0-.298-.059-.605-.189-.866-.108-.215-.395-.634-.936-.634zm4.314.634c.108-.215.395-.634.936-.634.54 0 .828.419.936.634.13.26.189.568.189.866 0 .298-.059.605-.189.866-.108.215-.395.634-.936.634-.54 0-.828-.419-.936-.634a1.96 1.96 0 01-.189-.866c0-.298.059-.605.189-.866zm2.023 6.828a.75.75 0 10-1.06-1.06 3.75 3.75 0 01-5.304 0 .75.75 0 00-1.06 1.06 5.25 5.25 0 007.424 0z" clipRule="evenodd" />
                </svg>
              </div>
              <span className="text-foreground dark:text-foreground-dark font-display font-bold text-xl">Coaching724</span>
            </Link>
            <p className="text-muted max-w-md mb-4">
              {t('footer.description')}
            </p>
            <div className="flex space-x-4">
              {footerLinks.socials.map((social) => (
                
                  key={social.name}
                  href={social.path}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="text-muted hover:text-primary transition-colors"
                  aria-label={social.name}
                >
                  <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={1.5} stroke="currentColor" className="w-5 h-5">
                    <path strokeLinecap="round" strokeLinejoin="round" d="M13.19 8.688a4.5 4.5 0 011.242 7.244l-4.5 4.5a4.5 4.5 0 01-6.364-6.364l1.757-1.757m13.35-.622l1.757-1.757a4.5 4.5 0 00-6.364-6.364l-4.5 4.5a4.5 4.5 0 001.242 7.244" />
                  </svg>
                </a>
              ))}
            </div>
          </div>

          <div>
            <h3 className="font-semibold text-foreground dark:text-foreground-dark mb-4">{t('footer.company')}</h3>
            <ul className="space-y-2">
              {footerLinks.company.map((link) => (
                <li key={link.path}>
                  <Link to={link.path} className="text-muted hover:text-primary transition-colors">
                    {link.name}
                  </Link>
                </li>
              ))}
            </ul>
          </div>

          <div>
            <h3 className="font-semibold text-foreground dark:text-foreground-dark mb-4">{t('footer.product')}</h3>
            <ul className="space-y-2">
              {footerLinks.product.map((link) => (
                <li key={link.path}>
                  <Link to={link.path} className="text-muted hover:text-primary transition-colors">
                    {link.name}
                  </Link>
                </li>
              ))}
            </ul>
          </div>

          <div>
            <h3 className="font-semibold text-foreground dark:text-foreground-dark mb-4">{t('footer.resources')}</h3>
            <ul className="space-y-2">
              {footerLinks.resources.map((link) => (
                <li key={link.path}>
                  <Link to={link.path} className="text-muted hover:text-primary transition-colors">
                    {link.name}
                  </Link>
                </li>
              ))}
            </ul>
          </div>
        </div>

        <div className="mt-12 pt-8 border-t border-muted/10 flex flex-col md:flex-row justify-between items-center">
          <p className="text-muted text-sm mb-4 md:mb-0">
            &copy; {currentYear} Coaching724. {t('footer.rights')}
          </p>
          <div className="flex space-x-4 text-sm text-muted">
            <Link to="/terms" className="hover:text-primary transition-colors">
              {t('footer.terms')}
            </Link>
            <Link to="/privacy" className="hover:text-primary transition-colors">
              {t('footer.privacy')}
            </Link>
            <Link to="/cookies" className="hover:text-primary transition-colors">
              {t('footer.cookies')}
            </Link>
          </div>
        </div>
      </div>
    </footer>
  )
}

export default Footer
EOF

    cat > src/components/layout/footer/index.ts << 'EOF'
export * from './Footer'
export { default } from './Footer'
EOF
else
    echo "✅ Footer component already exists"
fi

# Create Hero component
if [ ! -f src/components/marketing/hero/Hero.tsx ]; then
    echo "🦸 Creating Hero component..."
    cat > src/components/marketing/hero/Hero.tsx << 'EOF'
import React from 'react'
import { Link } from 'react-router-dom'
import { useTranslation } from 'react-i18next'
import Button from '../../common/Button'

export interface HeroProps {
  className?: string
  title?: string
  subtitle?: string
  ctaText?: string
  ctaLink?: string
  secondaryCtaText?: string
  secondaryCtaLink?: string
  illustration?: React.ReactNode
}

export const Hero: React.FC<HeroProps> = ({
  className = '',
  title,
  subtitle,
  ctaText,
  ctaLink = '/signup',
  secondaryCtaText,
  secondaryCtaLink = '/services',
  illustration,
}) => {
  const { t } = useTranslation()

  const defaultTitle = t('hero.title', 'AI-Powered Coaching for Personal & Professional Growth')
  const defaultSubtitle = t('hero.subtitle', 'Unlock your potential with personalized coaching enhanced by artificial intelligence. Get insights, track progress, and achieve your goals faster than ever before.')
  const defaultCtaText = t('hero.cta', 'Get Started')
  const defaultSecondaryCtaText = t('hero.secondaryCta', 'Learn More')

  return (
    <section className={`py-16 md:py-24 overflow-hidden ${className}`}>
      <div className="container mx-auto px-4 md:px-6">
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-12 items-center">
          <div className="max-w-2xl">
            <h1 className="text-4xl md:text-5xl font-bold mb-6 font-display">
              {title || defaultTitle}
            </h1>
            <p className="text-xl text-muted mb-8">
              {subtitle || defaultSubtitle}
            </p>
            <div className="flex flex-col sm:flex-row gap-4">
              <Link to={ctaLink}>
                <Button size="lg" leftIcon={
                  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" className="w-5 h-5">
                    <path fillRule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.857-9.809a.75.75 0 00-1.214-.882l-3.483 4.79-1.88-1.88a.75.75 0 10-1.06 1.061l2.5 2.5a.75.75 0 001.137-.089l4-5.5z" clipRule="evenodd" />
                  </svg>
                }>
                  {ctaText || defaultCtaText}
                </Button>
              </Link>
              {(secondaryCtaText || defaultSecondaryCtaText) && (
                <Link to={secondaryCtaLink}>
                  <Button variant="outline" size="lg">
                    {secondaryCtaText || defaultSecondaryCtaText}
                  </Button>
                </Link>
              )}
            </div>
            <div className="mt-8 flex items-center text-sm text-muted">
              <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" className="w-5 h-5 mr-2 text-success">
                <path fillRule="evenodd" d="M16.704 4.153a.75.75 0 01.143 1.052l-8 10.5a.75.75 0 01-1.127.075l-4.5-4.5a.75.75 0 011.06-1.06l3.894 3.893 7.48-9.817a.75.75 0 011.05-.143z" clipRule="evenodd" />
              </svg>
              <span>{t('hero.feature1', 'No credit card required')}</span>
              <span className="mx-2">•</span>
              <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" className="w-5 h-5 mr-2 text-success">
                <path fillRule="evenodd" d="M16.704 4.153a.75.75 0 01.143 1.052l-8 10.5a.75.75 0 01-1.127.075l-4.5-4.5a.75.75 0 011.06-1.06l3.894 3.893 7.48-9.817a.75.75 0 011.05-.143z" clipRule="evenodd" />
              </svg>
              <span>{t('hero.feature2', 'Free 14-day trial')}</span>
            </div>
          </div>
          <div className="lg:flex justify-end">
            {illustration || (
              <div className="aspect-video w-full max-w-lg mx-auto lg:mx-0 bg-primary/10 rounded-xl flex items-center justify-center text-primary">
                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={1.5} stroke="currentColor" className="w-24 h-24">
                  <path strokeLinecap="round" strokeLinejoin="round" d="M9.813 15.904L9 18.75l-.813-2.846a4.5 4.5 0 00-3.09-3.09L2.25 12l2.846-.813a4.5 4.5 0 003.09-3.09L9 5.25l.813 2.846a4.5 4.5 0 003.09 3.09L15.75 12l-2.846.813a4.5 4.5 0 00-3.09 3.09zM18.259 8.715L18 9.75l-.259-1.035a3.375 3.375 0 00-2.455-2.456L14.25 6l1.036-.259a3.375 3.375 0 002.455-2.456L18 2.25l.259 1.035a3.375 3.375 0 002.456 2.456L21.75 6l-1.035.259a3.375 3.375 0 00-2.456 2.456zM16.894 20.567L16.5 21.75l-.394-1.183a2.25 2.25 0 00-1.423-1.423L13.5 18.75l1.183-.394a2.25 2.25 0 001.423-1.423l.394-1.183.394 1.183a2.25 2.25 0 001.423 1.423l1.183.394-1.183.394a2.25 2.25 0 00-1.423 1.423z" />
                </svg>
              </div>
            )}
          </div>
        </div>
      </div>
    </section>
  )
}

export default Hero
EOF

    cat > src/components/marketing/hero/index.ts << 'EOF'
export * from './Hero'
export { default } from './Hero'
EOF
else
    echo "✅ Hero component already exists"
fi

# Create FeatureSection component
if [ ! -f src/components/marketing/features/FeatureSection.tsx ]; then
    echo "🛠️ Creating FeatureSection component..."
    cat > src/components/marketing/features/FeatureSection.tsx << 'EOF'
import React from 'react'
import { useTranslation } from 'react-i18next'
import Card from '../../common/Card'

export interface Feature {
  id: string
  title: string
  description: string
  icon: React.ReactNode
}

export interface FeatureSectionProps {
  className?: string
  title?: string
  subtitle?: string
  features?: Feature[]
  columns?: 2 | 3 | 4
  withCards?: boolean
}

export const FeatureSection: React.FC<FeatureSectionProps> = ({
  className = '',
  title,
  subtitle,
  features,
  columns = 3,
  withCards = true,
}) => {
  const { t } = useTranslation()

  const defaultTitle = t('features.title', 'Features That Make Us Special')
  const defaultSubtitle = t('features.subtitle', 'Our platform offers a unique combination of human expertise and AI intelligence to provide you with the best coaching experience.')

  const defaultFeatures: Feature[] = [
    {
      id: 'ai-coaching',
      title: t('features.ai.title', 'AI-Powered Coaching'),
      description: t('features.ai.description', 'Get insights and recommendations from our advanced AI coaching system tailored to your specific needs and goals.'),
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
          <path d="M16.5 7.5h-9v9h9v-9z" />
          <path fillRule="evenodd" d="M8.25 2.25A.75.75 0 019 3v.75h2.25V3a.75.75 0 011.5 0v.75H15V3a.75.75 0 011.5 0v.75h.75a3 3 0 013 3v.75H21A.75.75 0 0121 9h-.75v2.25H21a.75.75 0 010 1.5h-.75V15H21a.75.75 0 010 1.5h-.75v.75a3 3 0 01-3 3h-.75V21a.75.75 0 01-1.5 0v-.75h-2.25V21a.75.75 0 01-1.5 0v-.75H9V21a.75.75 0 01-1.5 0v-.75h-.75a3 3 0 01-3-3v-.75H3A.75.75 0 013 15h.75v-2.25H3a.75.75 0 010-1.5h.75V9H3a.75.75 0 010-1.5h.75v-.75a3 3 0 013-3h.75V3a.75.75 0 01.75-.75zM6 6.75A.75.75 0 016.75 6h10.5a.75.75 0 01.75.75v10.5a.75.75 0 01-.75.75H6.75a.75.75 0 01-.75-.75V6.75z" clipRule="evenodd" />
        </svg>
      ),
    },
    {
      id: 'expert-coaches',
      title: t('features.coaches.title', 'Expert Coaches'),
      description: t('features.coaches.description', 'Connect with experienced coaches for personalized guidance and support on your journey.'),
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
          <path fillRule="evenodd" d="M7.5 6a4.5 4.5 0 119 0 4.5 4.5 0 01-9 0zM3.751 20.105a8.25 8.25 0 0116.498 0 .75.75 0 01-.437.695A18.683 18.683 0 0112 22.5c-2.786 0-5.433-.608-7.812-1.7a.75.75 0 01-.437-.695z" clipRule="evenodd" />
        </svg>
      ),
    },
    {
      id: 'analytics',
      title: t('features.analytics.title', 'Comprehensive Analytics'),
      description: t('features.analytics.description', 'Track your progress with detailed analytics and performance metrics to stay motivated.'),
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
          <path fillRule="evenodd" d="M2.25 13.5a8.25 8.25 0 018.25-8.25.75.75 0 01.75.75v6.75H18a.75.75 0 01.75.75 8.25 8.25 0 01-16.5 0z" clipRule="evenodd" />
          <path fillRule="evenodd" d="M12.75 3a.75.75 0 01.75-.75 8.25 8.25 0 018.25 8.25.75.75 0 01-.75.75h-7.5a.75.75 0 01-.75-.75V3z" clipRule="evenodd" />
        </svg>
      ),
    },
    {
      id: 'scheduling',
      title: t('features.scheduling.title', 'Smart Scheduling'),
      description: t('features.scheduling.description', 'Easily book and manage your coaching sessions with our intuitive scheduling system.'),
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
          <path fillRule="evenodd" d="M6.75 2.25A.75.75 0 017.5 3v1.5h9V3A.75.75 0 0118 3v1.5h.75a3 3 0 013 3v11.25a3 3 0 01-3 3H5.25a3 3 0 01-3-3V7.5a3 3 0 013-3H6V3a.75.75 0 01.75-.75zm13.5 9a1.5 1.5 0 00-1.5-1.5H5.25a1.5 1.5 0 00-1.5 1.5v7.5a1.5 1.5 0 001.5 1.5h13.5a1.5 1.5 0 001.5-1.5v-7.5z" clipRule="evenodd" />
        </svg>
      ),
    },
    {
      id: 'resources',
      title: t('features.resources.title', 'Resource Library'),
      description: t('features.resources.description', 'Access a vast library of resources, templates, and tools to support your growth.'),
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
          <path d="M11.25 4.533A9.707 9.707 0 006 3a9.735 9.735 0 00-3.25.555.75.75 0 00-.5.707v14.25a.75.75 0 001 .707A8.237 8.237 0 016 18.75c1.995 0 3.823.707 5.25 1.886V4.533zM12.75 20.636A8.214 8.214 0 0118 18.75c.966 0 1.89.166 2.75.47a.75.75 0 001-.708V4.262a.75.75 0 00-.5-.707A9.735 9.735 0 0018 3a9.707 9.707 0 00-5.25 1.533v16.103z" />
        </svg>
      ),
    },
    {
      id: 'communication',
      title: t('features.communication.title', 'Seamless Communication'),
      description: t('features.communication.description', 'Stay connected with your coach through chat, video calls, and email notifications.'),
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
          <path fillRule="evenodd" d="M4.848 2.771A49.144 49.144 0 0112 2.25c2.43 0 4.817.178 7.152.52 1.978.292 3.348 2.024 3.348 3.97v6.02c0 1.946-1.37 3.678-3.348 3.97a48.901 48.901 0 01-3.476.383.39.39 0 00-.297.17l-2.755 4.133a.75.75 0 01-1.248 0l-2.755-4.133a.39.39 0 00-.297-.17 48.9 48.9 0 01-3.476-.384c-1.978-.29-3.348-2.024-3.348-3.97V6.741c0-1.946 1.37-3.68 3.348-3.97zM6.75 8.25a.75.75 0 01.75-.75h9a.75.75 0 010 1.5h-9a.75.75 0 01-.75-.75zm.75 2.25a.75.75 0 000 1.5H12a.75.75 0 000-1.5H7.5z" clipRule="evenodd" />
        </svg>
      ),
    },
  ]

  const columnsConfig = {
    2: 'grid-cols-1 md:grid-cols-2',
    3: 'grid-cols-1 md:grid-cols-2 lg:grid-cols-3',
    4: 'grid-cols-1 md:grid-cols-2 lg:grid-cols-4',
  }

  const featuresToRender = features || defaultFeatures

  return (
    <section className={`py-16 ${className}`}>
      <div className="container mx-auto px-4 md:px-6">
        <div className="max-w-3xl mx-auto text-center mb-12">
          <h2 className="text-3xl md:text-4xl font-bold mb-4 font-display">
            {title || defaultTitle}
          </h2>
          <p className="text-xl text-muted">
            {subtitle || defaultSubtitle}
          </p>
        </div>

        <div className={`grid ${columnsConfig[columns]} gap-8`}>
          {featuresToRender.map((feature) => (
            <div key={feature.id}>
              {withCards ? (
                <Card className="h-full">
                  <div className="text-primary mb-4">
                    {feature.icon}
                  </div>
                  <h3 className="text-xl font-bold mb-2">{feature.title}</h3>
                  <p className="text-muted">{feature.description}</p>
                </Card>
              ) : (
                <div className="flex flex-col items-start">
                  <div className="text-primary bg-primary/5 p-3 rounded-lg mb-4">
                    {feature.icon}
                  </div>
                  <h3 className="text-xl font-bold mb-2">{feature.title}</h3>
                  <p className="text-muted">{feature.description}</p>
                </div>
              )}
            </div>
          ))}
        </div>
      </div>
    </section>
  )
}

export default FeatureSection
EOF

    cat > src/components/marketing/features/index.ts << 'EOF'
export * from './FeatureSection'
export { default } from './FeatureSection'
EOF
else
    echo "✅ FeatureSection component already exists"
fi

# Create TestimonialSection component
if [ ! -f src/components/marketing/testimonials/TestimonialSection.tsx ]; then
    echo "💬 Creating TestimonialSection component..."
    cat > src/components/marketing/testimonials/TestimonialSection.tsx << 'EOF'
import React from 'react'
import { useTranslation } from 'react-i18next'
import Card from '../../common/Card'

export interface Testimonial {
  id: string
  content: string
  author: {
    name: string
    title: string
    avatar?: string
  }
  rating?: number
}

export interface TestimonialSectionProps {
  className?: string
  title?: string
  subtitle?: string
  testimonials?: Testimonial[]
  variant?: 'grid' | 'carousel'
}

export const TestimonialSection: React.FC<TestimonialSectionProps> = ({
  className = '',
  title,
  subtitle,
  testimonials,
  variant = 'grid',
}) => {
  const { t } = useTranslation()

  const defaultTitle = t('testimonials.title', 'What Our Clients Say')
  const defaultSubtitle = t('testimonials.subtitle', 'Discover how Coaching724 has helped professionals and individuals achieve their goals and transform their lives.')

  const defaultTestimonials: Testimonial[] = [
    {
      id: '1',
      content: 'The AI-powered coaching has been a game-changer for my career development. The personalized insights and actionable feedback helped me improve my leadership skills significantly.',
      author: {
        name: 'Sarah Johnson',
        title: 'Marketing Director',
        avatar: '/images/avatars/avatar-1.jpg',
      },
      rating: 5,
    },
    {
      id: '2',
      content: 'I was skeptical about AI coaching at first, but the combination of human expertise and AI insights is truly powerful. My coach understood exactly what I needed and the AI recommendations were spot-on.',
      author: {
        name: 'Michael Chen',
        title: 'Software Engineer',
        avatar: '/images/avatars/avatar-2.jpg',
      },
      rating: 5,
    },
    {
      id: '3',
      content: 'The analytics dashboard has been incredibly motivating. Being able to see my progress visually and track improvements over time keeps me engaged and committed to my goals.',
      author: {
        name: 'Priya Patel',
        title: 'HR Specialist',
        avatar: '/images/avatars/avatar-3.jpg',
      },
      rating: 4,
    },
  ]

  const testimonialsToRender = testimonials || defaultTestimonials

  // Render stars based on rating
  const renderStars = (rating: number) => {
    return (
      <div className="flex items-center mb-2">
        {[...Array(5)].map((_, i) => (
          <svg
            key={i}
            xmlns="http://www.w3.org/2000/svg"
            viewBox="0 0 24 24"
            fill={i < rating ? 'currentColor' : 'none'}
            stroke={i < rating ? 'none' : 'currentColor'}
            className={`w-5 h-5 ${i < rating ? 'text-highlight' : 'text-muted/30'}`}
          >
            <path
              fillRule="evenodd"
              d="M10.788 3.21c.448-1.077 1.976-1.077 2.424 0l2.082 5.007 5.404.433c1.164.093 1.636 1.545.749 2.305l-4.117 3.527 1.257 5.273c.271 1.136-.964 2.033-1.96 1.425L12 18.354 7.373 21.18c-.996.608-2.231-.29-1.96-1.425l1.257-5.273-4.117-3.527c-.887-.76-.415-2.212.749-2.305l5.404-.433 2.082-5.006z"
              clipRule="evenodd"
            />
          </svg>
        ))}
      </div>
    )
  }

  // Render testimonial card
  const renderTestimonial = (testimonial: Testimonial) => (
    <Card key={testimonial.id} className="h-full flex flex-col">
      {testimonial.rating && renderStars(testimonial.rating)}
      <blockquote className="text-lg mb-6 flex-grow">
        "{testimonial.content}"
      </blockquote>
      <div className="flex items-center">
        <div className="mr-4">
          {testimonial.author.avatar ? (
            <img
              src={testimonial.author.avatar}
              alt={testimonial.author.name}
              className="w-12 h-12 rounded-full object-cover"
            />
          ) : (
            <div className="w-12 h-12 rounded-full bg-primary/10 flex items-center justify-center text-primary">
              {testimonial.author.name.charAt(0)}
            </div>
          )}
        </div>
        <div>
          <div className="font-semibold">{testimonial.author.name}</div>
          <div className="text-sm text-muted">{testimonial.author.title}</div>
        </div>
      </div>
    </Card>
  )

  return (
    <section className={`py-16 ${className}`}>
      <div className="container mx-auto px-4 md:px-6">
        <div className="max-w-3xl mx-auto text-center mb-12">
          <h2 className="text-3xl md:text-4xl font-bold mb-4 font-display">
            {title || defaultTitle}
          </h2>
          <p className="text-xl text-muted">
            {subtitle || defaultSubtitle}
          </p>
        </div>

        {variant === 'grid' ? (
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
            {testimonialsToRender.map(renderTestimonial)}
          </div>
        ) : (
          <div className="max-w-4xl mx-auto">
            {/* Simple carousel - in a real implementation, you would use a proper carousel component */}
            {renderTestimonial(testimonialsToRender[0])}
            <div className="flex justify-center mt-6 gap-2">
              {testimonialsToRender.map((_, i) => (
                <button
                  key={i}
                  className={`w-3 h-3 rounded-full ${i === 0 ? 'bg-primary' : 'bg-muted/20'}`}
                  aria-label={`Go to slide ${i + 1}`}
                />
              ))}
            </div>
          </div>
        )}
      </div>
    </section>
  )
}

export default TestimonialSection
EOF

    cat > src/components/marketing/testimonials/index.ts << 'EOF'
export * from './TestimonialSection'
export { default } from './TestimonialSection'
EOF
else
    echo "✅ TestimonialSection component already exists"
fi

# Create PricingSection component
if [ ! -f src/components/marketing/pricing/PricingSection.tsx ]; then
    echo "💰 Creating PricingSection component..."
    cat > src/components/marketing/pricing/PricingSection.tsx << 'EOF'
import React, { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { Link } from 'react-router-dom'
import Card from '../../common/Card'
import Button from '../../common/Button'

export interface PricingFeature {
  id: string
  name: string
  included: boolean
}

export interface PricingPlan {
  id: string
  name: string
  description: string
  price: {
    monthly: number
    annual: number
  }
  currency: string
  features: PricingFeature[]
  highlight?: boolean
  ctaText?: string
  ctaLink?: string
}

export interface PricingSectionProps {
  className?: string
  title?: string
  subtitle?: string
  plans?: PricingPlan[]
}

export const PricingSection: React.FC<PricingSectionProps> = ({
  className = '',
  title,
  subtitle,
  plans,
}) => {
  const { t } = useTranslation()
  const [billingCycle, setBillingCycle] = useState<'monthly' | 'annual'>('monthly')

  const defaultTitle = t('pricing.title', 'Simple, Transparent Pricing')
  const defaultSubtitle = t('pricing.subtitle', 'Choose the plan that fits your needs. All plans include a 14-day free trial.')

  const defaultPlans: PricingPlan[] = [
    {
      id: 'basic',
      name: t('pricing.basic.name', 'Basic'),
      description: t('pricing.basic.description', 'Perfect for individuals starting their personal growth journey.'),
      price: {
        monthly: 29,
        annual: 19,
      },
      currency: '$',
      features: [
        { id: 'sessions-basic', name: t('pricing.features.sessions', '2 coaching sessions/month'), included: true },
        { id: 'ai-basic', name: t('pricing.features.ai', 'AI-powered insights'), included: true },
        { id: 'resources-basic', name: t('pricing.features.resources', 'Basic resource library'), included: true },
        { id: 'chat-basic', name: t('pricing.features.chat', 'Email support'), included: true },
        { id: 'analytics-basic', name: t('pricing.features.analytics', 'Basic progress tracking'), included: true },
        { id: 'custom-basic', name: t('pricing.features.custom', 'Custom coaching plan'), included: false },
        { id: 'group-basic', name: t('pricing.features.group', 'Group coaching sessions'), included: false },
        { id: 'priority-basic', name: t('pricing.features.priority', 'Priority support'), included: false },
      ],
      ctaText: t('pricing.basic.cta', 'Get Started'),
      ctaLink: '/signup?plan=basic',
    },
    {
      id: 'professional',
      name: t('pricing.professional.name', 'Professional'),
      description: t('pricing.professional.description', 'Ideal for professionals looking to accelerate their career growth.'),
      price: {
        monthly: 79,
        annual: 59,
      },
      currency: '$',
      features: [
        { id: 'sessions-pro', name: t('pricing.features.sessions', '4 coaching sessions/month'), included: true },
        { id: 'ai-pro', name: t('pricing.features.ai', 'Advanced AI-powered insights'), included: true },
        { id: 'resources-pro', name: t('pricing.features.resources', 'Full resource library'), included: true },
        { id: 'chat-pro', name: t('pricing.features.chat', 'Priority email & chat support'), included: true },
        { id: 'analytics-pro', name: t('pricing.features.analytics', 'Detailed progress analytics'), included: true },
        { id: 'custom-pro', name: t('pricing.features.custom', 'Custom coaching plan'), included: true },
        { id: 'group-pro', name: t('pricing.features.group', 'Group coaching sessions'), included: true },
        { id: 'priority-pro', name: t('pricing.features.priority', 'Priority support'), included: false },
      ],
      highlight: true,
      ctaText: t('pricing.professional.cta', 'Get Started'),
      ctaLink: '/signup?plan=professional',
    },
    {
      id: 'enterprise',
      name: t('pricing.enterprise.name', 'Enterprise'),
      description: t('pricing.enterprise.description', 'For organizations looking to develop their leadership team.'),
      price: {
        monthly: 199,
        annual: 149,
      },
      currency: '$',
      features: [
        { id: 'sessions-enterprise', name: t('pricing.features.sessions', 'Unlimited coaching sessions'), included: true },
        { id: 'ai-enterprise', name: t('pricing.features.ai', 'Premium AI-powered insights'), included: true },
        { id: 'resources-enterprise', name: t('pricing.features.resources', 'Complete resource library + custom resources'), included: true },
        { id: 'chat-enterprise', name: t('pricing.features.chat', '24/7 priority support'), included: true },
        { id: 'analytics-enterprise', name: t('pricing.features.analytics', 'Advanced team analytics & reporting'), included: true },
        { id: 'custom-enterprise', name: t('pricing.features.custom', 'Custom coaching programs'), included: true },
        { id: 'group-enterprise', name: t('pricing.features.group', 'Unlimited group sessions'), included: true },
        { id: 'priority-enterprise', name: t('pricing.features.priority', 'Dedicated account manager'), included: true },
      ],
      ctaText: t('pricing.enterprise.cta', 'Contact Sales'),
      ctaLink: '/contact?inquiry=enterprise',
    },
  ]

  const plansToRender = plans || defaultPlans

  // Toggle between monthly and annual billing
  const toggleBillingCycle = () => {
    setBillingCycle(billingCycle === 'monthly' ? 'annual' : 'monthly')
  }

  return (
    <section className={`py-16 ${className}`}>
      <div className="container mx-auto px-4 md:px-6">
        <div className="max-w-3xl mx-auto text-center mb-8">
          <h2 className="text-3xl md:text-4xl font-bold mb-4 font-display">
            {title || defaultTitle}
          </h2>
          <p className="text-xl text-muted mb-8">
            {subtitle || defaultSubtitle}
          </p>

          {/* Billing toggle */}
          <div className="flex items-center justify-center mb-8">
            <span
              className={`mr-3 ${billingCycle === 'monthly' ? 'font-semibold text-foreground' : 'text-muted'}`}
            >
              {t('pricing.monthly', 'Monthly')}
            </span>
            <button
              onClick={toggleBillingCycle}
              className="relative inline-flex h-6 w-11 items-center rounded-full bg-muted/20"
              role="switch"
              aria-checked={billingCycle === 'annual'}
            >
              <span
                className={`inline-block h-4 w-4 transform rounded-full bg-white transition ${
                  billingCycle === 'annual' ? 'translate-x-6' : 'translate-x-1'
                }`}
              />
            </button>
            <span
              className={`ml-3 ${billingCycle === 'annual' ? 'font-semibold text-foreground' : 'text-muted'}`}
            >
              {t('pricing.annual', 'Annual')}
            </span>
            <span className="ml-2 inline-flex items-center rounded-full bg-success/10 px-2 py-1 text-xs font-medium text-success">
              {t('pricing.save', 'Save 25%')}
            </span>
          </div>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
          {plansToRender.map((plan) => (
            <Card
              key={plan.id}
              className={`flex flex-col ${plan.highlight ? 'border-primary/30 ring-1 ring-primary/30 shadow-lg' : ''}`}
              shadow={plan.highlight ? 'xl' : 'md'}
            >
              {plan.highlight && (
                <div className="absolute top-0 right-0 transform translate-x-2 -translate-y-2">
                  <span className="badge-highlight">
                    {t('pricing.popular', 'Popular')}
                  </span>
                </div>
              )}
              <div className="p-6 pb-0">
                <h3 className="text-2xl font-bold mb-2">{plan.name}</h3>
                <p className="text-muted mb-4">{plan.description}</p>
                <div className="mb-6">
                  <span className="text-3xl font-bold">{plan.currency}{plan.price[billingCycle]}</span>
                  <span className="text-muted">/{billingCycle === 'monthly' ? t('pricing.mo', 'mo') : t('pricing.yr', 'yr')}</span>
                </div>
              </div>

              <div className="p-6 pt-0 flex-grow">
                <ul className="space-y-3 mb-8">
                  {plan.features.map((feature) => (
                    <li key={feature.id} className="flex items-start">
                      <span className={`mr-2 mt-1 ${feature.included ? 'text-success' : 'text-muted/50'}`}>
                        {feature.included ? (
                          <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" className="w-5 h-5">
                            <path
                              fillRule="evenodd"
                              d="M16.704 4.153a.75.75 0 01.143 1.052l-8 10.5a.75.75 0 01-1.127.075l-4.5-4.5a.75.75 0 011.06-1.06l3.894 3.893 7.48-9.817a.75.75 0 011.05-.143z"
                              clipRule="evenodd"
                            />
                          </svg>
                        ) : (
                          <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" className="w-5 h-5">
                            <path d="M6.28 5.22a.75.75 0 00-1.06 1.06L8.94 10l-3.72 3.72a.75.75 0 101.06 1.06L10 11.06l3.72 3.72a.75.75 0 101.06-1.06L11.06 10l3.72-3.72a.75.75 0 00-1.06-1.06L10 8.94 6.28 5.22z" />
                          </svg>
                        )}
                      </span>
                      <span className={feature.included ? '' : 'text-muted/70'}>
                        {feature.name}
                      </span>
                    </li>
                  ))}
                </ul>
              </div>

              <div className="p-6 pt-0 mt-auto">
                <Link to={plan.ctaLink || '#'}>
                  <Button
                    variant={plan.highlight ? 'primary' : 'outline'}
                    fullWidth
                  >
                    {plan.ctaText || t('pricing.getStarted', 'Get Started')}
                  </Button>
                </Link>
              </div>
            </Card>
          ))}
        </div>

        <div className="mt-12 text-center">
          <p className="text-muted mb-4">
            {t('pricing.enterprise.question', 'Need a custom solution for your organization?')}
          </p>
          <Link to="/contact?inquiry=custom">
            <Button variant="outline">
              {t('pricing.enterprise.contact', 'Contact Our Sales Team')}
            </Button>
          </Link>
        </div>
      </div>
    </section>
  )
}

export default PricingSection
EOF

    cat > src/components/marketing/pricing/index.ts << 'EOF'
export * from './PricingSection'
export { default } from './PricingSection'
EOF
else
    echo "✅ PricingSection component already exists"
fi

# Create CTA component
if [ ! -f src/components/marketing/cta/CTASection.tsx ]; then
    echo "📣 Creating CTASection component..."
    cat > src/components/marketing/cta/CTASection.tsx << 'EOF'
import React from 'react'
import { Link } from 'react-router-dom'
import { useTranslation } from 'react-i18next'
import Button from '../../common/Button'

export interface CTASectionProps {
  className?: string
  title?: string
  subtitle?: string
  ctaText?: string
  ctaLink?: string
  variant?: 'default' | 'gradient' | 'highlight' | 'subtle'
}

export const CTASection: React.FC<CTASectionProps> = ({
  className = '',
  title,
  subtitle,
  ctaText,
  ctaLink = '/signup',
  variant = 'default',
}) => {
  const { t } = useTranslation()

  const defaultTitle = t('cta.title', 'Ready to Transform Your Coaching Experience?')
  const defaultSubtitle = t('cta.subtitle', 'Start your 14-day free trial today. No credit card required.')
  const defaultCtaText = t('cta.button', 'Get Started Now')

  const variantClasses = {
    default: 'bg-white dark:bg-background-dark',
    gradient: 'bg-gradient-primary text-white',
    highlight: 'bg-primary text-white',
    subtle: 'bg-muted/5 dark:bg-muted/10',
  }

  const titleClasses = variant === 'default' || variant === 'subtle' 
    ? 'text-foreground dark:text-foreground-dark' 
    : 'text-white'

  const subtitleClasses = variant === 'default' || variant === 'subtle'
    ? 'text-muted'
    : 'text-white/80'

  const buttonVariant = variant === 'default' || variant === 'subtle' ? 'primary' : 'outline'

  return (
    <section className={`py-16 ${variantClasses[variant]} ${className}`}>
      <div className="container mx-auto px-4 md:px-6">
        <div className="max-w-4xl mx-auto text-center">
          <h2 className={`text-3xl md:text-4xl font-bold mb-4 font-display ${titleClasses}`}>
            {title || defaultTitle}
          </h2>
          <p className={`text-xl mb-8 max-w-2xl mx-auto ${subtitleClasses}`}>
            {subtitle || defaultSubtitle}
          </p>
          <Link to={ctaLink}>
            <Button 
              variant={buttonVariant} 
              size="lg"
              className={variant !== 'default' && variant !== 'subtle' ? 'border-white text-white hover:bg-white/20 active:bg-white/30' : ''}
            >
              {ctaText || defaultCtaText}
            </Button>
          </Link>
        </div>
      </div>
    </section>
  )
}

export default CTASection
EOF

    cat > src/components/marketing/cta/index.ts << 'EOF'
export * from './CTASection'
export { default } from './CTASection'
EOF
else
    echo "✅ CTASection component already exists"
fi

# Create ContactSection component
if [ ! -f src/components/marketing/contact/ContactSection.tsx ]; then
    echo "📞 Creating ContactSection component..."
    cat > src/components/marketing/contact/ContactSection.tsx << 'EOF'
import React, { useState } from 'react'
import { useTranslation } from 'react-i18next'
import Button from '../../common/Button'
import Card from '../../common/Card'

export interface ContactSectionProps {
  className?: string
  title?: string
  subtitle?: string
}

export const ContactSection: React.FC<ContactSectionProps> = ({
  className = '',
  title,
  subtitle,
}) => {
  const { t } = useTranslation()
  const [formState, setFormState] = useState({
    name: '',
    email: '',
    subject: '',
    message: '',
  })
  const [formStatus, setFormStatus] = useState<'idle' | 'submitting' | 'success' | 'error'>('idle')

  const defaultTitle = t('contact.title', 'Get in Touch')
  const defaultSubtitle = t('contact.subtitle', 'Have questions or need more information? Our team is here to help.')

  const handleChange = (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement | HTMLSelectElement>) => {
    const { name, value } = e.target
    setFormState((prev) => ({ ...prev, [name]: value }))
  }

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setFormStatus('submitting')

    // Mock form submission - replace with actual API call in production
    try {
      // Simulate API call
      await new Promise((resolve) => setTimeout(resolve, 1500))
      
      // Mock success
      setFormStatus('success')
      setFormState({
        name: '',
        email: '',
        subject: '',
        message: '',
      })
    } catch (error) {
      console.error('Error submitting form:', error)
      setFormStatus('error')
    }
  }

  return (
    <section className={`py-16 ${className}`}>
      <div className="container mx-auto px-4 md:px-6">
        <div className="max-w-3xl mx-auto text-center mb-12">
          <h2 className="text-3xl md:text-4xl font-bold mb-4 font-display">
            {title || defaultTitle}
          </h2>
          <p className="text-xl text-muted">
            {subtitle || defaultSubtitle}
          </p>
        </div>

        <div className="grid grid-cols-1 lg:grid-cols-2 gap-12">
          <div>
            <h3 className="text-2xl font-bold mb-6">{t('contact.formTitle', 'Send Us a Message')}</h3>
            <Card>
              {formStatus === 'success' ? (
                <div className="text-center py-8">
                  <div className="text-success mb-4">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-16 h-16 mx-auto">
                      <path fillRule="evenodd" d="M2.25 12c0-5.385 4.365-9.75 9.75-9.75s9.75 4.365 9.75 9.75-4.365 9.75-9.75 9.75S2.25 17.385 2.25 12zm13.36-1.814a.75.75 0 10-1.22-.872l-3.236 4.53L9.53 12.22a.75.75 0 00-1.06 1.06l2.25 2.25a.75.75 0 001.14-.094l3.75-5.25z" clipRule="evenodd" />
                    </svg>
                  </div>
                  <h4 className="text-xl font-bold mb-2">{t('contact.successTitle', 'Message Sent!')}</h4>
                  <p className="text-muted mb-6">{t('contact.successMessage', 'Thank you for reaching out. We\'ll get back to you as soon as possible.')}</p>
                  <Button 
                    onClick={() => setFormStatus('idle')}
                    variant="outline"
                  >
                    {t('contact.sendAnother', 'Send Another Message')}
                  </Button>
                </div>
              ) : (
                <form onSubmit={handleSubmit}>
                  <div className="form-control">
                    <label htmlFor="name" className="label">{t('contact.form.name', 'Name')}</label>
                    <input
                      type="text"
                      id="name"
                      name="name"
                      value={formState.name}
                      onChange={handleChange}
                      className="input"
                      required
                    />
                  </div>

                  <div className="form-control">
                    <label htmlFor="email" className="label">{t('contact.form.email', 'Email')}</label>
                    <input
                      type="email"
                      id="email"
                      name="email"
                      value={formState.email}
                      onChange={handleChange}
                      className="input"
                      required
                    />
                  </div>

                  <div className="form-control">
                    <label htmlFor="subject" className="label">{t('contact.form.subject', 'Subject')}</label>
                    <select
                      id="subject"
                      name="subject"
                      value={formState.subject}
                      onChange={handleChange}
                      className="select"
                      required
                    >
                      <option value="">{t('contact.form.selectSubject', 'Select a subject')}</option>
                      <option value="general">{t('contact.form.subjects.general', 'General Inquiry')}</option>
                      <option value="pricing">{t('contact.form.subjects.pricing', 'Pricing Question')}</option>
                      <option value="support">{t('contact.form.subjects.support', 'Technical Support')}</option>
                      <option value="demo">{t('contact.form.subjects.demo', 'Request a Demo')}</option>
                      <option value="feedback">{t('contact.form.subjects.feedback', 'Feedback')}</option>
                    </select>
                  </div>

                  <div className="form-control">
                    <label htmlFor="message" className="label">{t('contact.form.message', 'Message')}</label>
                    <textarea
                      id="message"
                      name="message"
                      rows={5}
                      value={formState.message}
                      onChange={handleChange}
                      className="textarea"
                      required
                    ></textarea>
                  </div>

                  <Button
                    type="submit"
                    fullWidth
                    isLoading={formStatus === 'submitting'}
                    className="mt-4"
                  >
                    {t('contact.form.submit', 'Send Message')}
                  </Button>

                  {formStatus === 'error' && (
                    <div className="mt-4 p-3 bg-error/10 text-error rounded">
                      {t('contact.form.error', 'There was an error submitting your message. Please try again.')}
                    </div>
                  )}
                </form>
              )}
            </Card>
          </div>

          <div>
            <h3 className="text-2xl font-bold mb-6">{t('contact.infoTitle', 'Contact Information')}</h3>
            <Card className="mb-6">
              <div className="flex items-start mb-6">
                <div className="text-primary mr-4">
                  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-6 h-6">
                    <path fillRule="evenodd" d="M11.54 22.351l.07.04.028.016a.76.76 0 00.723 0l.028-.015.071-.041a16.975 16.975 0 001.144-.742 19.58 19.58 0 002.683-2.282c1.944-1.99 3.963-4.98 3.963-8.827a8.25 8.25 0 00-16.5 0c0 3.846 2.02 6.837 3.963 8.827a19.58 19.58 0 002.682 2.282 16.975 16.975 0 001.145.742zM12 13.5a3 3 0 100-6 3 3 0 000 6z" clipRule="evenodd" />
                  </svg>
                </div>
                <div>
                  <h4 className="font-semibold mb-1">{t('contact.address.title', 'Address')}</h4>
                  <p className="text-muted">
                    123 Coaching Street<br />
                    San Francisco, CA 94107<br />
                    United States
                  </p>
                </div>
              </div>

              <div className="flex items-start mb-6">
                <div className="text-primary mr-4">
                  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-6 h-6">
                    <path fillRule="evenodd" d="M1.5 4.5a3 3 0 013-3h1.372c.86 0 1.61.586 1.819 1.42l1.105 4.423a1.875 1.875 0 01-.694 1.955l-1.293.97c-.135.101-.164.249-.126.352a11.285 11.285 0 006.697 6.697c.103.038.25.009.352-.126l.97-1.293a1.875 1.875 0 011.955-.694l4.423 1.105c.834.209 1.42.959 1.42 1.82V19.5a3 3 0 01-3 3h-2.25C8.552 22.5 1.5 15.448 1.5 6.75V4.5z" clipRule="evenodd" />
                  </svg>
                </div>
                <div>
                  <h4 className="font-semibold mb-1">{t('contact.phone.title', 'Phone')}</h4>
                  <p className="text-muted">
                    +1 (555) 123-4567
                  </p>
                </div>
              </div>

              <div className="flex items-start">
                <div className="text-primary mr-4">
                  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-6 h-6">
                    <path d="M1.5 8.67v8.58a3 3 0 003 3h15a3 3 0 003-3V8.67l-8.928 5.493a3 3 0 01-3.144 0L1.5 8.67z" />
                    <path d="M22.5 6.908V6.75a3 3 0 00-3-3h-15a3 3 0 00-3 3v.158l9.714 5.978a1.5 1.5 0 001.572 0L22.5 6.908z" />
                  </svg>
                </div>
                <div>
                  <h4 className="font-semibold mb-1">{t('contact.email.title', 'Email')}</h4>
                  <p className="text-muted">
                    info@coaching724.com
                  </p>
                </div>
              </div>
            </Card>

            <h3 className="text-2xl font-bold mb-6">{t('contact.hours.title', 'Business Hours')}</h3>
            <Card>
              <div className="space-y-3">
                <div className="flex justify-between">
                  <span>{t('contact.hours.monday', 'Monday - Friday')}</span>
                  <span className="font-medium">9:00 AM - 6:00 PM</span>
                </div>
                <div className="flex justify-between">
                  <span>{t('contact.hours.saturday', 'Saturday')}</span>
                  <span className="font-medium">10:00 AM - 4:00 PM</span>
                </div>
                <div className="flex justify-between">
                  <span>{t('contact.hours.sunday', 'Sunday')}</span>
                  <span className="font-medium">{t('contact.hours.closed', 'Closed')}</span>
                </div>
              </div>
            </Card>
          </div>
        </div>
      </div>
    </section>
  )
}

export default ContactSection
EOF

    cat > src/components/marketing/contact/index.ts << 'EOF'
export * from './ContactSection'
export { default } from './ContactSection'
EOF
else
    echo "✅ ContactSection component already exists"
fi

# Create FAQSection component
if [ ! -f src/components/marketing/faq/FAQSection.tsx ]; then
    echo "❓ Creating FAQSection component..."
    cat > src/components/marketing/faq/FAQSection.tsx << 'EOF'
import React, { useState } from 'react'
import { useTranslation } from 'react-i18next'
import Card from '../../common/Card'

export interface FAQ {
  question: string
  answer: string
}

export interface FAQSectionProps {
  className?: string
  title?: string
  subtitle?: string
  faqs?: FAQ[]
  columns?: 1 | 2
}

export const FAQSection: React.FC<FAQSectionProps> = ({
  className = '',
  title,
  subtitle,
  faqs,
  columns = 1,
}) => {
  const { t } = useTranslation()
  const [openItems, setOpenItems] = useState<Record<number, boolean>>({})

  const defaultTitle = t('faq.title', 'Frequently Asked Questions')
  const defaultSubtitle = t('faq.subtitle', 'Find answers to common questions about our coaching platform.')

  const defaultFAQs: FAQ[] = [
    {
      question: t('faq.questions.q1', 'What is AI-powered coaching?'),
      answer: t('faq.questions.a1', 'AI-powered coaching combines human expertise with artificial intelligence to provide personalized guidance, insights, and recommendations. Our AI analyzes your data to identify patterns and opportunities for improvement, while human coaches provide the emotional support and contextual understanding that only humans can offer.'),
    },
    {
      question: t('faq.questions.q2', 'How do I get started?'),
      answer: t('faq.questions.a2', 'Getting started is easy! Simply sign up for a free 14-day trial, complete a brief assessment to help us understand your goals, and you\'ll be matched with an appropriate coach. You can then schedule your first session and begin your coaching journey.'),
    },
    {
      question: t('faq.questions.q3', 'Can I change my coach?'),
      answer: t('faq.questions.a3', 'Yes, absolutely. We want to ensure you have the best possible coaching experience. If you feel your current coach isn\'t the right fit, you can request a change through your dashboard at any time.'),
    },
    {
      question: t('faq.questions.q4', 'What happens after my free trial ends?'),
      answer: t('faq.questions.a4', 'After your 14-day trial, you\'ll be prompted to select a subscription plan to continue. We\'ll send you reminders before your trial ends, and if you choose not to subscribe, your account will be downgraded to our free tier with limited features.'),
    },
    {
      question: t('faq.questions.q5', 'How secure is my data?'),
      answer: t('faq.questions.a5', 'Your data security is our top priority. We use industry-standard encryption, secure data centers, and strict access controls. We are GDPR compliant and never share your personal information with third parties without your explicit consent.'),
    },
    {
      question: t('faq.questions.q6', 'Can I cancel my subscription?'),
      answer: t('faq.questions.a6', 'Yes, you can cancel your subscription at any time through your account settings. If you cancel, you\'ll continue to have access to your subscription benefits until the end of your current billing period.'),
    },
  ]

  const faqsToRender = faqs || defaultFAQs

  const toggleItem = (index: number) => {
    setOpenItems((prev) => ({
      ...prev,
      [index]: !prev[index],
    }))
  }

  return (
    <section className={`py-16 ${className}`}>
      <div className="container mx-auto px-4 md:px-6">
        <div className="max-w-3xl mx-auto text-center mb-12">
          <h2 className="text-3xl md:text-4xl font-bold mb-4 font-display">
            {title || defaultTitle}
          </h2>
          <p className="text-xl text-muted">
            {subtitle || defaultSubtitle}
          </p>
        </div>

        <div className={`${columns === 2 ? 'lg:grid lg:grid-cols-2 lg:gap-8' : 'max-w-3xl mx-auto'}`}>
          {faqsToRender.map((faq, index) => (
            <Card
              key={index}
              className={`mb-4 cursor-pointer transition-all duration-200 ${openItems[index] ? 'shadow-md' : ''}`}
              padding="none"
              onClick={() => toggleItem(index)}
            >
              <div className="p-6">
                <div className="flex justify-between items-center">
                  <h3 className="text-lg font-semibold">{faq.question}</h3>
                  <button
                    aria-label={openItems[index] ? 'Collapse' : 'Expand'}
                    className="text-muted ml-4 flex-shrink-0"
                  >
                    {openItems[index] ? (
                      <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={1.5} stroke="currentColor" className="w-5 h-5">
                        <path strokeLinecap="round" strokeLinejoin="round" d="M19.5 12h-15" />
                      </svg>
                    ) : (
                      <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={1.5} stroke="currentColor" className="w-5 h-5">
                        <path strokeLinecap="round" strokeLinejoin="round" d="M12 4.5v15m7.5-7.5h-15" />
                      </svg>
                    )}
                  </button>
                </div>
                
                {openItems[index] && (
                  <div className="mt-4 pt-4 border-t border-muted/10 text-muted">
                    {faq.answer}
                  </div>
                )}
              </div>
            </Card>
          ))}
        </div>

        <div className="text-center mt-12">
          <p className="text-muted">
            {t('faq.moreQuestions', 'Have more questions?')} {' '}
            <a href="/contact" className="text-primary hover:underline">
              {t('faq.contactUs', 'Contact our support team')}
            </a>
          </p>
        </div>
      </div>
    </section>
  )
}

export default FAQSection
EOF

    cat > src/components/marketing/faq/index.ts << 'EOF'
export * from './FAQSection'
export { default } from './FAQSection'
EOF
else
    echo "✅ FAQSection component already exists"
fi

mkdir -p src/components/marketing/blog
mkdir -p src/components/marketing/seo

# Create SEO component
if [ ! -f src/components/marketing/seo/SEO.tsx ]; then
    echo "🔍 Creating SEO component..."
    cat > src/components/marketing/seo/SEO.tsx << 'EOF'
import React from 'react'
import { Helmet } from 'react-helmet-async'
import { useTranslation } from 'react-i18next'

export interface SEOProps {
  title?: string
  description?: string
  keywords?: string
  image?: string
  url?: string
  type?: 'website' | 'article'
  publishedTime?: string
  modifiedTime?: string
  author?: string
  twitterHandle?: string
  schemaType?: 'Organization' | 'LocalBusiness' | 'Person' | 'Product' | 'Service' | 'WebPage'
  noIndex?: boolean
}

export const SEO: React.FC<SEOProps> = ({
  title,
  description,
  keywords,
  image,
  url,
  type = 'website',
  publishedTime,
  modifiedTime,
  author,
  twitterHandle = '@coaching724',
  schemaType = 'WebPage',
  noIndex = false,
}) => {
  const { t } = useTranslation()
  
  const defaultTitle = t('seo.defaultTitle', 'Coaching724 - AI-Powered Coaching Platform')
  const defaultDescription = t('seo.defaultDescription', 'Transform your personal and professional growth with our AI-enhanced coaching platform. Get personalized guidance, insights, and support.')
  const defaultKeywords = t('seo.defaultKeywords', 'coaching, AI coaching, professional development, personal growth, career coaching, leadership coaching')
  const defaultImage = '/images/coaching724-social.jpg'
  const defaultUrl = 'https://coaching724.com'

  const siteTitle = title ? `${title} | Coaching724` : defaultTitle
  const metaDescription = description || defaultDescription
  const metaKeywords = keywords || defaultKeywords
  const metaImage = image || defaultImage
  const metaUrl = url || defaultUrl

  // Prepare schema data
  const schemaData = {
    '@context': 'https://schema.org',
    '@type': schemaType,
  }

  if (schemaType === 'Organization') {
    Object.assign(schemaData, {
      name: 'Coaching724',
      url: 'https://coaching724.com',
      logo: 'https://coaching724.com/images/logo.png',
      sameAs: [
        'https://twitter.com/coaching724',
        'https://facebook.com/coaching724',
        'https://linkedin.com/company/coaching724',
      ],
      contactPoint: {
        '@type': 'ContactPoint',
        telephone: '+1-555-123-4567',
        contactType: 'customer service',
        email: 'info@coaching724.com',
      },
    })
  } else if (schemaType === 'WebPage') {
    Object.assign(schemaData, {
      name: siteTitle,
      description: metaDescription,
      url: metaUrl,
    })
  }

  return (
    <Helmet>
      {/* Basic Meta Tags */}
      <title>{siteTitle}</title>
      <meta name="description" content={metaDescription} />
      {keywords && <meta name="keywords" content={metaKeywords} />}

      {/* Canonical URL */}
      <link rel="canonical" href={metaUrl} />

      {/* Open Graph Meta Tags */}
      <meta property="og:title" content={siteTitle} />
      <meta property="og:description" content={metaDescription} />
      <meta property="og:image" content={metaImage} />
      <meta property="og:url" content={metaUrl} />
      <meta property="og:type" content={type} />
      <meta property="og:site_name" content="Coaching724" />

      {/* Twitter Meta Tags */}
      <meta name="twitter:card" content="summary_large_image" />
      <meta name="twitter:site" content={twitterHandle} />
      <meta name="twitter:title" content={siteTitle} />
      <meta name="twitter:description" content={metaDescription} />
      <meta name="twitter:image" content={metaImage} />

      {/* Article Specific Meta Tags */}
      {type === 'article' && publishedTime && <meta property="article:published_time" content={publishedTime} />}
      {type === 'article' && modifiedTime && <meta property="article:modified_time" content={modifiedTime} />}
      {type === 'article' && author && <meta property="article:author" content={author} />}

      {/* Robots */}
      {noIndex ? (
        <meta name="robots" content="noindex, nofollow" />
      ) : (
        <meta name="robots" content="index, follow" />
      )}

      {/* Schema.org JSON-LD */}
      <script type="application/ld+json">{JSON.stringify(schemaData)}</script>
    </Helmet>
  )
}

export default SEO
EOF

    cat > src/components/marketing/seo/index.ts << 'EOF'
export * from './SEO'
export { default } from './SEO'
EOF
else
    echo "✅ SEO component already exists"
fi

# Update MainLayout to use the Navigation and Footer components
if [ -f src/components/layout/MainLayout/MainLayout.tsx ]; then
    echo "🔄 Updating MainLayout to use new components..."
    cat > src/components/layout/MainLayout/MainLayout.tsx << 'EOF'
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
EOF
else
    echo "❌ MainLayout component not found, skipping update"
fi

# Create HomePage component
if [ ! -f src/pages/public/HomePage.tsx ]; then
    echo "🏠 Creating HomePage component..."
    cat > src/pages/public/HomePage.tsx << 'EOF'
import React from 'react'
import MainLayout from '../../components/layout/MainLayout'
import Hero from '../../components/marketing/hero/Hero'
import FeatureSection from '../../components/marketing/features/FeatureSection'
import TestimonialSection from '../../components/marketing/testimonials/TestimonialSection'
import CTASection from '../../components/marketing/cta/CTASection'
import SEO from '../../components/marketing/seo/SEO'

const HomePage: React.FC = () => {
  return (
    <MainLayout>
      <SEO />
      <Hero />
      <FeatureSection className="bg-muted/5 dark:bg-muted/10" />
      <TestimonialSection />
      <CTASection variant="gradient" />
    </MainLayout>
  )
}

export default HomePage
EOF
else
    echo "✅ HomePage component already exists"
fi

# Create ServicesPage component
if [ ! -f src/pages/public/ServicesPage.tsx ]; then
    echo "🛎️ Creating ServicesPage component..."
    cat > src/pages/public/ServicesPage.tsx << 'EOF'
import React from 'react'
import MainLayout from '../../components/layout/MainLayout'
import SEO from '../../components/marketing/seo/SEO'
import FeatureSection from '../../components/marketing/features/FeatureSection'
import CTASection from '../../components/marketing/cta/CTASection'
import Card from '../../components/common/Card'
import { useTranslation } from 'react-i18next'

const ServicesPage: React.FC = () => {
  const { t } = useTranslation()

  const services = [
    {
      id: 'career-coaching',
      title: 'Career Coaching',
      description: 'Navigate career transitions, develop leadership skills, and achieve your professional goals with our expert career coaches.',
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-12 h-12">
          <path fillRule="evenodd" d="M7.5 5.25a3 3 0 013-3h3a3 3 0 013 3v.205c.933.085 1.857.197 2.774.334 1.454.218 2.476 1.483 2.476 2.917v3.033c0 1.211-.734 2.352-1.936 2.752A24.726 24.726 0 0112 15.75c-2.73 0-5.357-.442-7.814-1.259-1.202-.4-1.936-1.541-1.936-2.752V8.706c0-1.434 1.022-2.7 2.476-2.917A48.814 48.814 0 017.5 5.455V5.25zm7.5 0v.09a49.488 49.488 0 00-6 0v-.09a1.5 1.5 0 011.5-1.5h3a1.5 1.5 0 011.5 1.5zm-3 8.25a.75.75 0 100-1.5.75.75 0 000 1.5z" clipRule="evenodd" />
          <path d="M3 18.4v-2.796a4.3 4.3 0 00.713.31A26.226 26.226 0 0012 17.25c2.892 0 5.68-.468 8.287-1.335.252-.084.49-.189.713-.311V18.4c0 1.452-1.047 2.728-2.523 2.923-2.12.282-4.282.427-6.477.427a49.19 49.19 0 01-6.477-.427C4.047 21.128 3 19.852 3 18.4z" />
        </svg>
      ),
      features: [
        'Personalized career planning',
        'Resume and interview preparation',
        'Leadership development',
        'Work-life balance coaching',
        'Salary negotiation strategies',
      ]
    },
    {
      id: 'business-coaching',
      title: 'Business Coaching',
      description: 'Scale your business, improve team performance, and implement effective strategies with our business coaching programs.',
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-12 h-12">
          <path fillRule="evenodd" d="M3 6a3 3 0 013-3h12a3 3 0 013 3v12a3 3 0 01-3 3H6a3 3 0 01-3-3V6zm4.5 7.5a.75.75 0 01.75.75v2.25a.75.75 0 01-1.5 0v-2.25a.75.75 0 01.75-.75zm3.75-1.5a.75.75 0 00-1.5 0v4.5a.75.75 0 001.5 0V12zm2.25-3a.75.75 0 01.75.75v6.75a.75.75 0 01-1.5 0V9.75A.75.75 0 0113.5 9zm3.75-1.5a.75.75 0 00-1.5 0v9a.75.75 0 001.5 0v-9z" clipRule="evenodd" />
        </svg>
      ),
      features: [
        'Strategic business planning',
        'Team performance optimization',
        'Revenue growth strategies',
        'Operational efficiency',
        'Executive leadership coaching',
      ]
    },
    {
      id: 'life-coaching',
      title: 'Life Coaching',
      description: 'Find purpose, improve relationships, and create balance in your life with our holistic life coaching approach.',
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-12 h-12">
          <path d="M11.645 20.91l-.007-.003-.022-.012a15.247 15.247 0 01-.383-.218 25.18 25.18 0 01-4.244-3.17C4.688 15.36 2.25 12.174 2.25 8.25 2.25 5.322 4.714 3 7.688 3A5.5 5.5 0 0112 5.052 5.5 5.5 0 0116.313 3c2.973 0 5.437 2.322 5.437 5.25 0 3.925-2.438 7.111-4.739 9.256a25.175 25.175 0 01-4.244 3.17 15.247 15.247 0 01-.383.219l-.022.012-.007.004-.003.001a.752.752 0 01-.704 0l-.003-.001z" />
        </svg>
      ),
      features: [
        'Goal setting and achievement',
        'Work-life balance',
        'Stress management',
        'Relationship coaching',
        'Personal fulfillment strategies',
      ]
    },
    {
      id: 'health-coaching',
      title: 'Health & Wellness Coaching',
      description: 'Improve your physical and mental wellbeing through our integrated health and wellness coaching programs.',
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-12 h-12">
          <path fillRule="evenodd" d="M12.963 2.286a.75.75 0 00-1.071-.136 9.742 9.742 0 00-3.539 6.177A7.547 7.547 0 016.648 6.61a.75.75 0 00-1.152.082A9 9 0 1015.68 4.534a7.46 7.46 0 01-2.717-2.248zM15.75 14.25a3.75 3.75 0 11-7.313-1.172c.628.465 1.35.81 2.133 1a5.99 5.99 0 011.925-3.545 3.75 3.75 0 013.255 3.717z" clipRule="evenodd" />
        </svg>
      ),
      features: [
        'Nutrition planning',
        'Fitness goal setting',
        'Mental health support',
        'Sleep optimization',
        'Habit formation and tracking',
      ]
    },
  ]

  return (
    <MainLayout>
      <SEO 
        title={t('services.pageTitle', 'Our Coaching Services')}
        description={t('services.pageDescription', 'Discover our comprehensive range of coaching services designed to help you achieve your personal and professional goals.')}
      />
      
      {/* Header */}
      <section className="py-16 bg-gradient-primary text-white">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto text-center">
            <h1 className="text-4xl md:text-5xl font-bold mb-6">
              {t('services.title', 'Our Coaching Services')}
            </h1>
            <p className="text-xl text-white/80">
              {t('services.subtitle', 'Comprehensive coaching solutions powered by AI and delivered by expert coaches')}
            </p>
          </div>
        </div>
      </section>

      {/* Services */}
      <section className="py-16">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto text-center mb-12">
            <h2 className="text-3xl md:text-4xl font-bold mb-4">
              {t('services.sectionTitle', 'Specialized Coaching Programs')}
            </h2>
            <p className="text-xl text-muted">
              {t('services.sectionSubtitle', 'Our coaching programs are designed to address your specific needs and help you achieve tangible results.')}
            </p>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 gap-8 mb-16">
            {services.map((service) => (
              <Card key={service.id} className="h-full flex flex-col">
                <div className="text-primary mb-6">
                  {service.icon}
                </div>
                <h3 className="text-2xl font-bold mb-3">{service.title}</h3>
                <p className="text-muted mb-6">{service.description}</p>
                <h4 className="font-semibold mb-3">Key Features:</h4>
                <ul className="space-y-2 mb-6">
                  {service.features.map((feature, index) => (
                    <li key={index} className="flex items-start">
                      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" className="w-5 h-5 mr-2 flex-shrink-0 text-success">
                        <path fillRule="evenodd" d="M16.704 4.153a.75.75 0 01.143 1.052l-8 10.5a.75.75 0 01-1.127.075l-4.5-4.5a.75.75 0 011.06-1.06l3.894 3.893 7.48-9.817a.75.75 0 011.05-.143z" clipRule="evenodd" />
                      </svg>
                      <span>{feature}</span>
                    </li>
                  ))}
                </ul>
              </Card>
            ))}
          </div>
        </div>
      </section>

      {/* How It Works */}
      <section className="py-16 bg-muted/5 dark:bg-muted/10">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto text-center mb-12">
            <h2 className="text-3xl md:text-4xl font-bold mb-4">
              {t('services.howItWorks.title', 'How Our Coaching Works')}
            </h2>
            <p className="text-xl text-muted">
              {t('services.howItWorks.subtitle', 'Our structured approach ensures you get the most out of your coaching experience')}
            </p>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
            <div className="text-center">
              <div className="bg-primary/10 w-16 h-16 rounded-full flex items-center justify-center mx-auto mb-4 text-primary">
                <span className="text-2xl font-bold">1</span>
              </div>
              <h3 className="text-xl font-bold mb-2">{t('services.howItWorks.step1.title', 'Discovery')}</h3>
              <p className="text-muted">
                {t('services.howItWorks.step1.description', 'Complete our AI-powered assessment to identify your strengths, challenges, and goals.')}
              </p>
            </div>
            <div className="text-center">
              <div className="bg-primary/10 w-16 h-16 rounded-full flex items-center justify-center mx-auto mb-4 text-primary">
                <span className="text-2xl font-bold">2</span>
              </div>
              <h3 className="text-xl font-bold mb-2">{t('services.howItWorks.step2.title', 'Planning')}</h3>
              <p className="text-muted">
                {t('services.howItWorks.step2.description', 'Work with your coach to create a personalized development plan with clear milestones.')}
              </p>
            </div>
            <div className="text-center">
              <div className="bg-primary/10 w-16 h-16 rounded-full flex items-center justify-center mx-auto mb-4 text-primary">
                <span className="text-2xl font-bold">3</span>
              </div>
              <h3 className="text-xl font-bold mb-2">{t('services.howItWorks.step3.title', 'Growth')}</h3>
              <p className="text-muted">
                {t('services.howItWorks.step3.description', 'Attend regular coaching sessions, track your progress, and adjust your plan as needed.')}
              </p>
            </div>
          </div>
        </div>
      </section>

      {/* Key features */}
      <FeatureSection
        title={t('services.features.title', 'The Coaching724 Advantage')}
        subtitle={t('services.features.subtitle', 'What sets our coaching services apart from traditional coaching')}
        withCards={false}
      />

      {/* CTA */}
      <CTASection
        title={t('services.cta.title', 'Ready to Start Your Coaching Journey?')}
        subtitle={t('services.cta.subtitle', 'Choose the coaching program that aligns with your goals and start your transformation today.')}
        ctaText={t('services.cta.button', 'View Pricing Options')}
        ctaLink="/pricing"
        variant="highlight"
      />
    </MainLayout>
  )
}

export default ServicesPage
EOF
else
    echo "✅ ServicesPage component already exists"
fi

# Create PricingPage component
if [ ! -f src/pages/public/PricingPage.tsx ]; then
    echo "💲 Creating PricingPage component..."
    cat > src/pages/public/PricingPage.tsx << 'EOF'
import React from 'react'
import MainLayout from '../../components/layout/MainLayout'
import SEO from '../../components/marketing/seo/SEO'
import PricingSection from '../../components/marketing/pricing/PricingSection'
import FAQSection from '../../components/marketing/faq/FAQSection'
import CTASection from '../../components/marketing/cta/CTASection'
import { useTranslation } from 'react-i18next'

const PricingPage: React.FC = () => {
  const { t } = useTranslation()

  const pricingFAQs = [
    {
      question: t('pricing.faq.q1', 'Can I change plans later?'),
      answer: t('pricing.faq.a1', 'Yes, you can upgrade or downgrade your plan at any time. If you upgrade, the change will take effect immediately. If you downgrade, the change will take effect at the end of your current billing cycle.'),
    },
    {
      question: t('pricing.faq.q2', 'Is there a long-term commitment?'),
      answer: t('pricing.faq.a2', 'No, all our plans are month-to-month or annual with no long-term commitment required. You can cancel at any time.'),
    },
    {
      question: t('pricing.faq.q3', 'What payment methods do you accept?'),
      answer: t('pricing.faq.a3', 'We accept all major credit cards (Visa, MasterCard, American Express, Discover) as well as PayPal. For Enterprise plans, we also offer invoice payment options.'),
    },
    {
      question: t('pricing.faq.q4', 'Do you offer refunds?'),
      answer: t('pricing.faq.a4', 'We offer a 14-day money-back guarantee for all new subscriptions. If you\'re not satisfied with our service within the first 14 days, contact our support team for a full refund.'),
    },
    {
      question: t('pricing.faq.q5', 'What happens to my data if I cancel?'),
      answer: t('pricing.faq.a5', 'Your data will be retained for 30 days after cancellation, during which time you can reactivate your account with all your data intact. After 30 days, your data will be permanently deleted.'),
    },
    {
      question: t('pricing.faq.q6', 'Can I schedule a demo before purchasing?'),
      answer: t('pricing.faq.a6', 'Yes, we offer free demos for all our plans. Contact our sales team to schedule a personalized demo of our platform.'),
    },
  ]

  return (
    <MainLayout>
      <SEO 
        title={t('pricing.pageTitle', 'Pricing Plans')}
        description={t('pricing.pageDescription', 'Choose the perfect coaching plan for your needs. Flexible pricing options for individuals and organizations.')}
      />
      
      {/* Header */}
      <section className="py-16 bg-gradient-primary text-white">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto text-center">
            <h1 className="text-4xl md:text-5xl font-bold mb-6">
              {t('pricing.heroTitle', 'Simple, Transparent Pricing')}
            </h1>
            <p className="text-xl text-white/80">
              {t('pricing.heroSubtitle', 'Choose the plan that fits your needs. All plans include a 14-day free trial with no credit card required.')}
            </p>
          </div>
        </div>
      </section>

      {/* Pricing Plans */}
      <PricingSection />

      {/* Enterprise Section */}
      <section className="py-16 bg-muted/5 dark:bg-muted/10">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-6xl mx-auto">
            <div className="grid grid-cols-1 lg:grid-cols-2 gap-12 items-center">
              <div>
                <h2 className="text-3xl md:text-4xl font-bold mb-6">
                  {t('pricing.enterprise.title', 'Enterprise Solutions')}
                </h2>
                <p className="text-xl text-muted mb-6">
                  {t('pricing.enterprise.subtitle', 'Custom coaching solutions for organizations of all sizes')}
                </p>
                <ul className="space-y-4 mb-8">
                  <li className="flex items-start">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" className="w-5 h-5 mr-3 text-primary mt-1">
                      <path fillRule="evenodd" d="M16.704 4.153a.75.75 0 01.143 1.052l-8 10.5a.75.75 0 01-1.127.075l-4.5-4.5a.75.75 0 011.06-1.06l3.894 3.893 7.48-9.817a.75.75 0 011.05-.143z" clipRule="evenodd" />
                    </svg>
                    <span>
                      <strong>{t('pricing.enterprise.feature1.title', 'Customized Coaching Programs')}</strong><br />
                      <span className="text-muted">{t('pricing.enterprise.feature1.description', 'Tailored solutions designed specifically for your organization\'s unique challenges and goals.')}</span>
                    </span>
                  </li>
                  <li className="flex items-start">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" className="w-5 h-5 mr-3 text-primary mt-1">
                      <path fillRule="evenodd" d="M16.704 4.153a.75.75 0 01.143 1.052l-8 10.5a.75.75 0 01-1.127.075l-4.5-4.5a.75.75 0 011.06-1.06l3.894 3.893 7.48-9.817a.75.75 0 011.05-.143z" clipRule="evenodd" />
                    </svg>
                    <span>
                      <strong>{t('pricing.enterprise.feature2.title', 'Advanced Analytics Dashboard')}</strong><br />
                      <span className="text-muted">{t('pricing.enterprise.feature2.description', 'Comprehensive reporting and insights to track ROI and employee development progress.')}</span>
                    </span>
                  </li>
                  <li className="flex items-start">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" className="w-5 h-5 mr-3 text-primary mt-1">
                      <path fillRule="evenodd" d="M16.704 4.153a.75.75 0 01.143 1.052l-8 10.5a.75.75 0 01-1.127.075l-4.5-4.5a.75.75 0 011.06-1.06l3.894 3.893 7.48-9.817a.75.75 0 011.05-.143z" clipRule="evenodd" />
                    </svg>
                    <span>
                      <strong>{t('pricing.enterprise.feature3.title', 'Dedicated Account Manager')}</strong><br />
                      <span className="text-muted">{t('pricing.enterprise.feature3.description', 'Your personal point of contact for all coaching program needs and adjustments.')}</span>
                    </span>
                  </li>
                </ul>
                <a href="/contact?inquiry=enterprise" className="btn-primary">
                  {t('pricing.enterprise.cta', 'Request a Custom Quote')}
                </a>
              </div>
              <div className="hidden lg:block bg-primary/10 h-96 rounded-xl flex items-center justify-center p-8">
                <img 
                  src="/images/enterprise-illustration.svg" 
                  alt="Enterprise Coaching Solutions" 
                  className="max-h-full w-auto"
                />
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* FAQ Section */}
      <FAQSection
        title={t('pricing.faq.title', 'Frequently Asked Questions About Pricing')}
        subtitle={t('pricing.faq.subtitle', 'Find answers to common questions about our pricing, billing, and subscription plans.')}
        faqs={pricingFAQs}
        columns={2}
      />

      {/* Money-back guarantee */}
      <section className="py-16 bg-success/10">
        <div className="container mx-auto px-4 md:px-6 text-center">
          <div className="text-success mb-6">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-16 h-16 mx-auto">
              <path fillRule="evenodd" d="M12.516 2.17a.75.75 0 00-1.032 0 11.209 11.209 0 01-7.877 3.08.75.75 0 00-.722.515A12.74 12.74 0 002.25 9.75c0 5.942 4.064 10.933 9.563 12.348a.75.75 0 00.374 0c5.499-1.415 9.563-6.406 9.563-12.348 0-1.39-.223-2.73-.635-3.985a.75.75 0 00-.722-.516l-.143.001c-2.996 0-5.717-1.17-7.734-3.08zm3.094 8.016a.75.75 0 10-1.22-.872l-3.236 4.53L9.53 12.22a.75.75 0 00-1.06 1.06l2.25 2.25a.75.75 0 001.14-.094l3.75-5.25z" clipRule="evenodd" />
            </svg>
          </div>
          <h2 className="text-3xl md:text-4xl font-bold mb-4">
            {t('pricing.guarantee.title', '14-Day Money-Back Guarantee')}
          </h2>
          <p className="text-xl max-w-3xl mx-auto">
            {t('pricing.guarantee.description', 'We\'re confident you\'ll love our coaching platform. If you\'re not completely satisfied, simply contact us within 14 days for a full refund.')}
          </p>
        </div>
      </section>

      {/* CTA */}
      <CTASection
        title={t('pricing.finalCta.title', 'Start Your Coaching Journey Today')}
        subtitle={t('pricing.finalCta.subtitle', 'Choose your plan and begin your 14-day free trial with no credit card required.')}
        ctaText={t('pricing.finalCta.button', 'Start Free Trial')}
        ctaLink="/signup"
        variant="gradient"
      />
    </MainLayout>
  )
}

export default PricingPage
EOF
else
    echo "✅ PricingPage component already exists"
fi

# Create AboutPage component
if [ ! -f src/pages/public/AboutPage.tsx ]; then
    echo "ℹ️ Creating AboutPage component..."
    cat > src/pages/public/AboutPage.tsx << 'EOF'
import React from 'react'
import MainLayout from '../../components/layout/MainLayout'
import SEO from '../../components/marketing/seo/SEO'
import CTASection from '../../components/marketing/cta/CTASection'
import { useTranslation } from 'react-i18next'
import Card from '../../components/common/Card'

const AboutPage: React.FC = () => {
  const { t } = useTranslation()

  const teamMembers = [
    {
      id: 1,
      name: 'Sarah Johnson',
      role: 'CEO & Founder',
      bio: 'Former executive coach with over 15 years of experience helping professionals achieve their career goals.',
      avatar: '/images/avatars/team-1.jpg',
    },
    {
      id: 2,
      name: 'Michael Chen',
      role: 'CTO',
      bio: 'AI expert with a background in machine learning and psychology, focused on creating intelligent coaching systems.',
      avatar: '/images/avatars/team-2.jpg',
    },
    {
      id: 3,
      name: 'Priya Patel',
      role: 'Head of Coaching',
      bio: 'Certified coach with expertise in leadership development and organizational psychology.',
      avatar: '/images/avatars/team-3.jpg',
    },
    {
      id: 4,
      name: 'David Rodriguez',
      role: 'Chief Product Officer',
      bio: 'Former product leader at top tech companies, focused on creating intuitive and effective coaching experiences.',
      avatar: '/images/avatars/team-4.jpg',
    },
  ]

  const values = [
    {
      id: 'empowerment',
      title: t('about.values.empowerment.title', 'Empowerment'),
      description: t('about.values.empowerment.description', 'We believe in empowering individuals to take control of their growth and development.'),
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
          <path d="M11.644 1.59a.75.75 0 01.712 0l9.75 5.25a.75.75 0 010 1.32l-9.75 5.25a.75.75 0 01-.712 0l-9.75-5.25a.75.75 0 010-1.32l9.75-5.25z" />
          <path d="M3.265 10.602l7.668 4.129a2.25 2.25 0 002.134 0l7.668-4.13 1.37.739a.75.75 0 010 1.32l-9.75 5.25a.75.75 0 01-.71 0l-9.75-5.25a.75.75 0 010-1.32l1.37-.738z" />
          <path d="M10.933 19.231l-7.668-4.13-1.37.739a.75.75 0 000 1.32l9.75 5.25c.221.12.489.12.71 0l9.75-5.25a.75.75 0 000-1.32l-1.37-.738-7.668 4.13a2.25 2.25 0 01-2.134-.001z" />
        </svg>
      ),
    },
    {
      id: 'innovation',
      title: t('about.values.innovation.title', 'Innovation'),
      description: t('about.values.innovation.description', 'We continuously push the boundaries of what\'s possible in coaching through technology and new methodologies.'),
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
          <path d="M12 .75a8.25 8.25 0 00-4.135 15.39c.686.398 1.115 1.008 1.134 1.623a.75.75 0 00.577.706c.352.083.71.148 1.074.195.323.041.6-.218.6-.544v-4.661a6.75 6.75 0 111.5 0v4.661c0 .326.277.585.6.544.364-.047.722-.112 1.074-.195a.75.75 0 00.577-.706c.02-.615.448-1.225 1.134-1.623A8.25 8.25 0 0012 .75z" />
          <path fillRule="evenodd" d="M9.75 15.75a.75.75 0 01.75.75v2.25a.75.75 0 01-1.5 0v-2.25a.75.75 0 01.75-.75zm4.5 0a.75.75 0 01.75.75v2.25a.75.75 0 01-1.5 0v-2.25a.75.75 0 01.75-.75z" clipRule="evenodd" />
        </svg>
      ),
    },
    {
      id: 'integrity',
      title: t('about.values.integrity.title', 'Integrity'),
      description: t('about.values.integrity.description', 'We maintain the highest standards of professionalism, confidentiality, and ethical coaching practices.'),
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
          <path fillRule="evenodd" d="M12 1.5a5.25 5.25 0 00-5.25 5.25v3a3 3 0 00-3 3v6.75a3 3 0 003 3h10.5a3 3 0 003-3v-6.75a3 3 0 00-3-3v-3c0-2.9-2.35-5.25-5.25-5.25zm3.75 8.25v-3a3.75 3.75 0 10-7.5 0v3h7.5z" clipRule="evenodd" />
        </svg>
      ),
    },
    {
      id: 'impact',
      title: t('about.values.impact.title', 'Impact'),   
      description: t('about.values.impact.description', 'We measure our success by the real-world impact our coaching has on individuals and organizations.'),
      icon: (
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
          <path fillRule="evenodd" d="M2.25 13.5a8.25 8.25 0 018.25-8.25.75.75 0 01.75.75v6.75H18a.75.75 0 01.75.75 8.25 8.25 0 01-16.5 0zm8.25-6.75a6.75 6.75 0 104.5 12.236.75.75 0 00-.75-.75h-7.5a.75.75 0 00-.75-.75V6.75z" clipRule="evenodd" />
        </svg>
      ),
    },
  ]

  return (
    <MainLayout>
      <SEO 
        title={t('about.pageTitle', 'About Us')}
        description={t('about.pageDescription', 'Learn about Coaching724\'s mission, values, and the team behind our AI-powered coaching platform.')}
      />
      
      {/* Header */}
      <section className="py-16 bg-gradient-primary text-white">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto text-center">
            <h1 className="text-4xl md:text-5xl font-bold mb-6">
              {t('about.title', 'About Coaching724')}
            </h1>
            <p className="text-xl text-white/80">
              {t('about.subtitle', 'Transforming coaching through the power of AI and human expertise')}
            </p>
          </div>
        </div>
      </section>

      {/* Mission */}
      <section className="py-16">
        <div className="container mx-auto px-4 md:px-6">
          <div className="grid grid-cols-1 lg:grid-cols-2 gap-12 items-center">
            <div>
              <h2 className="text-3xl md:text-4xl font-bold mb-6">
                {t('about.mission.title', 'Our Mission')}
              </h2>
              <p className="text-xl mb-6">
                {t('about.mission.description1', 'At Coaching724, we\'re on a mission to democratize access to high-quality coaching through the power of AI and human expertise.')}
              </p>
              <p className="text-muted mb-6">
                {t('about.mission.description2', 'We believe that everyone deserves access to personalized guidance and support to help them achieve their goals and reach their full potential. By combining the expertise of experienced coaches with the scalability and insights of artificial intelligence, we\'re creating a new paradigm in coaching that is more accessible, affordable, and effective than traditional approaches.')}
              </p>
              <p className="text-muted">
                {t('about.mission.description3', 'Our platform is designed to meet you where you are and guide you to where you want to be, whether you\'re looking to advance your career, grow your business, improve your relationships, or enhance your overall wellbeing.')}
              </p>
            </div>
            <div className="bg-primary/10 rounded-xl p-8 flex items-center justify-center">
              <img 
                src="/images/about-illustration.svg" 
                alt="Our Mission" 
                className="max-w-full h-auto"
              />
            </div>
          </div>
        </div>
      </section>

      {/* Values */}
      <section className="py-16 bg-muted/5 dark:bg-muted/10">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto text-center mb-12">
            <h2 className="text-3xl md:text-4xl font-bold mb-4">
              {t('about.values.title', 'Our Values')}
            </h2>
            <p className="text-xl text-muted">
              {t('about.values.subtitle', 'The principles that guide everything we do')}
            </p>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 gap-8">
            {values.map((value) => (
              <Card key={value.id} className="flex flex-col">
                <div className="text-primary mb-4">
                  {value.icon}
                </div>
                <h3 className="text-xl font-bold mb-2">{value.title}</h3>
                <p className="text-muted">{value.description}</p>
              </Card>
            ))}
          </div>
        </div>
      </section>

      {/* Team */}
      <section className="py-16">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto text-center mb-12">
            <h2 className="text-3xl md:text-4xl font-bold mb-4">
              {t('about.team.title', 'Meet Our Team')}
            </h2>
            <p className="text-xl text-muted">
              {t('about.team.subtitle', 'The passionate experts behind Coaching724')}
            </p>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-8">
            {teamMembers.map((member) => (
              <Card key={member.id} className="text-center">
                <div className="mb-4">
                  {member.avatar ? (
                    <img
                      src={member.avatar}
                      alt={member.name}
                      className="w-24 h-24 rounded-full object-cover mx-auto"
                    />
                  ) : (
                    <div className="w-24 h-24 rounded-full bg-primary/10 flex items-center justify-center text-primary mx-auto">
                      {member.name.charAt(0)}
                    </div>
                  )}
                </div>
                <h3 className="text-xl font-bold mb-1">{member.name}</h3>
                <p className="text-muted mb-3">{member.role}</p>
                <p className="text-sm">{member.bio}</p>
              </Card>
            ))}
          </div>
        </div>
      </section>

      {/* Story */}
      <section className="py-16 bg-muted/5 dark:bg-muted/10">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-4xl mx-auto">
            <h2 className="text-3xl md:text-4xl font-bold mb-6 text-center">
              {t('about.story.title', 'Our Story')}
            </h2>
            <div className="space-y-6">
              <p>
                {t('about.story.p1', 'Coaching724 was born out of a simple observation: traditional coaching, while effective, was often inaccessible to many due to cost, time constraints, and geographical limitations.')}
              </p>
              <p>
                {t('about.story.p2', 'Our founder, Sarah Johnson, experienced this firsthand during her 15-year career as an executive coach. While she was able to help many professionals achieve remarkable transformations, she was constantly aware of how many others could benefit from coaching but couldn\'t access it.')}
              </p>
              <p>
                {t('about.story.p3', 'In 2021, Sarah partnered with AI expert Michael Chen to explore how artificial intelligence could help scale coaching without sacrificing quality. They assembled a team of coaches, technologists, and product designers to create what would become Coaching724.')}
              </p>
              <p>
                {t('about.story.p4', 'The platform launched in beta in early 2022, and the results exceeded even our own expectations. Clients reported significant improvements in goal achievement, satisfaction, and overall wellbeing. By mid-2023, we had expanded our team and officially launched Coaching724 to the public.')}
              </p>
              <p>
                {t('about.story.p5', 'Today, we\'re proud to serve thousands of clients worldwide, from individual professionals to Fortune 500 companies. Our commitment to combining human expertise with AI capabilities remains at the core of everything we do.')}
              </p>
            </div>
          </div>
        </div>
      </section>

      {/* CTA */}
      <CTASection
        title={t('about.cta.title', 'Ready to Experience Coaching724?')}
        subtitle={t('about.cta.subtitle', 'Join thousands of individuals and organizations who are transforming through our coaching platform.')}
        variant="highlight"
      />
    </MainLayout>
  )
}

export default AboutPage
EOF
else
    echo "✅ AboutPage component already exists"
fi

# Create ContactPage component
if [ ! -f src/pages/public/ContactPage.tsx ]; then
    echo "📞 Creating ContactPage component..."
    cat > src/pages/public/ContactPage.tsx << 'EOF'
import React from 'react'
import MainLayout from '../../components/layout/MainLayout'
import SEO from '../../components/marketing/seo/SEO'
import ContactSection from '../../components/marketing/contact/ContactSection'
import { useTranslation } from 'react-i18next'

const ContactPage: React.FC = () => {
  const { t } = useTranslation()

  return (
    <MainLayout>
      <SEO 
        title={t('contact.pageTitle', 'Contact Us')}
        description={t('contact.pageDescription', 'Get in touch with our team for questions, support, or to learn more about our coaching services.')}
      />
      
      {/* Header */}
      <section className="py-16 bg-gradient-primary text-white">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto text-center">
            <h1 className="text-4xl md:text-5xl font-bold mb-6">
              {t('contact.title', 'Contact Us')}
            </h1>
            <p className="text-xl text-white/80">
              {t('contact.subtitle', 'We\'d love to hear from you. Reach out with questions, feedback, or to learn more about our coaching platform.')}
            </p>
          </div>
        </div>
      </section>

      {/* Contact Form and Info */}
      <ContactSection />

      {/* Map Section */}
      <section className="py-16 bg-muted/5 dark:bg-muted/10">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-5xl mx-auto">
            <div className="bg-white dark:bg-background-dark rounded-lg shadow-md overflow-hidden">
              <div className="aspect-w-16 aspect-h-9">
                {/* In a real implementation, you would embed a Google Map here */}
                <div className="w-full h-96 bg-muted/20 flex items-center justify-center">
                  <div className="text-center">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={1.5} stroke="currentColor" className="w-16 h-16 mx-auto text-muted/50 mb-4">
                      <path strokeLinecap="round" strokeLinejoin="round" d="M9 6.75V15m6-6v8.25m.503 3.498l4.875-2.437c.381-.19.622-.58.622-1.006V4.82c0-.836-.88-1.38-1.628-1.006l-3.869 1.934c-.317.159-.69.159-1.006 0L9.503 3.252a1.125 1.125 0 00-1.006 0L3.622 5.689C3.24 5.88 3 6.27 3 6.695V19.18c0 .836.88 1.38 1.628 1.006l3.869-1.934c.317-.159.69-.159 1.006 0l4.994 2.497c.317.158.69.158 1.006 0z" />
                    </svg>
                    <p className="text-muted">Interactive map would be embedded here</p>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* FAQ Section */}
      <section className="py-16">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto">
            <h2 className="text-3xl font-bold mb-8 text-center">
              {t('contact.faq.title', 'Frequently Asked Questions')}
            </h2>
            <div className="space-y-6">
              <div>
                <h3 className="text-xl font-bold mb-2">{t('contact.faq.q1', 'How quickly can I expect a response?')}</h3>
                <p className="text-muted">{t('contact.faq.a1', 'We typically respond to all inquiries within 24 hours during business days. For urgent matters, please indicate this in your message subject.')}</p>
              </div>
              <div>
                <h3 className="text-xl font-bold mb-2">{t('contact.faq.q2', 'Can I schedule a demo of the platform?')}</h3>
                <p className="text-muted">{t('contact.faq.a2', 'Yes! We offer personalized demos for individuals and organizations. Please select "Request a Demo" in the subject line of the contact form, and our team will reach out to schedule a time.')}</p>
              </div>
              <div>
                <h3 className="text-xl font-bold mb-2">{t('contact.faq.q3', 'I\'m having technical issues with my account. How can I get help?')}</h3>
                <p className="text-muted">{t('contact.faq.a3', 'For technical support, please select "Technical Support" in the subject line of the contact form. Alternatively, you can email support@coaching724.com directly with details about the issue you\'re experiencing.')}</p>
              </div>
              <div>
                <h3 className="text-xl font-bold mb-2">{t('contact.faq.q4', 'Do you offer partnership opportunities?')}</h3>
                <p className="text-muted">{t('contact.faq.a4', 'We\'re always open to exploring partnership opportunities with organizations that share our mission. Please select "Partnership Inquiry" in the subject line and provide details about your organization and proposed partnership.')}</p>
              </div>
            </div>
          </div>
        </div>
      </section>
    </MainLayout>
  )
}

export default ContactPage
EOF
else
    echo "✅ ContactPage component already exists"
fi

# Create BlogCard component
if [ ! -f src/components/marketing/blog/BlogCard.tsx ]; then
    echo "📝 Creating BlogCard component..."
    cat > src/components/marketing/blog/BlogCard.tsx << 'EOF'
import React from 'react'
import { Link } from 'react-router-dom'
import Card from '../../common/Card'

export interface BlogPost {
  id: string
  slug: string
  title: string
  excerpt: string
  date: string
  author: {
    name: string
    avatar?: string
  }
  category: string
  image?: string
  readTime?: number
}

export interface BlogCardProps {
  post: BlogPost
  className?: string
  variant?: 'default' | 'featured' | 'compact'
}

export const BlogCard: React.FC<BlogCardProps> = ({
  post,
  className = '',
  variant = 'default',
}) => {
  const formatDate = (dateString: string) => {
    const date = new Date(dateString)
    return new Intl.DateTimeFormat('en-US', {
      year: 'numeric',
      month: 'long',
      day: 'numeric',
    }).format(date)
  }

  if (variant === 'featured') {
    return (
      <Card className={`h-full overflow-hidden ${className}`} padding="none">
        <div className="md:flex">
          <div className="md:w-1/2">
            {post.image ? (
              <img
                src={post.image}
                alt={post.title}
                className="w-full h-64 md:h-full object-cover"
              />
            ) : (
              <div className="w-full h-64 md:h-full bg-primary/10 flex items-center justify-center text-primary">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-16 h-16">
                  <path fillRule="evenodd" d="M4.125 3C3.089 3 2.25 3.84 2.25 4.875V18a3 3 0 003 3h15a3 3 0 01-3-3V4.875C17.25 3.839 16.41 3 15.375 3H4.125zM12 9.75a.75.75 0 000 1.5h1.5a.75.75 0 000-1.5H12zm-.75-2.25a.75.75 0 01.75-.75h1.5a.75.75 0 010 1.5H12a.75.75 0 01-.75-.75zM6 12.75a.75.75 0 000 1.5h7.5a.75.75 0 000-1.5H6zm-.75 3.75a.75.75 0 01.75-.75h7.5a.75.75 0 010 1.5H6a.75.75 0 01-.75-.75zM6 6.75a.75.75 0 00-.75.75v3c0 .414.336.75.75.75h3a.75.75 0 00.75-.75v-3A.75.75 0 009 6.75H6z" clipRule="evenodd" />
                  <path d="M18.75 6.75h1.875c.621 0 1.125.504 1.125 1.125V18a1.5 1.5 0 01-3 0V6.75z" />
                </svg>
              </div>
            )}
          </div>
          <div className="md:w-1/2 p-6 md:p-8">
            <div className="mb-2">
              <span className="text-xs font-medium bg-primary/10 text-primary rounded-full px-2.5 py-0.5">
                {post.category}
              </span>
            </div>
            <h3 className="text-2xl font-bold mb-3">
              <Link to={`/blog/${post.slug}`} className="hover:text-primary transition-colors">
                {post.title}
              </Link>
            </h3>
            <p className="text-muted mb-4 line-clamp-3">
              {post.excerpt}
            </p>
            <div className="flex items-center justify-between">
              <div className="flex items-center">
                {post.author.avatar ? (
                  <img
                    src={post.author.avatar}
                    alt={post.author.name}
                    className="w-8 h-8 rounded-full mr-2 object-cover"
                  />
                ) : (
                  <div className="w-8 h-8 rounded-full bg-primary/10 flex items-center justify-center text-primary mr-2">
                    {post.author.name.charAt(0)}
                  </div>
                )}
                <span className="text-sm text-muted">{post.author.name}</span>
              </div>
              <div className="text-sm text-muted flex items-center">
                <span>{formatDate(post.date)}</span>
                {post.readTime && (
                  <>
                    <span className="mx-1">•</span>
                    <span>{post.readTime} min read</span>
                  </>
                )}
              </div>
            </div>
          </div>
        </div>
      </Card>
    )
  }

  if (variant === 'compact') {
    return (
      <div className={`flex items-start space-x-4 ${className}`}>
        {post.image ? (
          <img
            src={post.image}
            alt={post.title}
            className="w-16 h-16 rounded object-cover flex-shrink-0"
          />
        ) : (
          <div className="w-16 h-16 rounded bg-primary/10 flex items-center justify-center text-primary flex-shrink-0">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-8 h-8">
              <path fillRule="evenodd" d="M4.125 3C3.089 3 2.25 3.84 2.25 4.875V18a3 3 0 003 3h15a3 3 0 01-3-3V4.875C17.25 3.839 16.41 3 15.375 3H4.125zM12 9.75a.75.75 0 000 1.5h1.5a.75.75 0 000-1.5H12zm-.75-2.25a.75.75 0 01.75-.75h1.5a.75.75 0 010 1.5H12a.75.75 0 01-.75-.75zM6 12.75a.75.75 0 000 1.5h7.5a.75.75 0 000-1.5H6zm-.75 3.75a.75.75 0 01.75-.75h7.5a.75.75 0 010 1.5H6a.75.75 0 01-.75-.75zM6 6.75a.75.75 0 00-.75.75v3c0 .414.336.75.75.75h3a.75.75 0 00.75-.75v-3A.75.75 0 009 6.75H6z" clipRule="evenodd" />
              <path d="M18.75 6.75h1.875c.621 0 1.125.504 1.125 1.125V18a1.5 1.5 0 01-3 0V6.75z" />
            </svg>
          </div>
        )}
        <div>
          <h3 className="text-base font-semibold mb-1">
            <Link to={`/blog/${post.slug}`} className="hover:text-primary transition-colors">
              {post.title}
            </Link>
          </h3>
          <div className="text-xs text-muted">
            {formatDate(post.date)}
            {post.readTime && <span> • {post.readTime} min read</span>}
          </div>
        </div>
      </div>
    )
  }

  // Default variant
  return (
    <Card className={`h-full overflow-hidden flex flex-col ${className}`} padding="none">
      <div className="relative">
        {post.image ? (
          <img
            src={post.image}
            alt={post.title}
            className="w-full h-48 object-cover"
          />
        ) : (
          <div className="w-full h-48 bg-primary/10 flex items-center justify-center text-primary">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-12 h-12">
              <path fillRule="evenodd" d="M4.125 3C3.089 3 2.25 3.84 2.25 4.875V18a3 3 0 003 3h15a3 3 0 01-3-3V4.875C17.25 3.839 16.41 3 15.375 3H4.125zM12 9.75a.75.75 0 000 1.5h1.5a.75.75 0 000-1.5H12zm-.75-2.25a.75.75 0 01.75-.75h1.5a.75.75 0 010 1.5H12a.75.75 0 01-.75-.75zM6 12.75a.75.75 0 000 1.5h7.5a.75.75 0 000-1.5H6zm-.75 3.75a.75.75 0 01.75-.75h7.5a.75.75 0 010 1.5H6a.75.75 0 01-.75-.75zM6 6.75a.75.75 0 00-.75.75v3c0 .414.336.75.75.75h3a.75.75 0 00.75-.75v-3A.75.75 0 009 6.75H6z" clipRule="evenodd" />
              <path d="M18.75 6.75h1.875c.621 0 1.125.504 1.125 1.125V18a1.5 1.5 0 01-3 0V6.75z" />
            </svg>
          </div>
        )}
        <div className="absolute top-3 left-3">
          <span className="text-xs font-medium bg-white dark:bg-background-dark text-primary rounded-full px-2.5 py-0.5 shadow-sm">
            {post.category}
          </span>
        </div>
      </div>
      <div className="p-6 flex-grow flex flex-col">
        <h3 className="text-xl font-bold mb-3">
          <Link to={`/blog/${post.slug}`} className="hover:text-primary transition-colors">
            {post.title}
          </Link>
        </h3>
        <p className="text-muted mb-4 flex-grow">
          {post.excerpt}
        </p>
        <div className="flex items-center justify-between mt-auto">
          <div className="flex items-center">
            {post.author.avatar ? (
              <img
                src={post.author.avatar}
                alt={post.author.name}
                className="w-8 h-8 rounded-full mr-2 object-cover"
              />
            ) : (
              <div className="w-8 h-8 rounded-full bg-primary/10 flex items-center justify-center text-primary mr-2">
                {post.author.name.charAt(0)}
              </div>
            )}
            <span className="text-sm text-muted">{post.author.name}</span>
          </div>
          <div className="text-sm text-muted">
            {formatDate(post.date)}
          </div>
        </div>
      </div>
    </Card>
  )
}

export default BlogCard
EOF

    cat > src/components/marketing/blog/index.ts << 'EOF'
export * from './BlogCard'
export { default as BlogCard } from './BlogCard'
EOF
else
    echo "✅ BlogCard component already exists"
fi

# Create BlogPage component
if [ ! -f src/pages/public/BlogPage.tsx ]; then
    echo "📰 Creating BlogPage component..."
    cat > src/pages/public/BlogPage.tsx << 'EOF'
import React, { useState } from 'react'
import MainLayout from '../../components/layout/MainLayout'
import SEO from '../../components/marketing/seo/SEO'
import { BlogCard, BlogPost } from '../../components/marketing/blog/BlogCard'
import { useTranslation } from 'react-i18next'

const BlogPage: React.FC = () => {
  const { t } = useTranslation()
  const [activeCategory, setActiveCategory] = useState<string>('all')
  const [searchQuery, setSearchQuery] = useState<string>('')

  // Mock blog posts data
  const blogPosts: BlogPost[] = [
    {
      id: '1',
      slug: 'ai-coaching-revolution',
      title: 'The AI Coaching Revolution: What You Need to Know',
      excerpt: 'Artificial intelligence is transforming the coaching industry. Learn how AI is enhancing human coaching and what it means for your personal and professional development.',
      date: '2023-09-15',
      author: {
        name: 'Sarah Johnson',
        avatar: '/images/avatars/team-1.jpg',
      },
      category: 'AI & Technology',
      image: '/images/blog/blog-1.jpg',
      readTime: 5,
    },
    {
      id: '2',
      slug: 'leadership-coaching-benefits',
      title: '5 Ways Leadership Coaching Can Transform Your Management Style',
      excerpt: 'Effective leadership is crucial for organizational success. Discover how leadership coaching can help you develop the skills needed to lead with confidence and vision.',
      date: '2023-09-08',
      author: {
        name: 'Michael Chen',
        avatar: '/images/avatars/team-2.jpg',
      },
      category: 'Leadership',
      image: '/images/blog/blog-2.jpg',
      readTime: 7,
    },
    {
      id: '3',
      slug: 'self-coaching-techniques',
      title: 'Self-Coaching Techniques for Daily Improvement',
      excerpt: 'While working with a coach provides tremendous value, there are self-coaching techniques you can practice between sessions. Learn how to be your own coach on a daily basis.',
      date: '2023-08-28',
      author: {
        name: 'Priya Patel',
        avatar: '/images/avatars/team-3.jpg',
      },
      category: 'Personal Growth',
      image: '/images/blog/blog-3.jpg',
      readTime: 4,
    },
    {
      id: '4',
      slug: 'team-coaching-success',
      title: 'Team Coaching: Building High-Performance Groups',
      excerpt: 'Individual coaching has clear benefits, but team coaching can transform entire departments. Explore the principles and practices of effective team coaching.',
      date: '2023-08-15',
      author: {
        name: 'David Rodriguez',
        avatar: '/images/avatars/team-4.jpg',
      },
      category: 'Teams',
      image: '/images/blog/blog-4.jpg',
      readTime: 6,
    },
    {
      id: '5',
      slug: 'coaching-roi-measuring',
      title: 'Measuring the ROI of Coaching: Metrics That Matter',
      excerpt: 'Investing in coaching should deliver measurable results. Learn which metrics to track to demonstrate the return on investment from coaching programs.',
      date: '2023-08-05',
      author: {
        name: 'Sarah Johnson',
        avatar: '/images/avatars/team-1.jpg',
      },
      category: 'Business',
      image: '/images/blog/blog-5.jpg',
      readTime: 8,
    },
    {
      id: '6',
      slug: 'coaching-vs-therapy',
      title: 'Coaching vs. Therapy: Understanding the Differences',
      excerpt: 'While coaching and therapy both support personal growth, they serve different purposes. This article clarifies the distinctions and helps you choose the right approach.',
      date: '2023-07-25',
      author: {
        name: 'Michael Chen',
        avatar: '/images/avatars/team-2.jpg',
      },
      category: 'Wellness',
      image: '/images/blog/blog-6.jpg',
      readTime: 5,
    },
  ]

  const categories = [
    { id: 'all', name: t('blog.categories.all', 'All') },
    { id: 'ai-technology', name: t('blog.categories.aiTechnology', 'AI & Technology') },
    { id: 'leadership', name: t('blog.categories.leadership', 'Leadership') },
    { id: 'personal-growth', name: t('blog.categories.personalGrowth', 'Personal Growth') },
    { id: 'teams', name: t('blog.categories.teams', 'Teams') },
    { id: 'business', name: t('blog.categories.business', 'Business') },
    { id: 'wellness', name: t('blog.categories.wellness', 'Wellness') },
  ]

  // Filter posts based on active category and search query
  const filteredPosts = blogPosts.filter((post) => {
    const matchesCategory = activeCategory === 'all' || post.category.toLowerCase().includes(activeCategory.toLowerCase())
    const matchesSearch = searchQuery === '' || 
      post.title.toLowerCase().includes(searchQuery.toLowerCase()) || 
      post.excerpt.toLowerCase().includes(searchQuery.toLowerCase())
    
    return matchesCategory && matchesSearch
  })

  return (
    <MainLayout>
      <SEO 
        title={t('blog.pageTitle', 'Blog')}
        description={t('blog.pageDescription', 'Read our latest articles on coaching, leadership, personal development, and more to enhance your growth journey.')}
        type="website"
      />
      
      {/* Header */}
      <section className="py-16 bg-gradient-primary text-white">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto text-center">
            <h1 className="text-4xl md:text-5xl font-bold mb-6">
              {t('blog.title', 'Coaching724 Blog')}
            </h1>
            <p className="text-xl text-white/80">
              {t('blog.subtitle', 'Insights, tips, and strategies to accelerate your personal and professional growth')}
            </p>
          </div>
        </div>
      </section>

      {/* Blog Content */}
      <section className="py-16">
        <div className="container mx-auto px-4 md:px-6">
          <div className="flex flex-col lg:flex-row gap-12">
            {/* Main Content */}
            <div className="lg:w-2/3">
              {/* Featured Post */}
              {filteredPosts.length > 0 && (
                <div className="mb-12">
                  <BlogCard post={filteredPosts[0]} variant="featured" />
                </div>
              )}

              {/* Blog Posts Grid */}
              <div className="grid grid-cols-1 md:grid-cols-2 gap-8">
                {filteredPosts.slice(1).map((post) => (
                  <BlogCard key={post.id} post={post} />
                ))}
              </div>

              {/* Empty State */}
              {filteredPosts.length === 0 && (
                <div className="text-center py-12">
                  <div className="text-muted mb-4">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={1.5} stroke="currentColor" className="w-12 h-12 mx-auto">
                      <path strokeLinecap="round" strokeLinejoin="round" d="M15.182 16.318A4.486 4.486 0 0012.016 15a4.486 4.486 0 00-3.198 1.318M21 12a9 9 0 11-18 0 9 9 0 0118 0zM9.75 9.75c0 .414-.168.75-.375.75S9 10.164 9 9.75 9.168 9 9.375 9s.375.336.375.75zm-.375 0h.008v.015h-.008V9.75zm5.625 0c0 .414-.168.75-.375.75s-.375-.336-.375-.75.168-.75.375-.75.375.336.375.75zm-.375 0h.008v.015h-.008V9.75z" />
                    </svg>
                  </div>
                  <h3 className="text-xl font-bold mb-2">
                    {t('blog.noResults.title', 'No articles found')}
                  </h3>
                  <p className="text-muted mb-6">
                    {t('blog.noResults.description', 'Try adjusting your search or filter to find what you\'re looking for.')}
                  </p>
                  <button
                    onClick={() => {
                      setActiveCategory('all')
                      setSearchQuery('')
                    }}
                    className="btn-outline"
                  >
                    {t('blog.noResults.reset', 'Reset Filters')}
                  </button>
                </div>
              )}
            </div>

            {/* Sidebar */}
            <div className="lg:w-1/3">
              {/* Search Box */}
              <div className="mb-8">
                <div className="relative">
                  <input
                    type="text"
                    placeholder={t('blog.search.placeholder', 'Search articles...')}
                    value={searchQuery}
                    onChange={(e) => setSearchQuery(e.target.value)}
                    className="input pl-10 w-full"
                  />
                  <div className="absolute left-3 top-1/2 transform -translate-y-1/2 text-muted">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={1.5} stroke="currentColor" className="w-5 h-5">
                      <path strokeLinecap="round" strokeLinejoin="round" d="M21 21l-5.197-5.197m0 0A7.5 7.5 0 105.196 5.196a7.5 7.5 0 0010.607 10.607z" />
                    </svg>
                  </div>
                </div>
              </div>

              {/* Categories */}
              <div className="mb-8">
                <h3 className="text-lg font-bold mb-4">{t('blog.categories.title', 'Categories')}</h3>
                <div className="flex flex-wrap gap-2">
                  {categories.map((category) => (
                    <button
                      key={category.id}
                      onClick={() => setActiveCategory(category.id)}
                      className={`px-3 py-1 rounded-full text-sm ${
                        activeCategory === category.id
                          ? 'bg-primary text-white'
                          : 'bg-muted/10 text-muted hover:bg-muted/20'
                      } transition-colors`}
                    >
                      {category.name}
                    </button>
                  ))}
                </div>
              </div>

              {/* Popular Posts */}
              <div className="mb-8">
                <h3 className="text-lg font-bold mb-4">{t('blog.popular.title', 'Popular Articles')}</h3>
                <div className="space-y-4">
                  {blogPosts.slice(0, 4).map((post) => (
                    <BlogCard key={post.id} post={post} variant="compact" />
                  ))}
                </div>
              </div>

              {/* Newsletter Signup */}
              <div className="mb-8">
                <div className="bg-muted/5 dark:bg-muted/10 rounded-lg p-6">
                  <h3 className="text-lg font-bold mb-2">{t('blog.newsletter.title', 'Subscribe to Our Newsletter')}</h3>
                  <p className="text-muted mb-4">{t('blog.newsletter.description', 'Get the latest articles and resources delivered to your inbox.')}</p>
                  <form className="space-y-3">
                    <input
                      type="email"
                      placeholder={t('blog.newsletter.placeholder', 'Your email address')}
                      className="input w-full"
                      required
                    />
                    <button type="submit" className="btn-primary w-full">
                      {t('blog.newsletter.button', 'Subscribe')}
                    </button>
                  </form>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>
    </MainLayout>
  )
}

export default BlogPage
EOF
else
    echo "✅ BlogPage component already exists"
fi

# Create BlogPostPage component (placeholder)
if [ ! -f src/pages/public/BlogPostPage.tsx ]; then
    echo "📄 Creating BlogPostPage component (placeholder)..."
    cat > src/pages/public/BlogPostPage.tsx << 'EOF'
import React from 'react'
import { useParams, Link } from 'react-router-dom'
import MainLayout from '../../components/layout/MainLayout'
import SEO from '../../components/marketing/seo/SEO'
import Card from '../../components/common/Card'
import { BlogCard, BlogPost } from '../../components/marketing/blog/BlogCard'
import { useTranslation } from 'react-i18next'

const BlogPostPage: React.FC = () => {
  const { t } = useTranslation()
  const { slug } = useParams<{ slug: string }>()

  // Mock blog posts data (same as in BlogPage)
  const blogPosts: BlogPost[] = [
    {
      id: '1',
      slug: 'ai-coaching-revolution',
      title: 'The AI Coaching Revolution: What You Need to Know',
      excerpt: 'Artificial intelligence is transforming the coaching industry. Learn how AI is enhancing human coaching and what it means for your personal and professional development.',
      date: '2023-09-15',
      author: {
        name: 'Sarah Johnson',
        avatar: '/images/avatars/team-1.jpg',
      },
      category: 'AI & Technology',
      image: '/images/blog/blog-1.jpg',
      readTime: 5,
    },
    {
      id: '2',
      slug: 'leadership-coaching-benefits',
      title: '5 Ways Leadership Coaching Can Transform Your Management Style',
      excerpt: 'Effective leadership is crucial for organizational success. Discover how leadership coaching can help you develop the skills needed to lead with confidence and vision.',
      date: '2023-09-08',
      author: {
        name: 'Michael Chen',
        avatar: '/images/avatars/team-2.jpg',
      },
      category: 'Leadership',
      image: '/images/blog/blog-2.jpg',
      readTime: 7,
    },
    {
      id: '3',
      slug: 'self-coaching-techniques',
      title: 'Self-Coaching Techniques for Daily Improvement',
      excerpt: 'While working with a coach provides tremendous value, there are self-coaching techniques you can practice between sessions. Learn how to be your own coach on a daily basis.',
      date: '2023-08-28',
      author: {
        name: 'Priya Patel',
        avatar: '/images/avatars/team-3.jpg',
      },
      category: 'Personal Growth',
      image: '/images/blog/blog-3.jpg',
      readTime: 4,
    },
    {
      id: '4',
      slug: 'team-coaching-success',
      title: 'Team Coaching: Building High-Performance Groups',
      excerpt: 'Individual coaching has clear benefits, but team coaching can transform entire departments. Explore the principles and practices of effective team coaching.',
      date: '2023-08-15',
      author: {
        name: 'David Rodriguez',
        avatar: '/images/avatars/team-4.jpg',
      },
      category: 'Teams',
      image: '/images/blog/blog-4.jpg',
      readTime: 6,
    },
    {
      id: '5',
      slug: 'coaching-roi-measuring',
      title: 'Measuring the ROI of Coaching: Metrics That Matter',
      excerpt: 'Investing in coaching should deliver measurable results. Learn which metrics to track to demonstrate the return on investment from coaching programs.',
      date: '2023-08-05',
      author: {
        name: 'Sarah Johnson',
        avatar: '/images/avatars/team-1.jpg',
      },
      category: 'Business',
      image: '/images/blog/blog-5.jpg',
      readTime: 8,
    },
    {
      id: '6',
      slug: 'coaching-vs-therapy',
      title: 'Coaching vs. Therapy: Understanding the Differences',
      excerpt: 'While coaching and therapy both support personal growth, they serve different purposes. This article clarifies the distinctions and helps you choose the right approach.',
      date: '2023-07-25',
      author: {
        name: 'Michael Chen',
        avatar: '/images/avatars/team-2.jpg',
      },
      category: 'Wellness',
      image: '/images/blog/blog-6.jpg',
      readTime: 5,
    },
  ]

  // Find the current post
  const post = blogPosts.find((post) => post.slug === slug)

  // If post not found, show error
  if (!post) {
    return (
      <MainLayout>
        <div className="container mx-auto px-4 md:px-6 py-16">
          <div className="max-w-3xl mx-auto text-center">
            <h1 className="text-4xl font-bold mb-4">{t('blog.post.notFound.title', 'Article Not Found')}</h1>
            <p className="text-xl text-muted mb-8">{t('blog.post.notFound.description', 'The article you are looking for does not exist or has been removed.')}</p>
            <Link to="/blog" className="btn-primary">
              {t('blog.post.notFound.button', 'Back to Blog')}
            </Link>
          </div>
        </div>
      </MainLayout>
    )
  }

  // Format date
  const formatDate = (dateString: string) => {
    const date = new Date(dateString)
    return new Intl.DateTimeFormat('en-US', {
      year: 'numeric',
      month: 'long',
      day: 'numeric',
    }).format(date)
  }

  // Get related posts (excluding current post)
  const relatedPosts = blogPosts
    .filter((p) => p.id !== post.id && p.category === post.category)
    .slice(0, 3)

  return (
    <MainLayout>
      <SEO 
        title={post.title}
        description={post.excerpt}
        image={post.image}
        type="article"
        publishedTime={post.date}
        author={post.author.name}
      />
      
      {/* Header */}
      <section className="py-16 bg-gradient-primary text-white">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto text-center">
            <div className="mb-4">
              <span className="inline-block bg-white/20 text-white rounded-full px-3 py-1 text-sm font-medium">
                {post.category}
              </span>
            </div>
            <h1 className="text-4xl md:text-5xl font-bold mb-6">
              {post.title}
            </h1>
            <div className="flex items-center justify-center mb-4">
              {post.author.avatar ? (
                <img
                  src={post.author.avatar}
                  alt={post.author.name}
                  className="w-10 h-10 rounded-full mr-3 object-cover"
                />
              ) : (
                <div className="w-10 h-10 rounded-full bg-white/20 flex items-center justify-center text-white mr-3">
                  {post.author.name.charAt(0)}
                </div>
              )}
              <div className="text-white/80">
                <div className="font-medium">{post.author.name}</div>
                <div className="text-sm">
                  {formatDate(post.date)} • {post.readTime} min read
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Featured Image */}
      {post.image && (
        <div className="container mx-auto px-4 md:px-6 -mt-8">
          <div className="max-w-4xl mx-auto">
            <div className="rounded-xl overflow-hidden shadow-xl">
              <img
                src={post.image}
                alt={post.title}
                className="w-full h-auto object-cover"
              />
            </div>
          </div>
        </div>
      )}

      {/* Article Content */}
      <section className="py-16">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto">
            {/* This would be the actual blog content */}
            <div className="prose dark:prose-invert max-w-none">
              <p className="lead">
                {post.excerpt}
              </p>

              <p>
                Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl. Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl.
              </p>

              <h2>Understanding the AI Coaching Landscape</h2>
              
              <p>
                Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl. Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl.
              </p>

              <blockquote>
                "The combination of human expertise and AI capabilities creates a coaching experience that is greater than the sum of its parts."
              </blockquote>

              <p>
                Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl.
              </p>

              <h2>Key Benefits of AI-Enhanced Coaching</h2>

              <ul>
                <li>Personalized guidance based on your unique data patterns</li>
                <li>Real-time feedback and support when you need it most</li>
                <li>Comprehensive tracking of progress and milestones</li>
                <li>Data-driven insights that complement human intuition</li>
                <li>Scalable support that grows with your needs</li>
              </ul>

              <p>
                Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl. Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl.
              </p>

              <h2>The Future of AI Coaching</h2>

              <p>
                Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl. Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl.
              </p>

              <p>
                Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl.
              </p>
            </div>

            {/* Tags */}
            <div className="mt-12 border-t border-muted/10 pt-6">
              <div className="flex flex-wrap gap-2">
                <span className="text-sm text-muted mr-2">{t('blog.post.tags.title', 'Tags:')}</span>
                <span className="px-3 py-1 rounded-full text-xs bg-primary/10 text-primary">AI</span>
                <span className="px-3 py-1 rounded-full text-xs bg-primary/10 text-primary">Coaching</span>
                <span className="px-3 py-1 rounded-full text-xs bg-primary/10 text-primary">Technology</span>
                <span className="px-3 py-1 rounded-full text-xs bg-primary/10 text-primary">Personal Development</span>
              </div>
            </div>

            {/* Author Bio */}
            <div className="mt-12">
              <Card>
                <div className="flex flex-col md:flex-row md:items-center">
                  <div className="md:mr-6 mb-4 md:mb-0">
                    {post.author.avatar ? (
                      <img
                        src={post.author.avatar}
                        alt={post.author.name}
                        className="w-20 h-20 rounded-full object-cover"
                      />
                    ) : (
                      <div className="w-20 h-20 rounded-full bg-primary/10 flex items-center justify-center text-primary">
                        {post.author.name.charAt(0)}
                      </div>
                    )}
                  </div>
                  <div>
                    <h3 className="text-xl font-bold mb-2">{post.author.name}</h3>
                    <p className="text-muted mb-3">
                      {t('blog.post.authorBio', 'Sarah is the CEO and founder of Coaching724. With over 15 years of experience in executive coaching, she is passionate about helping professionals achieve their career goals and reach their full potential.')}
                    </p>
                    <div className="flex space-x-3">
                      <a href="#" className="text-muted hover:text-primary transition-colors">
                        <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
                          <path d="M24 4.557c-.883.392-1.832.656-2.828.775 1.017-.609 1.798-1.574 2.165-2.724-.951.564-2.005.974-3.127 1.195-.897-.957-2.178-1.555-3.594-1.555-3.179 0-5.515 2.966-4.797 6.045-4.091-.205-7.719-2.165-10.148-5.144-1.29 2.213-.669 5.108 1.523 6.574-.806-.026-1.566-.247-2.229-.616-.054 2.281 1.581 4.415 3.949 4.89-.693.188-1.452.232-2.224.084.626 1.956 2.444 3.379 4.6 3.419-2.07 1.623-4.678 2.348-7.29 2.04 2.179 1.397 4.768 2.212 7.548 2.212 9.142 0 14.307-7.721 13.995-14.646.962-.695 1.797-1.562 2.457-2.549z" />
                        </svg>
                      </a>
                      <a href="#" className="text-muted hover:text-primary transition-colors">
                        <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
                          <path d="M19 0h-14c-2.761 0-5 2.239-5 5v14c0 2.761 2.239 5 5 5h14c2.762 0 5-2.239 5-5v-14c0-2.761-2.238-5-5-5zm-11 19h-3v-11h3v11zm-1.5-12.268c-.966 0-1.75-.79-1.75-1.764s.784-1.764 1.75-1.764 1.75.79 1.75 1.764-.783 1.764-1.75 1.764zm13.5 12.268h-3v-5.604c0-3.368-4-3.113-4 0v5.604h-3v-11h3v1.765c1.396-2.586 7-2.777 7 2.476v6.759z" />
                        </svg>
                      </a>
                    </div>
                  </div>
                </div>
              </Card>
            </div>

            {/* Share Buttons */}
            <div className="mt-12">
              <h3 className="text-lg font-bold mb-4">{t('blog.post.share.title', 'Share This Article')}</h3>
              <div className="flex space-x-3">
                <a href="#" className="bg-[#1DA1F2] text-white p-3 rounded-full">
                  <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
                    <path d="M24 4.557c-.883.392-1.832.656-2.828.775 1.017-.609 1.798-1.574 2.165-2.724-.951.564-2.005.974-3.127 1.195-.897-.957-2.178-1.555-3.594-1.555-3.179 0-5.515 2.966-4.797 6.045-4.091-.205-7.719-2.165-10.148-5.144-1.29 2.213-.669 5.108 1.523 6.574-.806-.026-1.566-.247-2.229-.616-.054 2.281 1.581 4.415 3.949 4.89-.693.188-1.452.232-2.224.084.626 1.956 2.444 3.379 4.6 3.419-2.07 1.623-4.678 2.348-7.29 2.04 2.179 1.397 4.768 2.212 7.548 2.212 9.142 0 14.307-7.721 13.995-14.646.962-.695 1.797-1.562 2.457-2.549z" />
                  </svg>
                </a>
                <a href="#" className="bg-[#4267B2] text-white p-3 rounded-full">
                  <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
                    <path d="M9 8h-3v4h3v12h5v-12h3.642l.358-4h-4v-1.667c0-.955.192-1.333 1.115-1.333h2.885v-5h-3.808c-3.596 0-5.192 1.583-5.192 4.615v3.385z" />
                  </svg>
                </a>
                <a href="#" className="bg-[#0077B5] text-white p-3 rounded-full">
                  <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
                    <path d="M19 0h-14c-2.761 0-5 2.239-5 5v14c0 2.761 2.239 5 5 5h14c2.762 0 5-2.239 5-5v-14c0-2.761-2.238-5-5-5zm-11 19h-3v-11h3v11zm-1.5-12.268c-.966 0-1.75-.79-1.75-1.764s.784-1.764 1.75-1.764 1.75.79 1.75 1.764-.783 1.764-1.75 1.764zm13.5 12.268h-3v-5.604c0-3.368-4-3.113-4 0v5.604h-3v-11h3v1.765c1.396-2.586 7-2.777 7 2.476v6.759z" />
                  </svg>
                </a>
                <a href="#" className="bg-muted/10 text-muted p-3 rounded-full">
                  <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M8 16H6a2 2 0 01-2-2V6a2 2 0 012-2h8a2 2 0 012 2v2m-6 12h8a2 2 0 002-2v-8a2 2 0 00-2-2h-8a2 2 0 00-2 2v8a2 2 0 002 2z" />
                  </svg>
                </a>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Related Articles */}
      {relatedPosts.length > 0 && (
        <section className="py-16 bg-muted/5 dark:bg-muted/10">
          <div className="container mx-auto px-4 md:px-6">
            <h2 className="text-3xl font-bold mb-8 text-center">
              {t('blog.post.related.title', 'Related Articles')}
            </h2>
            <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
              {relatedPosts.map((relatedPost) => (
                <BlogCard key={relatedPost.id} post={relatedPost} />
              ))}
            </div>
          </div>
        </section>
      )}
    </MainLayout>
  )
}

export default BlogPostPage
EOF
else
    echo "✅ BlogPostPage component already exists"
fi

# Create LegalPage component (placeholder for terms, privacy, etc.)
if [ ! -f src/pages/public/LegalPage.tsx ]; then
    echo "⚖️ Creating LegalPage component (placeholder)..."
    cat > src/pages/public/LegalPage.tsx << 'EOF'
import React from 'react'
import { useParams } from 'react-router-dom'
import MainLayout from '../../components/layout/MainLayout'
import SEO from '../../components/marketing/seo/SEO'
import { useTranslation } from 'react-i18next'

const LegalPage: React.FC = () => {
  const { t } = useTranslation()
  const { type } = useParams<{ type: string }>()

  // Determine which legal document to show based on the route parameter
  const getLegalContent = () => {
    switch (type) {
      case 'terms':
        return {
          title: t('legal.terms.title', 'Terms of Service'),
          description: t('legal.terms.description', 'Please read these terms of service carefully before using Coaching724.'),
          updatedAt: 'August 15, 2023',
          content: (
            <div className="prose dark:prose-invert max-w-none">
              <p>
                These Terms of Service ("Terms") govern your access to and use of the Coaching724 platform and services. 
                By accessing or using our services, you agree to be bound by these Terms.
              </p>

              <h2>1. Acceptance of Terms</h2>
              <p>
                By accessing or using the Coaching724 platform, you agree to be bound by these Terms and our Privacy Policy.
                If you do not agree to these Terms, you may not access or use our services.
              </p>

              <h2>2. Changes to Terms</h2>
              <p>
                We may modify these Terms at any time. If we make changes, we will provide notice of such changes, such as by 
                sending an email, providing notice through our platform, or updating the date at the top of these Terms.
                Your continued use of our services following such notification constitutes your acceptance of the updated Terms.
              </p>

              <h2>3. Account Registration</h2>
              <p>
                To access certain features of our platform, you must register for an account. You agree to provide accurate, 
                current, and complete information during the registration process and to update such information to keep it accurate, 
                current, and complete.
              </p>

              <h2>4. Service Description</h2>
              <p>
                Coaching724 provides a platform that connects users with coaches and offers AI-enhanced coaching services.
                Our platform is designed to facilitate personal and professional development through coaching sessions,
                resources, and tools.
              </p>

              <h2>5. User Responsibilities</h2>
              <p>
                You are responsible for:
              </p>
              <ul>
                <li>Maintaining the confidentiality of your account credentials</li>
                <li>All activities that occur under your account</li>
                <li>Ensuring that your use of the platform complies with all applicable laws and regulations</li>
                <li>Providing accurate and truthful information in your interactions with coaches and the platform</li>
              </ul>

              {/* Add more sections as needed */}
            </div>
          ),
        }
      case 'privacy':
        return {
          title: t('legal.privacy.title', 'Privacy Policy'),
          description: t('legal.privacy.description', 'Learn how we collect, use, and protect your personal information.'),
          updatedAt: 'August 15, 2023',
          content: (
            <div className="prose dark:prose-invert max-w-none">
              <p>
                At Coaching724, we take your privacy seriously. This Privacy Policy explains how we collect, use, disclose, 
                and safeguard your information when you use our platform and services.
              </p>

              <h2>1. Information We Collect</h2>
              <p>
                We collect several types of information from and about users of our platform, including:
              </p>
              <ul>
                <li>Personal information such as name, email address, and payment information</li>
                <li>Profile information that you provide for your user profile</li>
                <li>Usage data about how you interact with our platform</li>
                <li>Communication data between you and coaches or our support team</li>
                <li>Content you share through the platform</li>
              </ul>

              <h2>2. How We Use Your Information</h2>
              <p>
                We use the information we collect to:
              </p>
              <ul>
                <li>Provide, maintain, and improve our platform and services</li>
                <li>Process transactions and send related information</li>
                <li>Send administrative messages, such as confirmations, updates, and security alerts</li>
                <li>Respond to your comments, questions, and requests</li>
                <li>Personalize your experience and provide content and features relevant to your interests</li>
                <li>Monitor and analyze trends, usage, and activities in connection with our platform</li>
                <li>Detect, prevent, and address technical issues and fraudulent activities</li>
              </ul>

              {/* Add more sections as needed */}
            </div>
          ),
        }
      case 'cookies':
        return {
          title: t('legal.cookies.title', 'Cookie Policy'),
          description: t('legal.cookies.description', 'Learn about the cookies we use on our website and how they work.'),
          updatedAt: 'August 15, 2023',
          content: (
            <div className="prose dark:prose-invert max-w-none">
              <p>
                This Cookie Policy explains how Coaching724 uses cookies and similar technologies to recognize you when 
                you visit our platform. It explains what these technologies are and why we use them, as well as your rights 
                to control our use of them.
              </p>

              <h2>1. What Are Cookies?</h2>
              <p>
                Cookies are small data files that are placed on your computer or mobile device when you visit a website.
                Cookies are widely used by website owners to make their websites work, or to work more efficiently, 
                as well as to provide reporting information.
              </p>

              <h2>2. Why Do We Use Cookies?</h2>
              <p>
                We use cookies for several reasons:
              </p>
              <ul>
                <li>Essential cookies: These are necessary for the platform to function properly</li>
                <li>Preferences cookies: These remember your settings and preferences</li>
                <li>Analytics cookies: These help us understand how visitors interact with our platform</li>
                <li>Marketing cookies: These track your activity to help us deliver relevant advertising</li>
              </ul>

              {/* Add more sections as needed */}
            </div>
          ),
        }
      default:
        return {
          title: t('legal.notFound.title', 'Document Not Found'),
          description: t('legal.notFound.description', 'The requested legal document was not found.'),
          updatedAt: '',
          content: (
            <div className="text-center py-12">
              <div className="text-muted mb-4">
                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={1.5} stroke="currentColor" className="w-12 h-12 mx-auto">
                  <path strokeLinecap="round" strokeLinejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m2.25 0H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z" />
                </svg>
              </div>
              <h3 className="text-xl font-bold mb-2">
                {t('legal.notFound.message', 'The requested legal document was not found')}
              </h3>
              <p className="text-muted">
                {t('legal.notFound.suggestion', 'Please check the URL and try again.')}
              </p>
            </div>
          ),
        }
    }
  }

  const legalContent = getLegalContent()

  return (
    <MainLayout>
      <SEO 
        title={legalContent.title}
        description={legalContent.description}
      />
      
      {/* Header */}
      <section className="py-16 bg-gradient-primary text-white">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto text-center">
            <h1 className="text-4xl md:text-5xl font-bold mb-6">
              {legalContent.title}
            </h1>
            <p className="text-xl text-white/80">
              {legalContent.description}
            </p>
            {legalContent.updatedAt && (
              <p className="mt-4 text-white/60">
                {t('legal.lastUpdated', 'Last updated')}: {legalContent.updatedAt}
              </p>
            )}
          </div>
        </div>
      </section>

      {/* Content */}
      <section className="py-16">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-4xl mx-auto">
            {legalContent.content}
          </div>
        </div>
      </section>
    </MainLayout>
  )
}

export default LegalPage
EOF
else
    echo "✅ LegalPage component already exists"
fi

# Update App.tsx to include the new routes
if [ -f src/App.tsx ]; then
    echo "🔄 Updating App.tsx with public routes..."
    cat > src/App.tsx << 'EOF'
import { Routes, Route } from 'react-router-dom'
import { Suspense, lazy } from 'react'
import { HelmetProvider } from 'react-helmet-async'
import { ThemeProvider } from './context/ThemeContext'

// Lazy-loaded pages
const HomePage = lazy(() => import('./pages/public/HomePage'))
const ServicesPage = lazy(() => import('./pages/public/ServicesPage'))
const PricingPage = lazy(() => import('./pages/public/PricingPage'))
const AboutPage = lazy(() => import('./pages/public/AboutPage'))
const ContactPage = lazy(() => import('./pages/public/ContactPage'))
const BlogPage = lazy(() => import('./pages/public/BlogPage'))
const BlogPostPage = lazy(() => import('./pages/public/BlogPostPage'))
const LegalPage = lazy(() => import('./pages/public/LegalPage'))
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
        <Suspense fallback={<Loading />}>
          <Routes>
            {/* Public Routes */}
            <Route path="/" element={<HomePage />} />
            <Route path="/services" element={<ServicesPage />} />
            <Route path="/pricing" element={<PricingPage />} />
            <Route path="/about" element={<AboutPage />} />
            <Route path="/contact" element={<ContactPage />} />
            <Route path="/blog" element={<BlogPage />} />
            <Route path="/blog/:slug" element={<BlogPostPage />} />
            <Route path="/:type(terms|privacy|cookies)" element={<LegalPage />} />
            
            {/* 404 Page */}
            <Route path="*" element={<NotFound />} />
          </Routes>
        </Suspense>
      </ThemeProvider>
    </HelmetProvider>
  )
}

export default App
EOF
else
    echo "❌ src/App.tsx not found, skipping update"
fi

# Update index.html with SEO tags
if [ -f index.html ]; then
    echo "🔄 Updating index.html with SEO meta tags..."
    cat > index.html << 'EOF'
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <link rel="icon" type="image/svg+xml" href="/favicon.svg" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Coaching724 - AI-Powered Coaching Platform</title>
    <meta name="description" content="Transform your personal and professional growth with our AI-enhanced coaching platform. Get personalized guidance, insights, and support." />
    <meta name="keywords" content="coaching, AI coaching, professional development, personal growth, career coaching, leadership coaching" />
    
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website" />
    <meta property="og:url" content="https://coaching724.com/" />
    <meta property="og:title" content="Coaching724 - AI-Powered Coaching Platform" />
    <meta property="og:description" content="Transform your personal and professional growth with our AI-enhanced coaching platform. Get personalized guidance, insights, and support." />
    <meta property="og:image" content="https://coaching724.com/images/social-preview.jpg" />
    
    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image" />
    <meta property="twitter:url" content="https://coaching724.com/" />
    <meta property="twitter:title" content="Coaching724 - AI-Powered Coaching Platform" />
    <meta property="twitter:description" content="Transform your personal and professional growth with our AI-enhanced coaching platform. Get personalized guidance, insights, and support." />
    <meta property="twitter:image" content="https://coaching724.com/images/social-preview.jpg" />

    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.tsx"></script>
  </body>
</html>
EOF
else
    echo "❌ index.html not found, skipping update"
fi

# Create sample blog post data
if [ ! -f src/data/blogPosts.ts ]; then
    echo "📊 Creating sample blog post data..."
    mkdir -p src/data
    cat > src/data/blogPosts.ts << 'EOF'
import { BlogPost } from '../components/marketing/blog/BlogCard'

export const blogPosts: BlogPost[] = [
  {
    id: '1',
    slug: 'ai-coaching-revolution',
    title: 'The AI Coaching Revolution: What You Need to Know',
    excerpt: 'Artificial intelligence is transforming the coaching industry. Learn how AI is enhancing human coaching and what it means for your personal and professional development.',
    date: '2023-09-15',
    author: {
      name: 'Sarah Johnson',
      avatar: '/images/avatars/team-1.jpg',
    },
    category: 'AI & Technology',
    image: '/images/blog/blog-1.jpg',
    readTime: 5,
  },
  {
    id: '2',
    slug: 'leadership-coaching-benefits',
    title: '5 Ways Leadership Coaching Can Transform Your Management Style',
    excerpt: 'Effective leadership is crucial for organizational success. Discover how leadership coaching can help you develop the skills needed to lead with confidence and vision.',
    date: '2023-09-08',
    author: {
      name: 'Michael Chen',
      avatar: '/images/avatars/team-2.jpg',
    },
    category: 'Leadership',
    image: '/images/blog/blog-2.jpg',
    readTime: 7,
  },
  {
    id: '3',
    slug: 'self-coaching-techniques',
    title: 'Self-Coaching Techniques for Daily Improvement',
    excerpt: 'While working with a coach provides tremendous value, there are self-coaching techniques you can practice between sessions. Learn how to be your own coach on a daily basis.',
    date: '2023-08-28',
    author: {
      name: 'Priya Patel',
      avatar: '/images/avatars/team-3.jpg',
    },
    category: 'Personal Growth',
    image: '/images/blog/blog-3.jpg',
    readTime: 4,
  },
  {
    id: '4',
    slug: 'team-coaching-success',
    title: 'Team Coaching: Building High-Performance Groups',
    excerpt: 'Individual coaching has clear benefits, but team coaching can transform entire departments. Explore the principles and practices of effective team coaching.',
    date: '2023-08-15',
    author: {
      name: 'David Rodriguez',
      avatar: '/images/avatars/team-4.jpg',
    },
    category: 'Teams',
    image: '/images/blog/blog-4.jpg',
    readTime: 6,
  },
  {
    id: '5',
    slug: 'coaching-roi-measuring',
    title: 'Measuring the ROI of Coaching: Metrics That Matter',
    excerpt: 'Investing in coaching should deliver measurable results. Learn which metrics to track to demonstrate the return on investment from coaching programs.',
    date: '2023-08-05',
    author: {
      name: 'Sarah Johnson',
      avatar: '/images/avatars/team-1.jpg',
    },
    category: 'Business',
    image: '/images/blog/blog-5.jpg',
    readTime: 8,
  },
  {
    id: '6',
    slug: 'coaching-vs-therapy',
    title: 'Coaching vs. Therapy: Understanding the Differences',
    excerpt: 'While coaching and therapy both support personal growth, they serve different purposes. This article clarifies the distinctions and helps you choose the right approach.',
    date: '2023-07-25',
    author: {
      name: 'Michael Chen',
      avatar: '/images/avatars/team-2.jpg',
    },
    category: 'Wellness',
    image: '/images/blog/blog-6.jpg',
    readTime: 5,
  },
]

export default blogPosts
EOF
else
    echo "✅ Sample blog post data already exists"
fi

# Create public directory structure and placeholder files
echo "📁 Creating public directory structure and placeholder files..."
mkdir -p public/images/avatars
mkdir -p public/images/blog
mkdir -p public/images/logos
mkdir -p public/images/illustrations

# Create placeholder favicon
if [ ! -f public/favicon.svg ]; then
    cat > public/favicon.svg << 'EOF'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#17A79D">
  <path fill-rule="evenodd" d="M12 2.25c-5.385 0-9.75 4.365-9.75 9.75s4.365 9.75 9.75 9.75 9.75-4.365 9.75-9.75S17.385 2.25 12 2.25zm-2.625 6c-.54 0-.828.419-.936.634a1.96 1.96 0 00-.189.866c0 .298.059.605.189.866.108.215.395.634.936.634.54 0 .828-.419.936-.634.13-.26.189-.568.189-.866 0-.298-.059-.605-.189-.866-.108-.215-.395-.634-.936-.634zm4.314.634c.108-.215.395-.634.936-.634.54 0 .828.419.936.634.13.26.189.568.189.866 0 .298-.059.605-.189.866-.108.215-.395.634-.936.634-.54 0-.828-.419-.936-.634a1.96 1.96 0 01-.189-.866c0-.298.059-.605.189-.866zm2.023 6.828a.75.75 0 10-1.06-1.06 3.75 3.75 0 01-5.304 0 .75.75 0 00-1.06 1.06 5.25 5.25 0 007.424 0z" clip-rule="evenodd" />
</svg>
EOF
fi

# Create robots.txt
if [ ! -f public/robots.txt ]; then
    cat > public/robots.txt << 'EOF'
User-agent: *
Allow: /

Sitemap: https://coaching724.com/sitemap.xml
EOF
fi

# Create sitemap.xml
if [ ! -f public/sitemap.xml ]; then
    cat > public/sitemap.xml << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url>
    <loc>https://coaching724.com/</loc>
    <lastmod>2023-09-15</lastmod>
    <changefreq>weekly</changefreq>
    <priority>1.0</priority>
  </url>
  <url>
    <loc>https://coaching724.com/services</loc>
    <lastmod>2023-09-15</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.8</priority>
  </url>
  <url>
    <loc>https://coaching724.com/pricing</loc>
    <lastmod>2023-09-15</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.8</priority>
  </url>
  <url>
    <loc>https://coaching724.com/about</loc>
    <lastmod>2023-09-15</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.7</priority>
  </url>
  <url>
    <loc>https://coaching724.com/contact</loc>
    <lastmod>2023-09-15</lastmod>
    <changefreq>yearly</changefreq>
    <priority>0.7</priority>
  </url>
  <url>
    <loc>https://coaching724.com/blog</loc>
    <lastmod>2023-09-15</lastmod>
    <changefreq>weekly</changefreq>
    <priority>0.8</priority>
  </url>
  <url>
    <loc>https://coaching724.com/terms</loc>
    <lastmod>2023-09-15</lastmod>
    <changefreq>yearly</changefreq>
    <priority>0.3</priority>
  </url>
  <url>
    <loc>https://coaching724.com/privacy</loc>
    <lastmod>2023-09-15</lastmod>
    <changefreq>yearly</changefreq>
    <priority>0.3</priority>
  </url>
</urlset>
EOF
fi

# Create manifest.json
if [ ! -f public/manifest.json ]; then
    cat > public/manifest.json << 'EOF'
{
  "name": "Coaching724",
  "short_name": "Coaching724",
  "description": "AI-Powered Coaching Platform",
  "start_url": "/",
  "display": "standalone",
  "background_color": "#F2F2F5",
  "theme_color": "#17A79D",
  "icons": [
    {
      "src": "/images/logos/icon-192.png",
      "sizes": "192x192",
      "type": "image/png"
    },
    {
      "src": "/images/logos/icon-512.png",
      "sizes": "512x512",
      "type": "image/png"
    }
  ]
}
EOF
fi

# Update translation file to include new content
if [ ! -f public/locales/en/translation.json ]; then
    echo "📝 Creating translation file..."
    mkdir -p public/locales/en
    cat > public/locales/en/translation.json << 'EOF'
{
  "nav": {
    "home": "Home",
    "services": "Services",
    "pricing": "Pricing",
    "about": "About",
    "blog": "Blog",
    "contact": "Contact",
    "login": "Log In",
    "signup": "Sign Up"
  },
  "footer": {
    "about": "About Us",
    "careers": "Careers",
    "press": "Press",
    "contact": "Contact",
    "features": "Features",
    "pricing": "Pricing",
    "testimonials": "Testimonials",
    "faq": "FAQ",
    "blog": "Blog",
    "support": "Support",
    "documentation": "Documentation",
    "terms": "Terms",
    "privacy": "Privacy",
    "cookies": "Cookies",
    "company": "Company",
    "product": "Product",
    "resources": "Resources",
    "description": "Coaching724 combines human expertise with AI technology to provide personalized coaching for personal and professional growth.",
    "rights": "All rights reserved."
  },
  "hero": {
    "title": "AI-Powered Coaching for Personal & Professional Growth",
    "subtitle": "Unlock your potential with personalized coaching enhanced by artificial intelligence. Get insights, track progress, and achieve your goals faster than ever before.",
    "cta": "Get Started",
    "secondaryCta": "Learn More",
    "feature1": "No credit card required",
    "feature2": "Free 14-day trial"
  },
  "features": {
    "title": "Features That Make Us Special",
    "subtitle": "Our platform offers a unique combination of human expertise and AI intelligence to provide you with the best coaching experience.",
    "ai": {
      "title": "AI-Powered Coaching",
      "description": "Get insights and recommendations from our advanced AI coaching system tailored to your specific needs and goals."
    },
    "coaches": {
      "title": "Expert Coaches",
      "description": "Connect with experienced coaches for personalized guidance and support on your journey."
    },
    "analytics": {
      "title": "Comprehensive Analytics",
      "description": "Track your progress with detailed analytics and performance metrics to stay motivated."
    },
    "scheduling": {
      "title": "Smart Scheduling",
      "description": "Easily book and manage your coaching sessions with our intuitive scheduling system."
    },
    "resources": {
      "title": "Resource Library",
      "description": "Access a vast library of resources, templates, and tools to support your growth."
    },
    "communication": {
      "title": "Seamless Communication",
      "description": "Stay connected with your coach through chat, video calls, and email notifications."
    }
  },
  "testimonials": {
    "title": "What Our Clients Say",
    "subtitle": "Discover how Coaching724 has helped professionals and individuals achieve their goals and transform their lives."
  },
  "cta": {
    "title": "Ready to Transform Your Coaching Experience?",
    "subtitle": "Start your 14-day free trial today. No credit card required.",
    "button": "Get Started Now"
  },
  "contact": {
    "title": "Get in Touch",
    "subtitle": "Have questions or need more information? Our team is here to help.",
    "formTitle": "Send Us a Message",
    "infoTitle": "Contact Information",
    "successTitle": "Message Sent!",
    "successMessage": "Thank you for reaching out. We'll get back to you as soon as possible.",
    "sendAnother": "Send Another Message",
    "form": {
      "name": "Name",
      "email": "Email",
      "subject": "Subject",
      "selectSubject": "Select a subject",
      "subjects": {
        "general": "General Inquiry",
        "pricing": "Pricing Question",
        "support": "Technical Support",
        "demo": "Request a Demo",
        "feedback": "Feedback"
      },
      "message": "Message",
      "submit": "Send Message",
      "error": "There was an error submitting your message. Please try again."
    },
    "address": {
      "title": "Address"
    },
    "phone": {
      "title": "Phone"
    },
    "email": {
      "title": "Email"
    },
    "hours": {
      "title": "Business Hours",
      "monday": "Monday - Friday",
      "saturday": "Saturday",
      "sunday": "Sunday",
      "closed": "Closed"
    },
    "faq": {
      "title": "Frequently Asked Questions",
      "q1": "How quickly can I expect a response?",
      "a1": "We typically respond to all inquiries within 24 hours during business days. For urgent matters, please indicate this in your message subject.",
      "q2": "Can I schedule a demo of the platform?",
      "a2": "Yes! We offer personalized demos for individuals and organizations. Please select \"Request a Demo\" in the subject line of the contact form, and our team will reach out to schedule a time.",
      "q3": "I'm having technical issues with my account. How can I get help?",
      "a3": "For technical support, please select \"Technical Support\" in the subject line of the contact form. Alternatively, you can email support@coaching724.com directly with details about the issue you're experiencing.",
      "q4": "Do you offer partnership opportunities?",
      "a4": "We're always open to exploring partnership opportunities with organizations that share our mission. Please select \"Partnership Inquiry\" in the subject line and provide details about your organization and proposed partnership."
    }
  },
  "pricing": {
    "title": "Simple, Transparent Pricing",
    "subtitle": "Choose the plan that fits your needs. All plans include a 14-day free trial.",
    "monthly": "Monthly",
    "annual": "Annual",
    "save": "Save 25%",
    "mo": "mo",
    "yr": "yr",
    "popular": "Popular",
    "getStarted": "Get Started",
    "basic": {
      "name": "Basic",
      "description": "Perfect for individuals starting their personal growth journey.",
      "cta": "Get Started"
    },
    "professional": {
      "name": "Professional",
      "description": "Ideal for professionals looking to accelerate their career growth.",
      "cta": "Get Started"
    },
    "enterprise": {
      "name": "Enterprise",
      "description": "For organizations looking to develop their leadership team.",
      "cta": "Contact Sales",
      "question": "Need a custom solution for your organization?",
      "contact": "Contact Our Sales Team"
    },
    "features": {
      "sessions": "coaching sessions/month",
      "ai": "AI-powered insights",
      "resources": "resource library",
      "chat": "support",
      "analytics": "progress tracking",
      "custom": "Custom coaching plan",
      "group": "Group coaching sessions",
      "priority": "Priority support"
    }
  },
  "blog": {
    "title": "Coaching724 Blog",
    "subtitle": "Insights, tips, and strategies to accelerate your personal and professional growth",
    "search": {
      "placeholder": "Search articles..."
    },
    "categories": {
      "title": "Categories",
      "all": "All",
      "aiTechnology": "AI & Technology",
      "leadership": "Leadership",
      "personalGrowth": "Personal Growth",
      "teams": "Teams",
      "business": "Business",
      "wellness": "Wellness"
    },
    "popular": {
      "title": "Popular Articles"
    },
    "newsletter": {
      "title": "Subscribe to Our Newsletter",
      "description": "Get the latest articles and resources delivered to your inbox.",
      "placeholder": "Your email address",
      "button": "Subscribe"
    },
    "noResults": {
      "title": "No articles found",
      "description": "Try adjusting your search or filter to find what you're looking for.",
      "reset": "Reset Filters"
    },
    "post": {
      "tags": {
        "title": "Tags:"
      },
      "authorBio": "Sarah is the CEO and founder of Coaching724. With over 15 years of experience in executive coaching, she is passionate about helping professionals achieve their career goals and reach their full potential.",
      "share": {
        "title": "Share This Article"
      },
      "related": {
        "title": "Related Articles"
      },
      "notFound": {
        "title": "Article Not Found",
        "description": "The article you are looking for does not exist or has been removed.",
        "button": "Back to Blog"
      }
    }
  },
  "about": {
    "title": "About Coaching724",
    "subtitle": "Transforming coaching through the power of AI and human expertise",
    "mission": {
      "title": "Our Mission",
      "description1": "At Coaching724, we're on a mission to democratize access to high-quality coaching through the power of AI and human expertise.",
      "description2": "We believe that everyone deserves access to personalized guidance and support to help them achieve their goals and reach their full potential. By combining the expertise of experienced coaches with the scalability and insights of artificial intelligence, we're creating a new paradigm in coaching that is more accessible, affordable, and effective than traditional approaches.",
      "description3": "Our platform is designed to meet you where you are and guide you to where you want to be, whether you're looking to advance your career, grow your business, improve your relationships, or enhance your overall wellbeing."
    },
    "values": {
      "title": "Our Values",
      "subtitle": "The principles that guide everything we do",
      "empowerment": {
        "title": "Empowerment",
        "description": "We believe in empowering individuals to take control of their growth and development."
      },
      "innovation": {
        "title": "Innovation",
        "description": "We continuously push the boundaries of what's possible in coaching through technology and new methodologies."
      },
      "integrity": {
        "title": "Integrity",
        "description": "We maintain the highest standards of professionalism, confidentiality, and ethical coaching practices."
      },
      "impact": {
        "title": "Impact",
        "description": "We measure our success by the real-world impact our coaching has on individuals and organizations."
      }
    },
    "team": {
      "title": "Meet Our Team",
      "subtitle": "The passionate experts behind Coaching724"
    },
    "story": {
      "title": "Our Story",
      "p1": "Coaching724 was born out of a simple observation: traditional coaching, while effective, was often inaccessible to many due to cost, time constraints, and geographical limitations.",
      "p2": "Our founder, Sarah Johnson, experienced this firsthand during her 15-year career as an executive coach. While she was able to help many professionals achieve remarkable transformations, she was constantly aware of how many others could benefit from coaching but couldn't access it.",
      "p3": "In 2021, Sarah partnered with AI expert Michael Chen to explore how artificial intelligence could help scale coaching without sacrificing quality. They assembled a team of coaches, technologists, and product designers to create what would become Coaching724.",
      "p4": "The platform launched in beta in early 2022, and the results exceeded even our own expectations. Clients reported significant improvements in goal achievement, satisfaction, and overall wellbeing. By mid-2023, we had expanded our team and officially launched Coaching724 to the public.",
      "p5": "Today, we're proud to serve thousands of clients worldwide, from individual professionals to Fortune 500 companies. Our commitment to combining human expertise with AI capabilities remains at the core of everything we do."
    },
    "cta": {
      "title": "Ready to Experience Coaching724?",
      "subtitle": "Join thousands of individuals and organizations who are transforming through our coaching platform."
    }
  },
  "services": {
    "title": "Our Coaching Services",
    "subtitle": "Comprehensive coaching solutions powered by AI and delivered by expert coaches",
    "sectionTitle": "Specialized Coaching Programs",
    "sectionSubtitle": "Our coaching programs are designed to address your specific needs and help you achieve tangible results.",
    "howItWorks": {
      "title": "How Our Coaching Works",
      "subtitle": "Our structured approach ensures you get the most out of your coaching experience",
      "step1": {
        "title": "Discovery",
        "description": "Complete our AI-powered assessment to identify your strengths, challenges, and goals."
      },
      "step2": {
        "title": "Planning",
        "description": "Work with your coach to create a personalized development plan with clear milestones."
      },
      "step3": {
        "title": "Growth",
        "description": "Attend regular coaching sessions, track your progress, and adjust your plan as needed."
      }
    },
    "features": {
      "title": "The Coaching724 Advantage",
      "subtitle": "What sets our coaching services apart from traditional coaching"
    },
    "cta": {
      "title": "Ready to Start Your Coaching Journey?",
      "subtitle": "Choose the coaching program that aligns with your goals and start your transformation today.",
      "button": "View Pricing Options"
    }
  },
  "legal": {
    "lastUpdated": "Last updated",
    "terms": {
      "title": "Terms of Service",
      "description": "Please read these terms of service carefully before using Coaching724."
    },
    "privacy": {
      "title": "Privacy Policy",
      "description": "Learn how we collect, use, and protect your personal information."
    },
    "cookies": {
      "title": "Cookie Policy",
      "description": "Learn about the cookies we use on our website and how they work."
    },
    "notFound": {
      "title": "Document Not Found",
      "description": "The requested legal document was not found.",
      "message": "The requested legal document was not found",
      "suggestion": "Please check the URL and try again."
    }
  },
  "seo": {
    "defaultTitle": "Coaching724 - AI-Powered Coaching Platform",
    "defaultDescription": "Transform your personal and professional growth with our AI-enhanced coaching platform. Get personalized guidance, insights, and support.",
    "defaultKeywords": "coaching, AI coaching, professional development, personal growth, career coaching, leadership coaching"
  }
}
EOF
else
    echo "✅ English translation file already exists"
fi

# Update project status
if [ -f .project/STATUS.md ]; then
    # Update completed components
    sed -i '' '/### Completed Components:/a\\
- Public site with landing pages\
- Marketing components (Hero, Features, Testimonials, etc.)\
- SEO optimization\
- Multi-language support with i18next' .project/STATUS.md 2>/dev/null || sed -i '/### Completed Components:/a\
- Public site with landing pages\
- Marketing components (Hero, Features, Testimonials, etc.)\
- SEO optimization\
- Multi-language support with i18next' .project/STATUS.md
    
    # Update in progress
    sed -i '' 's/- Public site development/- Authentication & Client Portal/' .project/STATUS.md 2>/dev/null || sed -i 's/- Public site development/- Authentication & Client Portal/' .project/STATUS.md
fi

# Create a script to initialize placeholder images
cat > scripts/create-placeholder-images.sh << 'EOF'
#!/bin/bash
# create-placeholder-images.sh
# Creates placeholder images for the public site
# This script is optional and can be run to create sample images

set -e # Exit on error

echo "🖼️ Creating placeholder images for Coaching724..."

# Check if ImageMagick is installed
if ! command -v convert &> /dev/null; then
    echo "⚠️ ImageMagick is not installed. Please install it to create placeholder images."
    echo "You can install it with:"
    echo "  - macOS: brew install imagemagick"
    echo "  - Ubuntu/Debian: sudo apt-get install imagemagick"
    echo "  - Windows: https://imagemagick.org/script/download.php"
    exit 1
fi

# Create directory structure
mkdir -p public/images/avatars
mkdir -p public/images/blog
mkdir -p public/images/logos
mkdir -p public/images/illustrations

# Create placeholder avatar images
echo "👤 Creating avatar placeholders..."
for i in {1..4}; do
    convert -size 200x200 xc:"#$(printf '%02x%02x%02x' $((RANDOM % 100 + 100)) $((RANDOM % 100 + 100)) $((RANDOM % 100 + 100)))" \
        -fill white -gravity center -pointsize 72 -annotate 0 "A$i" \
        public/images/avatars/team-$i.jpg
done

# Create placeholder blog images
echo "📝 Creating blog post placeholders..."
for i in {1..6}; do
    convert -size 800x400 xc:"#$(printf '%02x%02x%02x' $((RANDOM % 100 + 100)) $((RANDOM % 100 + 100)) $((RANDOM % 100 + 100)))" \
        -fill white -gravity center -pointsize 36 -annotate 0 "Blog Post $i" \
        public/images/blog/blog-$i.jpg
done

# Create placeholder logos
echo "🏢 Creating logo placeholders..."
convert -size 192x192 xc:"#17A79D" \
    -fill white -gravity center -pointsize 36 -annotate 0 "C724" \
    public/images/logos/icon-192.png

convert -size 512x512 xc:"#17A79D" \
    -fill white -gravity center -pointsize 72 -annotate 0 "C724" \
    public/images/logos/icon-512.png

# Create social preview image
echo "🌐 Creating social preview image..."
convert -size 1200x630 gradient:"#17A79D-#8E44AD" \
    -fill white -gravity center -pointsize 72 -annotate 0 "Coaching724" \
    public/images/social-preview.jpg

# Create placeholder illustration
echo "🎨 Creating illustration placeholders..."
convert -size 600x400 gradient:"#17A79D-#8E44AD" \
    -fill white -gravity center -pointsize 36 -annotate 0 "Illustration" \
    public/images/about-illustration.svg

convert -size 600x400 gradient:"#8E44AD-#17A79D" \
    -fill white -gravity center -pointsize 36 -annotate 0 "Enterprise" \
    public/images/enterprise-illustration.svg

echo "✅ Placeholder images created successfully!"
echo "Note: These are for development purposes only. Replace with real images before production."

exit 0
EOF
chmod +x scripts/create-placeholder-images.sh

# Copy this script to the scripts directory if running from a different location
if [ ! -f scripts/setup/setup-public-site.sh ]; then
    mkdir -p scripts/setup
    cp "$0" scripts/setup/setup-public-site.sh 2>/dev/null || :
    chmod +x scripts/setup/setup-public-site.sh
fi

echo "✅ Public site setup complete!"
echo "🚀 Next steps:"
echo "  1. Run 'pnpm install' to install any new dependencies"
echo "  2. Run 'pnpm dev' to start the development server"
echo "  3. Optional: Run './scripts/create-placeholder-images.sh' if you have ImageMagick installed"
echo "  4. Run './scripts/setup/setup-auth.sh' to set up authentication"

exit 0
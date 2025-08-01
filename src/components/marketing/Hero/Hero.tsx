import React from 'react'
import { Link } from 'react-router-dom'
import { useTranslation } from 'react-i18next'
import Button from '../../common/Button'
import { ROUTES } from '../../../utils/constants'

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
  ctaLink,
  secondaryCtaText,
  secondaryCtaLink,
  illustration,
}) => {
  const { t } = useTranslation()

  const defaultTitle = t('hero.title', 'AI-Powered Coaching for Personal & Professional Growth')
  const defaultSubtitle = t('hero.subtitle', 'Unlock your potential with personalized coaching enhanced by artificial intelligence. Get insights, track progress, and achieve your goals faster than ever before.')
  const defaultCtaText = t('hero.cta', 'Get Started')
  const defaultSecondaryCtaText = t('hero.secondaryCta', 'Learn More')

  // Use SIGNUP instead of REGISTER, or provide default values if ROUTES is undefined
  const signupPath = ROUTES?.SIGNUP || '/signup'
  const servicesPath = ROUTES?.SERVICES || '/services'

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
              <Link to={ctaLink || signupPath}>
                <Button size="lg" leftIcon={
                  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" className="w-5 h-5">
                    <path fillRule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.857-9.809a.75.75 0 00-1.214-.882l-3.483 4.79-1.88-1.88a.75.75 0 10-1.06 1.061l2.5 2.5a.75.75 0 001.137-.089l4-5.5z" clipRule="evenodd" />
                  </svg>
                }>
                  {ctaText || defaultCtaText}
                </Button>
              </Link>
              {(secondaryCtaText || defaultSecondaryCtaText) && (
                <Link to={secondaryCtaLink || servicesPath}>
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

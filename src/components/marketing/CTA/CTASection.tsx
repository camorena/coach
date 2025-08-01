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

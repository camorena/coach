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

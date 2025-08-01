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
    <div className={`py-16 sm:py-24 ${className}`}>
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
                className={`rounded-full py-2 px-6 text-sm font-medium ${
                  !annual ? 'bg-white shadow-sm dark:bg-background-dark' : 'text-foreground/70'
                }`}
                onClick={() => setAnnual(false)}
              >
                Monthly
              </button>
              <button
                className={`ml-1 rounded-full py-2 px-6 text-sm font-medium ${
                  annual ? 'bg-white shadow-sm dark:bg-background-dark' : 'text-foreground/70'
                }`}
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
              className={`relative flex flex-col overflow-hidden rounded-2xl ${
                plan.featured
                  ? 'border-2 border-primary shadow-xl'
                  : 'border border-muted/20 shadow-md'
              }`}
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
                    <span className="text-4xl font-bold text-foreground">${plan.price}</span>
                    <span className="ml-1 text-foreground/70">/month</span>
                  </div>
                  {plan.discount && (
                    <p className="mt-1 text-sm font-medium text-primary">{plan.discount}</p>
                  )}
                </div>
                <Link
                  to={plan.ctaLink}
                  className={`mt-6 block w-full rounded-lg py-3 text-center font-medium ${
                    plan.featured
                      ? 'bg-primary text-white hover:bg-primary-hover'
                      : 'bg-foreground/10 text-foreground hover:bg-foreground/20'
                  }`}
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

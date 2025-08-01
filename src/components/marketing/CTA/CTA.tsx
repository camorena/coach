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
    <div className={`bg-gradient-to-b from-primary/10 to-background py-16 sm:py-24 ${className}`}>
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

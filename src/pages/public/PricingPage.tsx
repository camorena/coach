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

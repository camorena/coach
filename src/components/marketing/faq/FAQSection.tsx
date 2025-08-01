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

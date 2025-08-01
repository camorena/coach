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

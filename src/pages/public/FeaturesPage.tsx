import React from 'react'
import { Helmet } from 'react-helmet-async'
import MarketingLayout from '../../components/layout/MarketingLayout'
import Features from '../../components/marketing/Features'
import CTA from '../../components/marketing/CTA'

const FeaturesPage: React.FC = () => {
  return (
    <>
      <Helmet>
        <title>Features | Coaching724</title>
        <meta name="description" content="Explore the powerful features of Coaching724's AI-enhanced coaching platform." />
      </Helmet>
      
      <MarketingLayout>
        <div className="bg-gradient-to-b from-primary/5 to-background py-16 sm:py-24">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="mx-auto max-w-3xl text-center">
              <h1 className="text-4xl font-bold tracking-tight text-foreground sm:text-5xl">
                Powerful Features for Transformative Coaching
              </h1>
              <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
                Discover the comprehensive tools and technologies that make Coaching724 the premier platform for professional coaching.
              </p>
            </div>
          </div>
        </div>
        
        <Features />
        
        <div className="py-16">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="grid grid-cols-1 gap-16 lg:grid-cols-2">
              <div>
                <h2 className="text-2xl font-bold text-foreground">AI-Enhanced Coaching</h2>
                <div className="mt-6 space-y-4 text-foreground/70">
                  <p>
                    Our platform combines human expertise with cutting-edge AI technology to provide a coaching experience that's more personalized, accessible, and effective than traditional coaching alone.
                  </p>
                  <p>
                    The Coaching724 AI system works alongside human coaches to:
                  </p>
                  <ul className="ml-6 list-disc space-y-2">
                    <li>Analyze coaching sessions to identify patterns and insights</li>
                    <li>Provide personalized recommendations based on your progress</li>
                    <li>Offer continuous support between scheduled sessions</li>
                    <li>Help coaches tailor their approach to your specific needs</li>
                    <li>Track your progress and adapt strategies as you grow</li>
                  </ul>
                </div>
              </div>
              <div className="order-first lg:order-last">
                <div className="aspect-square overflow-hidden rounded-2xl bg-foreground/5">
                  <div className="h-full w-full bg-gradient-to-br from-primary/20 to-secondary/20 p-8">
                    <div className="flex h-full flex-col items-center justify-center">
                      <svg xmlns="http://www.w3.org/2000/svg" className="h-24 w-24 text-primary" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                        <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M9.75 17L9 20l-1 1h8l-1-1-.75-3M3 13h18M5 17h14a2 2 0 002-2V5a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
                      </svg>
                      <p className="mt-8 text-center font-display text-2xl font-semibold text-foreground">
                        AI that enhances human connection, not replaces it.
                      </p>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
        
        <div className="bg-foreground/5 py-16">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="mx-auto max-w-3xl text-center">
              <h2 className="text-3xl font-bold tracking-tight text-foreground">
                Seamless Technology Integration
              </h2>
              <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
                Our platform integrates with your favorite tools to make coaching fit seamlessly into your life.
              </p>
            </div>
            
            <div className="mt-16 grid grid-cols-2 gap-8 md:grid-cols-4">
              {['Google Calendar', 'Outlook', 'Zoom', 'Microsoft Teams', 'Slack', 'Notion', 'Asana', 'Salesforce'].map((tool, index) => (
                <div key={index} className="flex items-center justify-center rounded-lg bg-white p-6 shadow-sm dark:bg-background-dark/50">
                  <span className="text-lg font-medium text-foreground">{tool}</span>
                </div>
              ))}
            </div>
          </div>
        </div>
        
        <CTA />
      </MarketingLayout>
    </>
  )
}

export default FeaturesPage

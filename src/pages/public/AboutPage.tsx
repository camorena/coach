import React from 'react'
import { Helmet } from 'react-helmet-async'
import MarketingLayout from '../../components/layout/MarketingLayout'
import About from '../../components/marketing/About'
import CTA from '../../components/marketing/CTA'

const AboutPage: React.FC = () => {
  return (
    <>
      <Helmet>
        <title>About Us | Coaching724</title>
        <meta name="description" content="Learn about Coaching724's mission to transform professional coaching through AI technology." />
      </Helmet>
      
      <MarketingLayout>
        <div className="bg-gradient-to-b from-primary/5 to-background py-16 sm:py-24">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="mx-auto max-w-3xl text-center">
              <h1 className="text-4xl font-bold tracking-tight text-foreground sm:text-5xl">
                About Coaching724
              </h1>
              <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
                We're on a mission to democratize access to high-quality coaching through technology that amplifies human expertise.
              </p>
            </div>
          </div>
        </div>
        
        <About />
        <CTA />
      </MarketingLayout>
    </>
  )
}

export default AboutPage

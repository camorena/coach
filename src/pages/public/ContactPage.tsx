import React from 'react'
import { Helmet } from 'react-helmet-async'
import MarketingLayout from '../../components/layout/MarketingLayout'
import Contact from '../../components/marketing/Contact'

const ContactPage: React.FC = () => {
  return (
    <>
      <Helmet>
        <title>Contact Us | Coaching724</title>
        <meta name="description" content="Get in touch with the Coaching724 team. We're here to help with any questions about our AI-enhanced coaching platform." />
      </Helmet>
      
      <MarketingLayout>
        <div className="bg-gradient-to-b from-primary/5 to-background py-16 sm:py-24">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="mx-auto max-w-3xl text-center">
              <h1 className="text-4xl font-bold tracking-tight text-foreground sm:text-5xl">
                Contact Us
              </h1>
              <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
                Have questions about Coaching724? Our team is here to help.
              </p>
            </div>
          </div>
        </div>
        
        <Contact />
      </MarketingLayout>
    </>
  )
}

export default ContactPage

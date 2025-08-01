import React from 'react'
import { useParams } from 'react-router-dom'
import MainLayout from '../../components/layout/MainLayout'
import SEO from '../../components/marketing/seo/SEO'
import { useTranslation } from 'react-i18next'

const LegalPage: React.FC = () => {
  const { t } = useTranslation()
  const { type } = useParams<{ type: string }>()

  // Determine which legal document to show based on the route parameter
  const getLegalContent = () => {
    switch (type) {
      case 'terms':
        return {
          title: t('legal.terms.title', 'Terms of Service'),
          description: t('legal.terms.description', 'Please read these terms of service carefully before using Coaching724.'),
          updatedAt: 'August 15, 2023',
          content: (
            <div className="prose dark:prose-invert max-w-none">
              <p>
                These Terms of Service ("Terms") govern your access to and use of the Coaching724 platform and services. 
                By accessing or using our services, you agree to be bound by these Terms.
              </p>

              <h2>1. Acceptance of Terms</h2>
              <p>
                By accessing or using the Coaching724 platform, you agree to be bound by these Terms and our Privacy Policy.
                If you do not agree to these Terms, you may not access or use our services.
              </p>

              <h2>2. Changes to Terms</h2>
              <p>
                We may modify these Terms at any time. If we make changes, we will provide notice of such changes, such as by 
                sending an email, providing notice through our platform, or updating the date at the top of these Terms.
                Your continued use of our services following such notification constitutes your acceptance of the updated Terms.
              </p>

              <h2>3. Account Registration</h2>
              <p>
                To access certain features of our platform, you must register for an account. You agree to provide accurate, 
                current, and complete information during the registration process and to update such information to keep it accurate, 
                current, and complete.
              </p>

              <h2>4. Service Description</h2>
              <p>
                Coaching724 provides a platform that connects users with coaches and offers AI-enhanced coaching services.
                Our platform is designed to facilitate personal and professional development through coaching sessions,
                resources, and tools.
              </p>

              <h2>5. User Responsibilities</h2>
              <p>
                You are responsible for:
              </p>
              <ul>
                <li>Maintaining the confidentiality of your account credentials</li>
                <li>All activities that occur under your account</li>
                <li>Ensuring that your use of the platform complies with all applicable laws and regulations</li>
                <li>Providing accurate and truthful information in your interactions with coaches and the platform</li>
              </ul>

              {/* Add more sections as needed */}
            </div>
          ),
        }
      case 'privacy':
        return {
          title: t('legal.privacy.title', 'Privacy Policy'),
          description: t('legal.privacy.description', 'Learn how we collect, use, and protect your personal information.'),
          updatedAt: 'August 15, 2023',
          content: (
            <div className="prose dark:prose-invert max-w-none">
              <p>
                At Coaching724, we take your privacy seriously. This Privacy Policy explains how we collect, use, disclose, 
                and safeguard your information when you use our platform and services.
              </p>

              <h2>1. Information We Collect</h2>
              <p>
                We collect several types of information from and about users of our platform, including:
              </p>
              <ul>
                <li>Personal information such as name, email address, and payment information</li>
                <li>Profile information that you provide for your user profile</li>
                <li>Usage data about how you interact with our platform</li>
                <li>Communication data between you and coaches or our support team</li>
                <li>Content you share through the platform</li>
              </ul>

              <h2>2. How We Use Your Information</h2>
              <p>
                We use the information we collect to:
              </p>
              <ul>
                <li>Provide, maintain, and improve our platform and services</li>
                <li>Process transactions and send related information</li>
                <li>Send administrative messages, such as confirmations, updates, and security alerts</li>
                <li>Respond to your comments, questions, and requests</li>
                <li>Personalize your experience and provide content and features relevant to your interests</li>
                <li>Monitor and analyze trends, usage, and activities in connection with our platform</li>
                <li>Detect, prevent, and address technical issues and fraudulent activities</li>
              </ul>

              {/* Add more sections as needed */}
            </div>
          ),
        }
      case 'cookies':
        return {
          title: t('legal.cookies.title', 'Cookie Policy'),
          description: t('legal.cookies.description', 'Learn about the cookies we use on our website and how they work.'),
          updatedAt: 'August 15, 2023',
          content: (
            <div className="prose dark:prose-invert max-w-none">
              <p>
                This Cookie Policy explains how Coaching724 uses cookies and similar technologies to recognize you when 
                you visit our platform. It explains what these technologies are and why we use them, as well as your rights 
                to control our use of them.
              </p>

              <h2>1. What Are Cookies?</h2>
              <p>
                Cookies are small data files that are placed on your computer or mobile device when you visit a website.
                Cookies are widely used by website owners to make their websites work, or to work more efficiently, 
                as well as to provide reporting information.
              </p>

              <h2>2. Why Do We Use Cookies?</h2>
              <p>
                We use cookies for several reasons:
              </p>
              <ul>
                <li>Essential cookies: These are necessary for the platform to function properly</li>
                <li>Preferences cookies: These remember your settings and preferences</li>
                <li>Analytics cookies: These help us understand how visitors interact with our platform</li>
                <li>Marketing cookies: These track your activity to help us deliver relevant advertising</li>
              </ul>

              {/* Add more sections as needed */}
            </div>
          ),
        }
      default:
        return {
          title: t('legal.notFound.title', 'Document Not Found'),
          description: t('legal.notFound.description', 'The requested legal document was not found.'),
          updatedAt: '',
          content: (
            <div className="text-center py-12">
              <div className="text-muted mb-4">
                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={1.5} stroke="currentColor" className="w-12 h-12 mx-auto">
                  <path strokeLinecap="round" strokeLinejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m2.25 0H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z" />
                </svg>
              </div>
              <h3 className="text-xl font-bold mb-2">
                {t('legal.notFound.message', 'The requested legal document was not found')}
              </h3>
              <p className="text-muted">
                {t('legal.notFound.suggestion', 'Please check the URL and try again.')}
              </p>
            </div>
          ),
        }
    }
  }

  const legalContent = getLegalContent()

  return (
    <MainLayout>
      <SEO 
        title={legalContent.title}
        description={legalContent.description}
      />
      
      {/* Header */}
      <section className="py-16 bg-gradient-primary text-white">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto text-center">
            <h1 className="text-4xl md:text-5xl font-bold mb-6">
              {legalContent.title}
            </h1>
            <p className="text-xl text-white/80">
              {legalContent.description}
            </p>
            {legalContent.updatedAt && (
              <p className="mt-4 text-white/60">
                {t('legal.lastUpdated', 'Last updated')}: {legalContent.updatedAt}
              </p>
            )}
          </div>
        </div>
      </section>

      {/* Content */}
      <section className="py-16">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-4xl mx-auto">
            {legalContent.content}
          </div>
        </div>
      </section>
    </MainLayout>
  )
}

export default LegalPage

import React from 'react'
import { Link } from 'react-router-dom'
import { useTranslation } from 'react-i18next'

export interface FooterProps {
  className?: string
}

const Footer: React.FC<FooterProps> = ({ className = '' }) => {
  const { t } = useTranslation()
  const currentYear = new Date().getFullYear()

  // Translated strings
  const aboutText = t('footer.about', 'About')
  const careersText = t('footer.careers', 'Careers')
  const pressText = t('footer.press', 'Press')
  const contactText = t('footer.contact', 'Contact')
  const featuresText = t('footer.features', 'Features')
  const pricingText = t('footer.pricing', 'Pricing')
  const testimonialsText = t('footer.testimonials', 'Testimonials')
  const faqText = t('footer.faq', 'FAQ')
  const blogText = t('footer.blog', 'Blog')
  const supportText = t('footer.support', 'Support')
  const docsText = t('footer.documentation', 'Documentation')
  const termsText = t('footer.terms', 'Terms')
  const privacyText = t('footer.privacy', 'Privacy')
  const cookiesText = t('footer.cookies', 'Cookies')
  const descriptionText = t(
    'footer.description',
    'Coaching724 combines human expertise with AI technology to provide personalized coaching for personal and professional growth.'
  )
  const companyText = t('footer.company', 'Company')
  const productText = t('footer.product', 'Product')
  const resourcesText = t('footer.resources', 'Resources')
  const rightsText = t('footer.rights', 'All rights reserved.')

  const footerLinks: {
    company: Array<{ name: string; path: string }>
    product: Array<{ name: string; path: string }>
    resources: Array<{ name: string; path: string }>
    socials: Array<{ name: string; path: string }>
  } = {
    company: [
      { name: aboutText, path: '/about' },
      { name: careersText, path: '/careers' },
      { name: pressText, path: '/press' },
      { name: contactText, path: '/contact' },
    ],
    product: [
      { name: featuresText, path: '/features' },
      { name: pricingText, path: '/pricing' },
      { name: testimonialsText, path: '/testimonials' },
      { name: faqText, path: '/faq' },
    ],
    resources: [
      { name: blogText, path: '/blog' },
      { name: supportText, path: '/support' },
      { name: docsText, path: '/docs' },
      { name: termsText, path: '/terms' },
      { name: privacyText, path: '/privacy' },
    ],
    socials: [
      { name: 'Twitter', path: 'https://twitter.com' },
      { name: 'LinkedIn', path: 'https://linkedin.com' },
      { name: 'Instagram', path: 'https://instagram.com' },
      { name: 'Facebook', path: 'https://facebook.com' },
    ],
  }

  return (
    <footer
      className={`bg-white dark:bg-background-dark border-t border-muted/10 py-12 ${className}`}
    >
      <div className="container mx-auto px-4 md:px-6">
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-5 gap-8">
          {/* Logo & Description */}
          <div className="lg:col-span-2">
            <Link to="/" className="flex items-center gap-2 mb-4">
              <div className="text-primary">
                {/* SVG Logo */}
                <svg
                  xmlns="http://www.w3.org/2000/svg"
                  viewBox="0 0 24 24"
                  fill="currentColor"
                  className="w-8 h-8"
                >
                  <path
                    fillRule="evenodd"
                    d="M12 2.25c-5.385 0-9.75 4.365-9.75 9.75s4.365 9.75 9.75 9.75 9.75-4.365 9.75-9.75S17.385 2.25 12 2.25zm-2.625 6c-.54 0-.828.419-.936.634a1.96 1.96 0 00-.189.866c0 .298.059.605.189.866.108.215.395.634.936.634.54 0 .828-.419.936-.634.13-.26.189-.568.189-.866 0-.298-.059-.605-.189-.866-.108-.215-.395-.634-.936-.634zm4.314.634c.108-.215.395-.634.936-.634.54 0 .828.419.936.634.13.26.189.568.189.866 0 .298-.059.605-.189.866-.108.215-.395.634-.936.634-.54 0-.828-.419-.936-.634a1.96 1.96 0 01-.189-.866c0-.298.059-.605.189-.866zm2.023 6.828a.75.75 0 10-1.06-1.06 3.75 3.75 0 01-5.304 0 .75.75 0 00-1.06 1.06 5.25 5.25 0 007.424 0z"
                    clipRule="evenodd"
                  />
                </svg>
              </div>
              <span className="text-foreground dark:text-foreground-dark font-display font-bold text-xl">
                Coaching724
              </span>
            </Link>
            <p className="text-muted max-w-md mb-4">{descriptionText}</p>
            <div className="flex space-x-4">
              {footerLinks.socials.map(social => (
                <a
                  key={social.name}
                  href={social.path}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="text-muted hover:text-primary transition-colors"
                  aria-label={social.name}
                >
                  {/* You might swap in real social icons here */}
                  <svg
                    xmlns="http://www.w3.org/2000/svg"
                    fill="none"
                    viewBox="0 0 24 24"
                    strokeWidth={1.5}
                    stroke="currentColor"
                    className="w-5 h-5"
                  >
                    <path
                      strokeLinecap="round"
                      strokeLinejoin="round"
                      d="M13.19 8.688a4.5 4.5 0 011.242 7.244l-4.5 4.5a4.5 4.5 0 01-6.364-6.364l1.757-1.757m13.35-.622l1.757-1.757a4.5 4.5 0 00-6.364-6.364l-4.5 4.5a4.5 4.5 0 001.242 7.244"
                    />
                  </svg>
                </a>
              ))}
            </div>
          </div>

          {/* Company Links */}
          <div>
            <h3 className="font-semibold text-foreground dark:text-foreground-dark mb-4">
              {companyText}
            </h3>
            <ul className="space-y-2">
              {footerLinks.company.map(link => (
                <li key={link.path}>
                  <Link
                    to={link.path}
                    className="text-muted hover:text-primary transition-colors"
                  >
                    {link.name}
                  </Link>
                </li>
              ))}
            </ul>
          </div>

          {/* Product Links */}
          <div>
            <h3 className="font-semibold text-foreground dark:text-foreground-dark mb-4">
              {productText}
            </h3>
            <ul className="space-y-2">
              {footerLinks.product.map(link => (
                <li key={link.path}>
                  <Link
                    to={link.path}
                    className="text-muted hover:text-primary transition-colors"
                  >
                    {link.name}
                  </Link>
                </li>
              ))}
            </ul>
          </div>

          {/* Resources Links */}
          <div>
            <h3 className="font-semibold text-foreground dark:text-foreground-dark mb-4">
              {resourcesText}
            </h3>
            <ul className="space-y-2">
              {footerLinks.resources.map(link => (
                <li key={link.path}>
                  <Link
                    to={link.path}
                    className="text-muted hover:text-primary transition-colors"
                  >
                    {link.name}
                  </Link>
                </li>
              ))}
            </ul>
          </div>
        </div>

        {/* Copyright & Policies */}
        <div className="mt-12 pt-8 border-t border-muted/10 flex flex-col md:flex-row justify-between items-center">
          <p className="text-muted text-sm mb-4 md:mb-0">
            &copy; {currentYear} Coaching724. {rightsText}
          </p>
          <div className="flex space-x-4 text-sm text-muted">
            <Link to="/terms" className="hover:text-primary transition-colors">
              {termsText}
            </Link>
            <Link
              to="/privacy"
              className="hover:text-primary transition-colors"
            >
              {privacyText}
            </Link>
            <Link
              to="/cookies"
              className="hover:text-primary transition-colors"
            >
              {cookiesText}
            </Link>
          </div>
        </div>
      </div>
    </footer>
  )
}

export default Footer

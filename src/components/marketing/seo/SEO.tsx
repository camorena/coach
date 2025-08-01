import React from 'react'
import { Helmet } from 'react-helmet-async'
import { useTranslation } from 'react-i18next'

export interface SEOProps {
  title?: string
  description?: string
  keywords?: string
  image?: string
  url?: string
  type?: 'website' | 'article'
  publishedTime?: string
  modifiedTime?: string
  author?: string
  twitterHandle?: string
  schemaType?: 'Organization' | 'LocalBusiness' | 'Person' | 'Product' | 'Service' | 'WebPage'
  noIndex?: boolean
}

export const SEO: React.FC<SEOProps> = ({
  title,
  description,
  keywords,
  image,
  url,
  type = 'website',
  publishedTime,
  modifiedTime,
  author,
  twitterHandle = '@coaching724',
  schemaType = 'WebPage',
  noIndex = false,
}) => {
  const { t } = useTranslation()
  
  const defaultTitle = t('seo.defaultTitle', 'Coaching724 - AI-Powered Coaching Platform')
  const defaultDescription = t('seo.defaultDescription', 'Transform your personal and professional growth with our AI-enhanced coaching platform. Get personalized guidance, insights, and support.')
  const defaultKeywords = t('seo.defaultKeywords', 'coaching, AI coaching, professional development, personal growth, career coaching, leadership coaching')
  const defaultImage = '/images/coaching724-social.jpg'
  const defaultUrl = 'https://coaching724.com'

  const siteTitle = title ? `${title} | Coaching724` : defaultTitle
  const metaDescription = description || defaultDescription
  const metaKeywords = keywords || defaultKeywords
  const metaImage = image || defaultImage
  const metaUrl = url || defaultUrl

  // Prepare schema data
  const schemaData = {
    '@context': 'https://schema.org',
    '@type': schemaType,
  }

  if (schemaType === 'Organization') {
    Object.assign(schemaData, {
      name: 'Coaching724',
      url: 'https://coaching724.com',
      logo: 'https://coaching724.com/images/logo.png',
      sameAs: [
        'https://twitter.com/coaching724',
        'https://facebook.com/coaching724',
        'https://linkedin.com/company/coaching724',
      ],
      contactPoint: {
        '@type': 'ContactPoint',
        telephone: '+1-555-123-4567',
        contactType: 'customer service',
        email: 'info@coaching724.com',
      },
    })
  } else if (schemaType === 'WebPage') {
    Object.assign(schemaData, {
      name: siteTitle,
      description: metaDescription,
      url: metaUrl,
    })
  }

  return (
    <Helmet>
      {/* Basic Meta Tags */}
      <title>{siteTitle}</title>
      <meta name="description" content={metaDescription} />
      {keywords && <meta name="keywords" content={metaKeywords} />}

      {/* Canonical URL */}
      <link rel="canonical" href={metaUrl} />

      {/* Open Graph Meta Tags */}
      <meta property="og:title" content={siteTitle} />
      <meta property="og:description" content={metaDescription} />
      <meta property="og:image" content={metaImage} />
      <meta property="og:url" content={metaUrl} />
      <meta property="og:type" content={type} />
      <meta property="og:site_name" content="Coaching724" />

      {/* Twitter Meta Tags */}
      <meta name="twitter:card" content="summary_large_image" />
      <meta name="twitter:site" content={twitterHandle} />
      <meta name="twitter:title" content={siteTitle} />
      <meta name="twitter:description" content={metaDescription} />
      <meta name="twitter:image" content={metaImage} />

      {/* Article Specific Meta Tags */}
      {type === 'article' && publishedTime && <meta property="article:published_time" content={publishedTime} />}
      {type === 'article' && modifiedTime && <meta property="article:modified_time" content={modifiedTime} />}
      {type === 'article' && author && <meta property="article:author" content={author} />}

      {/* Robots */}
      {noIndex ? (
        <meta name="robots" content="noindex, nofollow" />
      ) : (
        <meta name="robots" content="index, follow" />
      )}

      {/* Schema.org JSON-LD */}
      <script type="application/ld+json">{JSON.stringify(schemaData)}</script>
    </Helmet>
  )
}

export default SEO

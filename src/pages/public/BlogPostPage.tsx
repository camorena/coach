import React from 'react'
import { useParams, Link } from 'react-router-dom'
import MainLayout from '../../components/layout/MainLayout'
import SEO from '../../components/marketing/seo/SEO'
import Card from '../../components/common/Card'
import { BlogCard, BlogPost } from '../../components/marketing/blog/BlogCard'
import { useTranslation } from 'react-i18next'

const BlogPostPage: React.FC = () => {
  const { t } = useTranslation()
  const { slug } = useParams<{ slug: string }>()

  // Mock blog posts data (same as in BlogPage)
  const blogPosts: BlogPost[] = [
    {
      id: '1',
      slug: 'ai-coaching-revolution',
      title: 'The AI Coaching Revolution: What You Need to Know',
      excerpt: 'Artificial intelligence is transforming the coaching industry. Learn how AI is enhancing human coaching and what it means for your personal and professional development.',
      date: '2023-09-15',
      author: {
        name: 'Sarah Johnson',
        avatar: '/images/avatars/team-1.jpg',
      },
      category: 'AI & Technology',
      image: '/images/blog/blog-1.jpg',
      readTime: 5,
    },
    {
      id: '2',
      slug: 'leadership-coaching-benefits',
      title: '5 Ways Leadership Coaching Can Transform Your Management Style',
      excerpt: 'Effective leadership is crucial for organizational success. Discover how leadership coaching can help you develop the skills needed to lead with confidence and vision.',
      date: '2023-09-08',
      author: {
        name: 'Michael Chen',
        avatar: '/images/avatars/team-2.jpg',
      },
      category: 'Leadership',
      image: '/images/blog/blog-2.jpg',
      readTime: 7,
    },
    {
      id: '3',
      slug: 'self-coaching-techniques',
      title: 'Self-Coaching Techniques for Daily Improvement',
      excerpt: 'While working with a coach provides tremendous value, there are self-coaching techniques you can practice between sessions. Learn how to be your own coach on a daily basis.',
      date: '2023-08-28',
      author: {
        name: 'Priya Patel',
        avatar: '/images/avatars/team-3.jpg',
      },
      category: 'Personal Growth',
      image: '/images/blog/blog-3.jpg',
      readTime: 4,
    },
    {
      id: '4',
      slug: 'team-coaching-success',
      title: 'Team Coaching: Building High-Performance Groups',
      excerpt: 'Individual coaching has clear benefits, but team coaching can transform entire departments. Explore the principles and practices of effective team coaching.',
      date: '2023-08-15',
      author: {
        name: 'David Rodriguez',
        avatar: '/images/avatars/team-4.jpg',
      },
      category: 'Teams',
      image: '/images/blog/blog-4.jpg',
      readTime: 6,
    },
    {
      id: '5',
      slug: 'coaching-roi-measuring',
      title: 'Measuring the ROI of Coaching: Metrics That Matter',
      excerpt: 'Investing in coaching should deliver measurable results. Learn which metrics to track to demonstrate the return on investment from coaching programs.',
      date: '2023-08-05',
      author: {
        name: 'Sarah Johnson',
        avatar: '/images/avatars/team-1.jpg',
      },
      category: 'Business',
      image: '/images/blog/blog-5.jpg',
      readTime: 8,
    },
    {
      id: '6',
      slug: 'coaching-vs-therapy',
      title: 'Coaching vs. Therapy: Understanding the Differences',
      excerpt: 'While coaching and therapy both support personal growth, they serve different purposes. This article clarifies the distinctions and helps you choose the right approach.',
      date: '2023-07-25',
      author: {
        name: 'Michael Chen',
        avatar: '/images/avatars/team-2.jpg',
      },
      category: 'Wellness',
      image: '/images/blog/blog-6.jpg',
      readTime: 5,
    },
  ]

  // Find the current post
  const post = blogPosts.find((post) => post.slug === slug)

  // If post not found, show error
  if (!post) {
    return (
      <MainLayout>
        <div className="container mx-auto px-4 md:px-6 py-16">
          <div className="max-w-3xl mx-auto text-center">
            <h1 className="text-4xl font-bold mb-4">{t('blog.post.notFound.title', 'Article Not Found')}</h1>
            <p className="text-xl text-muted mb-8">{t('blog.post.notFound.description', 'The article you are looking for does not exist or has been removed.')}</p>
            <Link to="/blog" className="btn-primary">
              {t('blog.post.notFound.button', 'Back to Blog')}
            </Link>
          </div>
        </div>
      </MainLayout>
    )
  }

  // Format date
  const formatDate = (dateString: string) => {
    const date = new Date(dateString)
    return new Intl.DateTimeFormat('en-US', {
      year: 'numeric',
      month: 'long',
      day: 'numeric',
    }).format(date)
  }

  // Get related posts (excluding current post)
  const relatedPosts = blogPosts
    .filter((p) => p.id !== post.id && p.category === post.category)
    .slice(0, 3)

  return (
    <MainLayout>
      <SEO 
        title={post.title}
        description={post.excerpt}
        image={post.image}
        type="article"
        publishedTime={post.date}
        author={post.author.name}
      />
      
      {/* Header */}
      <section className="py-16 bg-gradient-primary text-white">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto text-center">
            <div className="mb-4">
              <span className="inline-block bg-white/20 text-white rounded-full px-3 py-1 text-sm font-medium">
                {post.category}
              </span>
            </div>
            <h1 className="text-4xl md:text-5xl font-bold mb-6">
              {post.title}
            </h1>
            <div className="flex items-center justify-center mb-4">
              {post.author.avatar ? (
                <img
                  src={post.author.avatar}
                  alt={post.author.name}
                  className="w-10 h-10 rounded-full mr-3 object-cover"
                />
              ) : (
                <div className="w-10 h-10 rounded-full bg-white/20 flex items-center justify-center text-white mr-3">
                  {post.author.name.charAt(0)}
                </div>
              )}
              <div className="text-white/80">
                <div className="font-medium">{post.author.name}</div>
                <div className="text-sm">
                  {formatDate(post.date)} • {post.readTime} min read
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Featured Image */}
      {post.image && (
        <div className="container mx-auto px-4 md:px-6 -mt-8">
          <div className="max-w-4xl mx-auto">
            <div className="rounded-xl overflow-hidden shadow-xl">
              <img
                src={post.image}
                alt={post.title}
                className="w-full h-auto object-cover"
              />
            </div>
          </div>
        </div>
      )}

      {/* Article Content */}
      <section className="py-16">
        <div className="container mx-auto px-4 md:px-6">
          <div className="max-w-3xl mx-auto">
            {/* This would be the actual blog content */}
            <div className="prose dark:prose-invert max-w-none">
              <p className="lead">
                {post.excerpt}
              </p>

              <p>
                Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl. Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl.
              </p>

              <h2>Understanding the AI Coaching Landscape</h2>
              
              <p>
                Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl. Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl.
              </p>

              <blockquote>
                "The combination of human expertise and AI capabilities creates a coaching experience that is greater than the sum of its parts."
              </blockquote>

              <p>
                Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl.
              </p>

              <h2>Key Benefits of AI-Enhanced Coaching</h2>

              <ul>
                <li>Personalized guidance based on your unique data patterns</li>
                <li>Real-time feedback and support when you need it most</li>
                <li>Comprehensive tracking of progress and milestones</li>
                <li>Data-driven insights that complement human intuition</li>
                <li>Scalable support that grows with your needs</li>
              </ul>

              <p>
                Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl. Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl.
              </p>

              <h2>The Future of AI Coaching</h2>

              <p>
                Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl. Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl.
              </p>

              <p>
                Sed euismod, nisl vel ultricies lacinia, nisl nisl aliquam nisl, eu aliquam nisl nisl sit amet nisl.
              </p>
            </div>

            {/* Tags */}
            <div className="mt-12 border-t border-muted/10 pt-6">
              <div className="flex flex-wrap gap-2">
                <span className="text-sm text-muted mr-2">{t('blog.post.tags.title', 'Tags:')}</span>
                <span className="px-3 py-1 rounded-full text-xs bg-primary/10 text-primary">AI</span>
                <span className="px-3 py-1 rounded-full text-xs bg-primary/10 text-primary">Coaching</span>
                <span className="px-3 py-1 rounded-full text-xs bg-primary/10 text-primary">Technology</span>
                <span className="px-3 py-1 rounded-full text-xs bg-primary/10 text-primary">Personal Development</span>
              </div>
            </div>

            {/* Author Bio */}
            <div className="mt-12">
              <Card>
                <div className="flex flex-col md:flex-row md:items-center">
                  <div className="md:mr-6 mb-4 md:mb-0">
                    {post.author.avatar ? (
                      <img
                        src={post.author.avatar}
                        alt={post.author.name}
                        className="w-20 h-20 rounded-full object-cover"
                      />
                    ) : (
                      <div className="w-20 h-20 rounded-full bg-primary/10 flex items-center justify-center text-primary">
                        {post.author.name.charAt(0)}
                      </div>
                    )}
                  </div>
                  <div>
                    <h3 className="text-xl font-bold mb-2">{post.author.name}</h3>
                    <p className="text-muted mb-3">
                      {t('blog.post.authorBio', 'Sarah is the CEO and founder of Coaching724. With over 15 years of experience in executive coaching, she is passionate about helping professionals achieve their career goals and reach their full potential.')}
                    </p>
                    <div className="flex space-x-3">
                      <a href="#" className="text-muted hover:text-primary transition-colors">
                        <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
                          <path d="M24 4.557c-.883.392-1.832.656-2.828.775 1.017-.609 1.798-1.574 2.165-2.724-.951.564-2.005.974-3.127 1.195-.897-.957-2.178-1.555-3.594-1.555-3.179 0-5.515 2.966-4.797 6.045-4.091-.205-7.719-2.165-10.148-5.144-1.29 2.213-.669 5.108 1.523 6.574-.806-.026-1.566-.247-2.229-.616-.054 2.281 1.581 4.415 3.949 4.89-.693.188-1.452.232-2.224.084.626 1.956 2.444 3.379 4.6 3.419-2.07 1.623-4.678 2.348-7.29 2.04 2.179 1.397 4.768 2.212 7.548 2.212 9.142 0 14.307-7.721 13.995-14.646.962-.695 1.797-1.562 2.457-2.549z" />
                        </svg>
                      </a>
                      <a href="#" className="text-muted hover:text-primary transition-colors">
                        <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
                          <path d="M19 0h-14c-2.761 0-5 2.239-5 5v14c0 2.761 2.239 5 5 5h14c2.762 0 5-2.239 5-5v-14c0-2.761-2.238-5-5-5zm-11 19h-3v-11h3v11zm-1.5-12.268c-.966 0-1.75-.79-1.75-1.764s.784-1.764 1.75-1.764 1.75.79 1.75 1.764-.783 1.764-1.75 1.764zm13.5 12.268h-3v-5.604c0-3.368-4-3.113-4 0v5.604h-3v-11h3v1.765c1.396-2.586 7-2.777 7 2.476v6.759z" />
                        </svg>
                      </a>
                    </div>
                  </div>
                </div>
              </Card>
            </div>

            {/* Share Buttons */}
            <div className="mt-12">
              <h3 className="text-lg font-bold mb-4">{t('blog.post.share.title', 'Share This Article')}</h3>
              <div className="flex space-x-3">
                <a href="#" className="bg-[#1DA1F2] text-white p-3 rounded-full">
                  <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
                    <path d="M24 4.557c-.883.392-1.832.656-2.828.775 1.017-.609 1.798-1.574 2.165-2.724-.951.564-2.005.974-3.127 1.195-.897-.957-2.178-1.555-3.594-1.555-3.179 0-5.515 2.966-4.797 6.045-4.091-.205-7.719-2.165-10.148-5.144-1.29 2.213-.669 5.108 1.523 6.574-.806-.026-1.566-.247-2.229-.616-.054 2.281 1.581 4.415 3.949 4.89-.693.188-1.452.232-2.224.084.626 1.956 2.444 3.379 4.6 3.419-2.07 1.623-4.678 2.348-7.29 2.04 2.179 1.397 4.768 2.212 7.548 2.212 9.142 0 14.307-7.721 13.995-14.646.962-.695 1.797-1.562 2.457-2.549z" />
                  </svg>
                </a>
                <a href="#" className="bg-[#4267B2] text-white p-3 rounded-full">
                  <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
                    <path d="M9 8h-3v4h3v12h5v-12h3.642l.358-4h-4v-1.667c0-.955.192-1.333 1.115-1.333h2.885v-5h-3.808c-3.596 0-5.192 1.583-5.192 4.615v3.385z" />
                  </svg>
                </a>
                <a href="#" className="bg-[#0077B5] text-white p-3 rounded-full">
                  <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
                    <path d="M19 0h-14c-2.761 0-5 2.239-5 5v14c0 2.761 2.239 5 5 5h14c2.762 0 5-2.239 5-5v-14c0-2.761-2.238-5-5-5zm-11 19h-3v-11h3v11zm-1.5-12.268c-.966 0-1.75-.79-1.75-1.764s.784-1.764 1.75-1.764 1.75.79 1.75 1.764-.783 1.764-1.75 1.764zm13.5 12.268h-3v-5.604c0-3.368-4-3.113-4 0v5.604h-3v-11h3v1.765c1.396-2.586 7-2.777 7 2.476v6.759z" />
                  </svg>
                </a>
                <a href="#" className="bg-muted/10 text-muted p-3 rounded-full">
                  <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M8 16H6a2 2 0 01-2-2V6a2 2 0 012-2h8a2 2 0 012 2v2m-6 12h8a2 2 0 002-2v-8a2 2 0 00-2-2h-8a2 2 0 00-2 2v8a2 2 0 002 2z" />
                  </svg>
                </a>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Related Articles */}
      {relatedPosts.length > 0 && (
        <section className="py-16 bg-muted/5 dark:bg-muted/10">
          <div className="container mx-auto px-4 md:px-6">
            <h2 className="text-3xl font-bold mb-8 text-center">
              {t('blog.post.related.title', 'Related Articles')}
            </h2>
            <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
              {relatedPosts.map((relatedPost) => (
                <BlogCard key={relatedPost.id} post={relatedPost} />
              ))}
            </div>
          </div>
        </section>
      )}
    </MainLayout>
  )
}

export default BlogPostPage

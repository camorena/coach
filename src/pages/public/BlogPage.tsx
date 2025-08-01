import React from 'react'
import { Helmet } from 'react-helmet-async'
import MarketingLayout from '../../components/layout/MarketingLayout'
import BlogPost from '../../components/marketing/BlogPost'

const BlogPage: React.FC = () => {
  // Sample blog posts data
  const blogPosts = [
    {
      title: 'How AI is Transforming the Coaching Industry',
      excerpt: 'Explore the ways artificial intelligence is enhancing traditional coaching methodologies and creating more personalized experiences.',
      date: 'May 15, 2023',
      author: {
        name: 'Alexandra Chen',
        avatar: '',
      },
      category: 'AI & Coaching',
      slug: 'how-ai-is-transforming-coaching-industry',
      image: 'https://images.unsplash.com/photo-1531482615713-2afd69097998?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1470&q=80',
      featured: true,
    },
    {
      title: '5 Key Skills Every Modern Leader Needs to Develop',
      excerpt: 'In today's rapidly changing business landscape, leaders need to cultivate these essential skills to stay ahead.',
      date: 'April 28, 2023',
      author: {
        name: 'Marcus Johnson',
        avatar: '',
      },
      category: 'Leadership',
      slug: '5-key-skills-modern-leaders-need',
      image: 'https://images.unsplash.com/photo-1552664730-d307ca884978?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1470&q=80',
    },
    {
      title: 'The Science Behind Effective Goal Setting',
      excerpt: 'Learn the psychological principles that make some goals more achievable than others and how to apply them to your own objectives.',
      date: 'April 12, 2023',
      author: {
        name: 'Sophia Rodriguez',
        avatar: '',
      },
      category: 'Personal Growth',
      slug: 'science-behind-effective-goal-setting',
      image: 'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1470&q=80',
    },
    {
      title: 'Balancing Work and Personal Growth: A Coach's Perspective',
      excerpt: 'Professional coaches share their insights on how to maintain a healthy balance between career ambitions and personal development.',
      date: 'March 30, 2023',
      author: {
        name: 'David Chen',
        avatar: '',
      },
      category: 'Work-Life Balance',
      slug: 'balancing-work-personal-growth',
      image: 'https://images.unsplash.com/photo-1471107340929-a87cd0f5b5f3?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1473&q=80',
    },
    {
      title: 'Client Success Story: From Burnout to Breakthrough',
      excerpt: 'Read how one executive used coaching to overcome burnout and rediscover purpose in their career and personal life.',
      date: 'March 15, 2023',
      author: {
        name: 'Priya Patel',
        avatar: '',
      },
      category: 'Success Stories',
      slug: 'client-success-burnout-breakthrough',
      image: 'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1471&q=80',
    },
    {
      title: 'The Role of Emotional Intelligence in Leadership',
      excerpt: 'Discover why emotional intelligence has become a critical factor in leadership effectiveness and how to develop it.',
      date: 'February 28, 2023',
      author: {
        name: 'Alexandra Chen',
        avatar: '',
      },
      category: 'Leadership',
      slug: 'emotional-intelligence-leadership',
      image: 'https://images.unsplash.com/photo-1521791136064-7986c2920216?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1469&q=80',
    },
  ]

  // Categories for filtering
  const categories = ['All', 'Leadership', 'Personal Growth', 'AI & Coaching', 'Work-Life Balance', 'Success Stories']

  return (
    <>
      <Helmet>
        <title>Blog | Coaching724</title>
        <meta name="description" content="Insights, tips, and stories from the world of professional coaching and personal development." />
      </Helmet>
      
      <MarketingLayout>
        <div className="bg-gradient-to-b from-primary/5 to-background py-16 sm:py-24">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="mx-auto max-w-3xl text-center">
              <h1 className="text-4xl font-bold tracking-tight text-foreground sm:text-5xl">
                Coaching Insights
              </h1>
              <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
                Articles, guides, and success stories from our coaches and AI research team.
              </p>
            </div>
          </div>
        </div>
        
        <div className="py-16">
          <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div className="mb-12 flex flex-wrap items-center justify-center gap-3">
              {categories.map((category, index) => (
                <button
                  key={index}
                  className={`rounded-full px-4 py-2 text-sm font-medium ${
                    index === 0
                      ? 'bg-primary text-white'
                      : 'bg-foreground/5 text-foreground/70 hover:bg-foreground/10'
                  }`}
                >
                  {category}
                </button>
              ))}
            </div>
            
            <div className="grid grid-cols-1 gap-8 sm:grid-cols-2 lg:grid-cols-3">
              {blogPosts.map((post, index) => (
                <BlogPost
                  key={index}
                  {...post}
                  className={index === 0 ? 'sm:col-span-2' : ''}
                  featured={index === 0}
                />
              ))}
            </div>
            
            <div className="mt-12 flex justify-center">
              <button className="btn-outline">Load More Articles</button>
            </div>
          </div>
        </div>
      </MarketingLayout>
    </>
  )
}

export default BlogPage

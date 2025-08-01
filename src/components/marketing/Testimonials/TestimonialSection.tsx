import React from 'react'
import { useTranslation } from 'react-i18next'
import Card from '../../common/Card'

export interface Testimonial {
  id: string
  content: string
  author: {
    name: string
    title: string
    avatar?: string
  }
  rating?: number
}

export interface TestimonialSectionProps {
  className?: string
  title?: string
  subtitle?: string
  testimonials?: Testimonial[]
  variant?: 'grid' | 'carousel'
}

export const TestimonialSection: React.FC<TestimonialSectionProps> = ({
  className = '',
  title,
  subtitle,
  testimonials,
  variant = 'grid',
}) => {
  const { t } = useTranslation()

  const defaultTitle = t('testimonials.title', 'What Our Clients Say')
  const defaultSubtitle = t('testimonials.subtitle', 'Discover how Coaching724 has helped professionals and individuals achieve their goals and transform their lives.')

  const defaultTestimonials: Testimonial[] = [
    {
      id: '1',
      content: 'The AI-powered coaching has been a game-changer for my career development. The personalized insights and actionable feedback helped me improve my leadership skills significantly.',
      author: {
        name: 'Sarah Johnson',
        title: 'Marketing Director',
        avatar: '/images/avatars/avatar-1.jpg',
      },
      rating: 5,
    },
    {
      id: '2',
      content: 'I was skeptical about AI coaching at first, but the combination of human expertise and AI insights is truly powerful. My coach understood exactly what I needed and the AI recommendations were spot-on.',
      author: {
        name: 'Michael Chen',
        title: 'Software Engineer',
        avatar: '/images/avatars/avatar-2.jpg',
      },
      rating: 5,
    },
    {
      id: '3',
      content: 'The analytics dashboard has been incredibly motivating. Being able to see my progress visually and track improvements over time keeps me engaged and committed to my goals.',
      author: {
        name: 'Priya Patel',
        title: 'HR Specialist',
        avatar: '/images/avatars/avatar-3.jpg',
      },
      rating: 4,
    },
  ]

  const testimonialsToRender = testimonials || defaultTestimonials

  // Render stars based on rating
  const renderStars = (rating: number) => {
    return (
      <div className="flex items-center mb-2">
        {[...Array(5)].map((_, i) => (
          <svg
            key={i}
            xmlns="http://www.w3.org/2000/svg"
            viewBox="0 0 24 24"
            fill={i < rating ? 'currentColor' : 'none'}
            stroke={i < rating ? 'none' : 'currentColor'}
            className={`w-5 h-5 ${i < rating ? 'text-highlight' : 'text-muted/30'}`}
          >
            <path
              fillRule="evenodd"
              d="M10.788 3.21c.448-1.077 1.976-1.077 2.424 0l2.082 5.007 5.404.433c1.164.093 1.636 1.545.749 2.305l-4.117 3.527 1.257 5.273c.271 1.136-.964 2.033-1.96 1.425L12 18.354 7.373 21.18c-.996.608-2.231-.29-1.96-1.425l1.257-5.273-4.117-3.527c-.887-.76-.415-2.212.749-2.305l5.404-.433 2.082-5.006z"
              clipRule="evenodd"
            />
          </svg>
        ))}
      </div>
    )
  }

  // Render testimonial card
  const renderTestimonial = (testimonial: Testimonial) => (
    <Card key={testimonial.id} className="h-full flex flex-col">
      {testimonial.rating && renderStars(testimonial.rating)}
      <blockquote className="text-lg mb-6 flex-grow">
        "{testimonial.content}"
      </blockquote>
      <div className="flex items-center">
        <div className="mr-4">
          {testimonial.author.avatar ? (
            <img
              src={testimonial.author.avatar}
              alt={testimonial.author.name}
              className="w-12 h-12 rounded-full object-cover"
            />
          ) : (
            <div className="w-12 h-12 rounded-full bg-primary/10 flex items-center justify-center text-primary">
              {testimonial.author.name.charAt(0)}
            </div>
          )}
        </div>
        <div>
          <div className="font-semibold">{testimonial.author.name}</div>
          <div className="text-sm text-muted">{testimonial.author.title}</div>
        </div>
      </div>
    </Card>
  )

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

        {variant === 'grid' ? (
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
            {testimonialsToRender.map(renderTestimonial)}
          </div>
        ) : (
          <div className="max-w-4xl mx-auto">
            {/* Simple carousel - in a real implementation, you would use a proper carousel component */}
            {renderTestimonial(testimonialsToRender[0])}
            <div className="flex justify-center mt-6 gap-2">
              {testimonialsToRender.map((_, i) => (
                <button
                  key={i}
                  className={`w-3 h-3 rounded-full ${i === 0 ? 'bg-primary' : 'bg-muted/20'}`}
                  aria-label={`Go to slide ${i + 1}`}
                />
              ))}
            </div>
          </div>
        )}
      </div>
    </section>
  )
}

export default TestimonialSection

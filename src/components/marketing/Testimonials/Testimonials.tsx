import React from 'react'

export interface TestimonialsProps {
  className?: string
}

export const Testimonials: React.FC<TestimonialsProps> = ({
  className = '',
}) => {
  const testimonials = [
    {
      content: "Coaching724 transformed my leadership style. The AI insights complemented my coach's expertise perfectly, giving me actionable feedback between sessions.",
      author: "Maria Johnson",
      role: "CEO, TechInnovate",
      avatar: "MJ",
      rating: 5,
    },
    {
      content: "I've tried other coaching platforms, but none offer the seamless experience and technological edge of Coaching724. The progress tracking keeps me accountable.",
      author: "David Chen",
      role: "Senior Manager, Finance",
      avatar: "DC",
      rating: 5,
    },
    {
      content: "Finding the right coach was always challenging until I discovered Coaching724. Their matching algorithm paired me with someone who truly understands my goals.",
      author: "Priya Patel",
      role: "Marketing Director",
      avatar: "PP",
      rating: 4,
    },
  ]

  return (
    <div className={`bg-foreground/5 py-16 sm:py-24 ${className}`}>
      <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
        <div className="text-center">
          <h2 className="text-3xl font-bold tracking-tight text-foreground sm:text-4xl">
            What Our Clients Say
          </h2>
          <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
            Real stories from professionals who have experienced the transformative power of Coaching724.
          </p>
        </div>

        <div className="mt-16 grid grid-cols-1 gap-8 sm:grid-cols-2 lg:grid-cols-3">
          {testimonials.map((testimonial, index) => (
            <div
              key={index}
              className="relative rounded-xl bg-white p-6 shadow-md dark:bg-background-dark/80"
            >
              <div className="mb-4 flex">
                {[...Array(5)].map((_, i) => (
                  <svg
                    key={i}
                    className={`h-5 w-5 ${
                      i < testimonial.rating ? 'text-highlight' : 'text-muted/30'
                    }`}
                    fill="currentColor"
                    viewBox="0 0 20 20"
                  >
                    <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" />
                  </svg>
                ))}
              </div>
              <blockquote className="relative">
                <p className="text-lg font-medium text-foreground">"{testimonial.content}"</p>
              </blockquote>
              <div className="mt-6 flex items-center">
                <div className="flex h-10 w-10 items-center justify-center rounded-full bg-primary/10 text-primary">
                  <span className="text-sm font-medium">{testimonial.avatar}</span>
                </div>
                <div className="ml-3">
                  <p className="text-sm font-medium text-foreground">{testimonial.author}</p>
                  <p className="text-sm text-foreground/70">{testimonial.role}</p>
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>
    </div>
  )
}

export default Testimonials

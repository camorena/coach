import React from 'react'

export interface AboutProps {
  className?: string
}

export const About: React.FC<AboutProps> = ({
  className = '',
}) => {
  return (
    <div className={`py-16 sm:py-24 ${className}`}>
      <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
        <div className="mx-auto max-w-3xl text-center">
          <h2 className="text-3xl font-bold tracking-tight text-foreground sm:text-4xl">
            Our Mission
          </h2>
          <p className="mx-auto mt-4 max-w-2xl text-lg text-foreground/70">
            We're on a mission to democratize access to high-quality coaching through technology that amplifies human expertise.
          </p>
        </div>

        <div className="mt-16 grid grid-cols-1 gap-12 lg:grid-cols-2">
          <div className="flex flex-col justify-center">
            <h3 className="text-2xl font-bold text-foreground">The Coaching724 Story</h3>
            <div className="mt-6 space-y-4 text-foreground/70">
              <p>
                Coaching724 was founded in 2022 by a team of coaching professionals and AI engineers who saw an opportunity to transform the coaching industry.
              </p>
              <p>
                We recognized that while one-on-one coaching is incredibly powerful, it's often limited by accessibility, cost, and the challenge of finding the right coach. At the same time, we were witnessing the rapid advancement of AI and its potential to enhance human capabilities.
              </p>
              <p>
                Our platform was born from the vision that AI shouldn't replace human coaches but rather amplify their expertise, making quality coaching more accessible, personalized, and effective for everyone.
              </p>
              <p>
                Today, Coaching724 connects thousands of clients with expert coaches across various disciplines, supported by our proprietary AI technology that provides insights, recommendations, and continuous support between sessions.
              </p>
            </div>
          </div>
          <div className="order-first lg:order-last">
            <div className="aspect-square overflow-hidden rounded-2xl bg-foreground/5">
              <div className="h-full w-full bg-gradient-to-br from-primary/20 to-secondary/20 p-8">
                <div className="flex h-full flex-col items-center justify-center">
                  <div className="flex h-24 w-24 items-center justify-center rounded-full bg-primary">
                    <span className="font-display text-3xl font-bold text-white">C7</span>
                  </div>
                  <p className="mt-8 text-center font-display text-2xl font-semibold text-foreground">
                    "Making exceptional coaching accessible to everyone, everywhere."
                  </p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div className="mt-24">
          <h3 className="text-2xl font-bold text-foreground text-center">Our Core Values</h3>
          <div className="mt-12 grid grid-cols-1 gap-8 sm:grid-cols-2 lg:grid-cols-4">
            {[
              {
                title: 'Human-Centered',
                description: 'We believe in the irreplaceable value of human connection, empathy, and expertise.',
              },
              {
                title: 'Technology-Enhanced',
                description: 'We leverage AI to amplify human potential, not replace it.',
              },
              {
                title: 'Continuous Growth',
                description: 'We're committed to lifelong learning and constant improvement.',
              },
              {
                title: 'Accessible Excellence',
                description: 'We strive to make world-class coaching available to everyone.',
              },
            ].map((value, index) => (
              <div
                key={index}
                className="rounded-xl border border-muted/20 bg-white p-6 shadow-sm dark:bg-background-dark/50"
              >
                <h4 className="text-xl font-semibold text-foreground">{value.title}</h4>
                <p className="mt-2 text-foreground/70">{value.description}</p>
              </div>
            ))}
          </div>
        </div>

        <div className="mt-24">
          <h3 className="text-2xl font-bold text-foreground text-center">Leadership Team</h3>
          <div className="mt-12 grid grid-cols-1 gap-8 sm:grid-cols-2 lg:grid-cols-3">
            {[
              {
                name: 'Alexandra Chen',
                role: 'CEO & Co-Founder',
                bio: 'Former executive coach with 15+ years of experience working with Fortune 500 leaders.',
                initials: 'AC',
              },
              {
                name: 'Marcus Johnson',
                role: 'CTO & Co-Founder',
                bio: 'AI researcher and engineer with previous experience at leading tech companies.',
                initials: 'MJ',
              },
              {
                name: 'Sophia Rodriguez',
                role: 'Chief Coaching Officer',
                bio: 'Certified master coach who oversees our coaching methodology and quality standards.',
                initials: 'SR',
              },
            ].map((person, index) => (
              <div
                key={index}
                className="rounded-xl border border-muted/20 bg-white p-6 shadow-sm dark:bg-background-dark/50"
              >
                <div className="flex h-16 w-16 items-center justify-center rounded-full bg-primary/10">
                  <span className="text-lg font-semibold text-primary">{person.initials}</span>
                </div>
                <h4 className="mt-4 text-xl font-semibold text-foreground">{person.name}</h4>
                <p className="text-sm font-medium text-primary">{person.role}</p>
                <p className="mt-2 text-foreground/70">{person.bio}</p>
              </div>
            ))}
          </div>
        </div>
      </div>
    </div>
  )
}

export default About

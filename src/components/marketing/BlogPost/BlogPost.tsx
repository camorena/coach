import React from 'react'
import { Link } from 'react-router-dom'

export interface BlogPostProps {
  className?: string
  title: string
  excerpt: string
  date: string
  author: {
    name: string
    avatar: string
  }
  category: string
  slug: string
  image?: string
  featured?: boolean
}

export const BlogPost: React.FC<BlogPostProps> = ({
  className = '',
  title,
  excerpt,
  date,
  author,
  category,
  slug,
  image,
  featured = false,
}) => {
  return (
    <div
      className={`group overflow-hidden rounded-xl border border-muted/20 bg-white shadow-sm transition-all hover:shadow-md dark:bg-background-dark/50 ${
        featured ? 'sm:col-span-2' : ''
      } ${className}`}
    >
      {image && (
        <div className="aspect-video w-full overflow-hidden">
          <img
            src={image}
            alt={title}
            className="h-full w-full object-cover transition-transform duration-300 group-hover:scale-105"
          />
        </div>
      )}
      <div className="p-6">
        <div className="flex items-center justify-between">
          <span className="inline-flex items-center rounded-full bg-primary/10 px-3 py-1 text-xs font-medium text-primary">
            {category}
          </span>
          <span className="text-sm text-foreground/60">{date}</span>
        </div>
        <Link to={`/blog/${slug}`}>
          <h3 className="mt-4 text-xl font-bold text-foreground group-hover:text-primary">
            {title}
          </h3>
        </Link>
        <p className="mt-2 line-clamp-3 text-foreground/70">{excerpt}</p>
        <div className="mt-6 flex items-center">
          <div className="flex h-10 w-10 items-center justify-center overflow-hidden rounded-full bg-primary/10 text-primary">
            {author.avatar ? (
              <img src={author.avatar} alt={author.name} className="h-full w-full object-cover" />
            ) : (
              <span className="text-sm font-medium">{author.name.charAt(0)}</span>
            )}
          </div>
          <div className="ml-3">
            <p className="text-sm font-medium text-foreground">{author.name}</p>
          </div>
        </div>
      </div>
    </div>
  )
}

export default BlogPost

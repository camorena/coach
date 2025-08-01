import React from 'react'

export interface CardProps {
  children?: React.ReactNode
  className?: string
  variant?: 'default' | 'glass'
  rounded?: 'sm' | 'md' | 'lg' | 'xl' | '2xl'
  shadow?: 'none' | 'sm' | 'md' | 'lg' | 'xl'
  padding?: 'none' | 'sm' | 'md' | 'lg' | 'xl'
  border?: boolean
  onClick?: () => void
}

export const Card: React.FC<CardProps> = ({ 
  children,
  className = '',
  variant = 'default',
  rounded = 'lg',
  shadow = 'md',
  padding = 'md',
  border = true,
  onClick,
}) => {
  const variantClasses = {
    default: 'bg-white dark:bg-background-dark/50',
    glass: 'bg-white/12 backdrop-blur-sm',
  }
  
  const roundedClasses = {
    sm: 'rounded-sm',
    md: 'rounded-md',
    lg: 'rounded-lg',
    xl: 'rounded-xl',
    '2xl': 'rounded-2xl',
  }
  
  const shadowClasses = {
    none: '',
    sm: 'shadow-sm',
    md: 'shadow',
    lg: 'shadow-md',
    xl: 'shadow-lg',
  }
  
  const paddingClasses = {
    none: 'p-0',
    sm: 'p-3',
    md: 'p-6',
    lg: 'p-8',
    xl: 'p-10',
  }
  
  const borderClass = border ? 'border border-white/20 dark:border-background/10' : ''
  const cursorClass = onClick ? 'cursor-pointer hover:shadow-lg transition-shadow' : ''
  
  return (
    <div
      className={`${variantClasses[variant]} ${roundedClasses[rounded]} ${shadowClasses[shadow]} ${paddingClasses[padding]} ${borderClass} ${cursorClass} ${className}`}
      onClick={onClick}
    >
      {children}
    </div>
  )
}

export default Card

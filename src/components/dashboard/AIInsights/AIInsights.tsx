import React from 'react'
import { useTranslation } from 'react-i18next'

export interface Insight {
  id: string
  title: string
  content: string
  category: 'goal' | 'strength' | 'improvement' | 'recommendation'
  createdAt: Date | string
}

export interface AIInsightsProps {
  insights: Insight[]
  loading?: boolean
  className?: string
}

export const AIInsights: React.FC<AIInsightsProps> = ({
  insights,
  loading = false,
  className = '',
}) => {
  const { t } = useTranslation('dashboard')

  const getCategoryIcon = (category: Insight['category']) => {
    switch (category) {
      case 'goal':
        return (
          <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5 text-primary" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
        )
      case 'strength':
        return (
          <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5 text-success" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M14.828 14.828a4 4 0 01-5.656 0M9 10h.01M15 10h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
        )
      case 'improvement':
        return (
          <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5 text-warning" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M13 10V3L4 14h7v7l9-11h-7z" />
          </svg>
        )
      case 'recommendation':
        return (
          <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5 text-info" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9.663 17h4.673M12 3v1m6.364 1.636l-.707.707M21 12h-1M4 12H3m3.343-5.657l-.707-.707m2.828 9.9a5 5 0 117.072 0l-.548.547A3.374 3.374 0 0014 18.469V19a2 2 0 11-4 0v-.531c0-.895-.356-1.754-.988-2.386l-.548-.547z" />
          </svg>
        )
      default:
        return (
          <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5 text-primary" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
        )
    }
  }

  if (loading) {
    return (
      <div className={`rounded-lg border border-muted/20 bg-white p-4 shadow-sm dark:bg-background-dark/50 ${className}`}>
        <h3 className="mb-4 text-lg font-semibold text-foreground">{t('clientDashboard.aiInsights')}</h3>
        <div className="flex flex-col items-center justify-center py-8">
          <div className="animate-spin-slow text-primary">
            <svg xmlns="http://www.w3.org/2000/svg" className="h-8 w-8" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
            </svg>
          </div>
          <p className="mt-2 text-sm text-foreground/70">{t('common.loading')}</p>
        </div>
      </div>
    )
  }

  return (
    <div className={`rounded-lg border border-muted/20 bg-white p-4 shadow-sm dark:bg-background-dark/50 ${className}`}>
      <h3 className="mb-4 text-lg font-semibold text-foreground">{t('clientDashboard.aiInsights')}</h3>
      
      <div className="mt-4">
        {insights.length === 0 ? (
          <div className="flex flex-col items-center justify-center py-8 text-center">
            <svg xmlns="http://www.w3.org/2000/svg" className="h-12 w-12 text-foreground/30" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9.663 17h4.673M12 3v1m6.364 1.636l-.707.707M21 12h-1M4 12H3m3.343-5.657l-.707-.707m2.828 9.9a5 5 0 117.072 0l-.548.547A3.374 3.374 0 0014 18.469V19a2 2 0 11-4 0v-.531c0-.895-.356-1.754-.988-2.386l-.548-.547z" />
            </svg>
            <p className="mt-2 text-foreground/70">{t('clientDashboard.noInsights')}</p>
          </div>
        ) : (
          <div className="space-y-4">
            {insights.map(insight => (
              <div key={insight.id} className="rounded-lg border border-muted/10 bg-foreground/5 p-4">
                <div className="mb-2 flex items-center">
                  <span className="mr-2">{getCategoryIcon(insight.category)}</span>
                  <h4 className="font-medium text-foreground">{insight.title}</h4>
                </div>
                <p className="text-sm text-foreground/80">{insight.content}</p>
              </div>
            ))}
          </div>
        )}
      </div>
    </div>
  )
}

export default AIInsights

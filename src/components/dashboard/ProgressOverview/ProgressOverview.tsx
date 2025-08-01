import React from 'react'
import { useTranslation } from 'react-i18next'

export interface Goal {
  id: string
  title: string
  progress: number
  category: string
}

export interface ProgressOverviewProps {
  goals: Goal[]
  loading?: boolean
  className?: string
}

export const ProgressOverview: React.FC<ProgressOverviewProps> = ({
  goals,
  loading = false,
  className = '',
}) => {
  const { t } = useTranslation('dashboard')

  if (loading) {
    return (
      <div className={`rounded-lg border border-muted/20 bg-white p-4 shadow-sm dark:bg-background-dark/50 ${className}`}>
        <h3 className="mb-4 text-lg font-semibold text-foreground">{t('clientDashboard.progressOverview')}</h3>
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

  // Calculate average progress
  const averageProgress = goals.length > 0
    ? Math.round(goals.reduce((sum, goal) => sum + goal.progress, 0) / goals.length)
    : 0

  return (
    <div className={`rounded-lg border border-muted/20 bg-white p-4 shadow-sm dark:bg-background-dark/50 ${className}`}>
      <h3 className="mb-4 text-lg font-semibold text-foreground">{t('clientDashboard.progressOverview')}</h3>
      
      <div className="mt-4">
        {goals.length === 0 ? (
          <div className="flex flex-col items-center justify-center py-8 text-center">
            <svg xmlns="http://www.w3.org/2000/svg" className="h-12 w-12 text-foreground/30" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z" />
            </svg>
            <p className="mt-2 text-foreground/70">{t('common.noData')}</p>
          </div>
        ) : (
          <div className="space-y-8">
            <div className="flex flex-col items-center">
              <div className="relative mb-2 flex h-24 w-24 items-center justify-center">
                <svg className="h-24 w-24 -rotate-90 transform" viewBox="0 0 100 100">
                  <circle
                    className="text-foreground/10"
                    strokeWidth="10"
                    stroke="currentColor"
                    fill="transparent"
                    r="40"
                    cx="50"
                    cy="50"
                  />
                  <circle
                    className="text-primary"
                    strokeWidth="10"
                    strokeDasharray={}
                    strokeLinecap="round"
                    stroke="currentColor"
                    fill="transparent"
                    r="40"
                    cx="50"
                    cy="50"
                  />
                </svg>
                <span className="absolute text-2xl font-semibold text-foreground">{averageProgress}%</span>
              </div>
              <span className="text-sm font-medium text-foreground/70">{t('clientDashboard.goalCompletion')}</span>
            </div>
            
            <div className="space-y-4">
              {goals.map(goal => (
                <div key={goal.id} className="space-y-2">
                  <div className="flex items-center justify-between">
                    <span className="text-sm font-medium text-foreground">{goal.title}</span>
                    <span className="text-xs font-medium text-foreground/70">{goal.progress}%</span>
                  </div>
                  <div className="h-2 overflow-hidden rounded-full bg-foreground/10">
                    <div
                      className="h-full rounded-full bg-primary"
                      style={{ width: `${goal.progress}%` }}
                    ></div>
                  </div>
                </div>
              ))}
            </div>
          </div>
        )}
      </div>
    </div>
  )
}

export default ProgressOverview

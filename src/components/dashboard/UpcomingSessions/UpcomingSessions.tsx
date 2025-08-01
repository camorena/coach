import React from 'react'
import { Link } from 'react-router-dom'
import { useTranslation } from 'react-i18next'
import { formatDate, formatRelativeTime } from '../../../utils/i18n'
import { ROUTES } from '../../../utils/constants'

export interface Session {
  id: string
  title: string
  coach: {
    id: string
    name: string
    avatar?: string
  }
  startTime: Date | string
  endTime: Date | string
  status: 'scheduled' | 'completed' | 'cancelled' | 'no_show'
}

export interface UpcomingSessionsProps {
  sessions: Session[]
  loading?: boolean
  className?: string
}

export const UpcomingSessions: React.FC<UpcomingSessionsProps> = ({
  sessions,
  loading = false,
  className = '',
}) => {
  const { t } = useTranslation('dashboard')

  if (loading) {
    return (
      <div className={`rounded-lg border border-muted/20 bg-white p-4 shadow-sm dark:bg-background-dark/50 ${className}`}>
        <div className="flex items-center justify-between border-b border-muted/10 pb-4">
          <h3 className="text-lg font-semibold text-foreground">{t('clientDashboard.upcomingSessions')}</h3>
          <Link to={ROUTES.CLIENT.SESSIONS} className="text-sm font-medium text-primary hover:underline">
            {t('common.viewAll')}
          </Link>
        </div>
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
      <div className="flex items-center justify-between border-b border-muted/10 pb-4">
        <h3 className="text-lg font-semibold text-foreground">{t('clientDashboard.upcomingSessions')}</h3>
        <Link to={ROUTES.CLIENT.SESSIONS} className="text-sm font-medium text-primary hover:underline">
          {t('common.viewAll')}
        </Link>
      </div>
      
      <div className="mt-4">
        {sessions.length === 0 ? (
          <div className="flex flex-col items-center justify-center py-8 text-center">
            <svg xmlns="http://www.w3.org/2000/svg" className="h-12 w-12 text-foreground/30" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
            </svg>
            <p className="mt-2 text-foreground/70">{t('clientDashboard.noUpcomingSessions')}</p>
            <Link to={ROUTES.CLIENT.COACHES} className="mt-4 inline-flex items-center rounded-md bg-primary px-4 py-2 text-sm font-medium text-white shadow-sm hover:bg-primary-hover">
              {t('clientDashboard.bookSession')}
            </Link>
          </div>
        ) : (
          <div className="divide-y divide-muted/10">
            {sessions.map(session => (
              <div key={session.id} className="py-4">
                <div className="mb-2 flex items-center justify-between">
                  <span className="text-sm text-foreground/70">{formatDate(session.startTime)}</span>
                  <span className="rounded-full bg-primary/10 px-2 py-0.5 text-xs font-medium text-primary">
                    {formatRelativeTime(session.startTime)}
                  </span>
                </div>
                <Link to={`${ROUTES.CLIENT.SESSIONS}/${session.id}`} className="mb-2 text-lg font-medium text-foreground hover:text-primary">
                  {session.title}
                </Link>
                <div className="flex items-center">
                  <div className="mr-3 flex h-8 w-8 items-center justify-center overflow-hidden rounded-full bg-primary/10 text-primary">
                    {session.coach.avatar ? (
                      <img src={session.coach.avatar} alt={session.coach.name} className="h-full w-full object-cover" />
                    ) : (
                      <span className="text-sm font-medium">{session.coach.name.charAt(0)}</span>
                    )}
                  </div>
                  <div>
                    <span className="text-sm font-medium text-foreground">{session.coach.name}</span>
                    <div className="flex items-center text-xs text-foreground/70">
                      <span>{formatDate(session.startTime, { hour: 'numeric', minute: 'numeric', hour12: true })}</span>
                      <span className="mx-1">-</span>
                      <span>{formatDate(session.endTime, { hour: 'numeric', minute: 'numeric', hour12: true })}</span>
                    </div>
                  </div>
                </div>
              </div>
            ))}
          </div>
        )}
      </div>
    </div>
  )
}

export default UpcomingSessions

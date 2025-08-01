import React from 'react'
import { Link } from 'react-router-dom'
import { useTranslation } from 'react-i18next'
import { formatDate } from '../../../utils/i18n'
import { ROUTES } from '../../../utils/constants'

export interface SessionCardProps {
  session: {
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
  className?: string
}

export const SessionCard: React.FC<SessionCardProps> = ({
  session,
  className = '',
}) => {
  const { t } = useTranslation('dashboard')

  const getStatusColor = (status: string) => {
    switch (status) {
      case 'scheduled':
        return 'bg-primary/10 text-primary'
      case 'completed':
        return 'bg-success/10 text-success'
      case 'cancelled':
        return 'bg-error/10 text-error'
      case 'no_show':
        return 'bg-warning/10 text-warning'
      default:
        return 'bg-muted/10 text-muted'
    }
  }

  const getStatusText = (status: string) => {
    return t(`sessions.status.${status}`)
  }

  return (
    <div className={`rounded-lg border border-muted/20 bg-white p-4 shadow-sm transition-shadow hover:shadow-md dark:bg-background-dark/50 ${className}`}>
      <div className="mb-4 flex items-center justify-between">
        <span className="text-sm text-foreground/70">{formatDate(session.startTime)}</span>
        <span className={`rounded-full px-2 py-0.5 text-xs font-medium ${getStatusColor(session.status)}`}>
          {getStatusText(session.status)}
        </span>
      </div>
      
      <Link to={`${ROUTES.CLIENT.SESSIONS}/${session.id}`} className="mb-3 block text-lg font-medium text-foreground hover:text-primary">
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
      
      {session.status === 'scheduled' && (
        <div className="mt-4 flex space-x-2">
          <Link
            to={`${ROUTES.CLIENT.SESSIONS}/${session.id}/join`}
            className="flex-1 rounded-md bg-primary py-2 text-center text-sm font-medium text-white hover:bg-primary-hover"
          >
            {t('sessions.joinSession')}
          </Link>
          <button
            className="rounded-md bg-foreground/10 p-2 text-foreground/70 hover:bg-foreground/20"
            aria-label="Session options"
          >
            <svg xmlns="http://www.w3.org/2000/svg" className="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 5v.01M12 12v.01M12 19v.01M12 6a1 1 0 110-2 1 1 0 010 2zm0 7a1 1 0 110-2 1 1 0 010 2zm0 7a1 1 0 110-2 1 1 0 010 2z" />
            </svg>
          </button>
        </div>
      )}
    </div>
  )
}

export default SessionCard

import React, { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { useLanguage, Language } from '../../../hooks/useLanguage'

export interface LanguageSelectorProps {
  className?: string
}

export const LanguageSelector: React.FC<LanguageSelectorProps> = ({
  className = '',
}) => {
  const { t } = useTranslation()
  const { currentLanguage, changeLanguage, supportedLanguages, languageNames } = useLanguage()
  const [isOpen, setIsOpen] = useState(false)

  const toggleDropdown = () => {
    setIsOpen(prev => !prev)
  }

  const handleLanguageChange = (language: Language) => {
    changeLanguage(language)
    setIsOpen(false)
  }

  return (
    <div className={`relative ${className}`}>
      <button
        type="button"
        className="flex items-center rounded-md p-2 text-foreground/80 hover:bg-muted/10 hover:text-foreground"
        onClick={toggleDropdown}
        aria-expanded={isOpen}
        aria-haspopup="listbox"
        aria-label={t('language.selectLanguage')}
      >
        <span className="mx-1">{currentLanguage.toUpperCase()}</span>
        <svg
          className={`h-4 w-4 transition-transform ${isOpen ? 'rotate-180' : ''}`}
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
        >
          <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M19 9l-7 7-7-7" />
        </svg>
      </button>

      {isOpen && (
        <div className="absolute right-0 z-50 mt-2 w-48 origin-top-right rounded-md bg-white py-1 shadow-lg ring-1 ring-black ring-opacity-5 focus:outline-none dark:bg-background-dark">
          <div className="py-1" role="listbox" aria-label={t('language.selectLanguage')}>
            {supportedLanguages.map(language => (
              <button
                key={language}
                className={`block w-full px-4 py-2 text-left text-sm ${
                  language === currentLanguage
                    ? 'bg-primary/10 text-primary'
                    : 'text-foreground hover:bg-muted/10'
                }`}
                onClick={() => handleLanguageChange(language)}
                role="option"
                aria-selected={language === currentLanguage}
              >
                {languageNames[language]} ({language.toUpperCase()})
              </button>
            ))}
          </div>
        </div>
      )}
    </div>
  )
}

export default LanguageSelector

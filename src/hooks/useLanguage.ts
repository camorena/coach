import { useTranslation } from 'react-i18next'
import { STORAGE_KEYS } from '../utils/constants'

export type Language = 'en' | 'es' | 'fr' | 'de' | 'zh' | 'ja' | 'ar'

export const languageNames: Record<Language, string> = {
  en: 'English',
  es: 'Español',
  fr: 'Français',
  de: 'Deutsch',
  zh: '中文',
  ja: '日本語',
  ar: 'العربية',
}

export const useLanguage = () => {
  const { i18n } = useTranslation()

  const currentLanguage = i18n.language as Language
  
  const changeLanguage = (language: Language) => {
    i18n.changeLanguage(language)
    localStorage.setItem(STORAGE_KEYS.LANGUAGE, language)
  }

  const supportedLanguages = Object.keys(languageNames) as Language[]

  return {
    currentLanguage,
    changeLanguage,
    supportedLanguages,
    languageNames,
    isRtl: currentLanguage === 'ar',
  }
}

export default useLanguage

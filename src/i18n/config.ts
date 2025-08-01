import i18n from 'i18next'
import { initReactI18next } from 'react-i18next'
import LanguageDetector from 'i18next-browser-languagedetector'
import Backend from 'i18next-http-backend'
import { STORAGE_KEYS } from '../utils/constants'

i18n
  // Load translations from /public/locales
  .use(Backend)
  // Detect user language
  .use(LanguageDetector)
  // Pass the i18n instance to react-i18next
  .use(initReactI18next)
  // Initialize i18next
  .init({
    // Default language
    fallbackLng: 'en',
    // Debug mode in development
    debug: process.env.NODE_ENV === 'development',
    // Detect user language
    detection: {
      // Order of detection methods
      order: ['localStorage', 'navigator'],
      // Cache user language in localStorage
      caches: ['localStorage'],
      // Key to store the language in localStorage
      lookupLocalStorage: STORAGE_KEYS.LANGUAGE,
    },
    // Namespace separator
    nsSeparator: ':',
    // Key separator
    keySeparator: '.',
    // Interpolation options
    interpolation: {
      // React already escapes values to prevent XSS
      escapeValue: false,
    },
    // Load translations for these namespaces at first
    ns: ['common', 'auth', 'marketing', 'dashboard'],
    defaultNS: 'common',
    // React specific options
    react: {
      // Wait for translations to be loaded before rendering
      useSuspense: true,
      // Disable the automatic adding of ns to translation keys
      transSuspense: true,
    },
    // Load only the languages that are needed
    load: 'languageOnly',
  })

// Export configured i18n instance
export default i18n

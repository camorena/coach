import i18n from 'i18next';
import { initReactI18next } from 'react-i18next';
import Backend from 'i18next-http-backend';
import LanguageDetector from 'i18next-browser-languagedetector';

// Define fallback translations for core functionality
const resources = {
  en: {
    translation: {
      appName: 'Coaching724',
      hero: {
        title: 'AI-Powered Coaching',
        subtitle: 'Unlock your potential with AI-powered coaching'
      },
      nav: {
        home: 'Home',
        services: 'Services',
        pricing: 'Pricing',
        about: 'About',
        blog: 'Blog',
        contact: 'Contact',
        login: 'Log In',
        signup: 'Sign Up'
      }
    }
  }
};

i18n
  .use(Backend)
  .use(LanguageDetector)
  .use(initReactI18next)
  .init({
    resources,
    fallbackLng: 'en',
    debug: false,
    interpolation: {
      escapeValue: false,
    },
    react: {
      useSuspense: false,
    }
  });

export default i18n;

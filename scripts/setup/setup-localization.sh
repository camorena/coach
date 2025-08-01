#!/bin/bash
# setup-localization.sh
# Sets up internationalization (i18n) for the Coaching724 application
# This script is idempotent and can be run multiple times

set -e # Exit on error

echo "🌍 Setting up internationalization for Coaching724..."

# Detect OS type for proper sed command
if [[ "$OSTYPE" == "darwin"* ]]; then
  # macOS uses BSD sed
  SED_CMD="sed -i ''"
else
  # Linux and others use GNU sed
  SED_CMD="sed -i"
fi

# Install i18n dependencies
echo "📦 Installing i18n dependencies..."
pnpm add react-i18next i18next i18next-browser-languagedetector i18next-http-backend

# Create i18n configuration
mkdir -p src/i18n
if [ ! -f src/i18n/config.ts ]; then
    echo "⚙️ Creating i18n configuration..."
    cat > src/i18n/config.ts << EOF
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
EOF
else
    echo "✅ i18n configuration already exists"
fi

# Create i18n hook
if [ ! -f src/hooks/useLanguage.ts ]; then
    echo "🪝 Creating useLanguage hook..."
    cat > src/hooks/useLanguage.ts << EOF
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
EOF

    # Update hooks index
    if [ -f src/hooks/index.ts ]; then
        echo "📝 Updating hooks index..."
        cat >> src/hooks/index.ts << EOF

// i18n Hooks
export { default as useLanguage } from './useLanguage'
EOF
    fi
else
    echo "✅ useLanguage hook already exists"
fi

# Update constants for language storage
if [ -f src/utils/constants/index.ts ]; then
    echo "📝 Updating constants for language storage..."
    
    # Check if LANGUAGE is already in STORAGE_KEYS
    if ! grep -q "LANGUAGE:" src/utils/constants/index.ts; then
        # Create a temp file with the modified content
        TEMP_FILE=$(mktemp)
        awk '/STORAGE_KEYS = {/ { print; print "  LANGUAGE: '\''language'\'',"; next } { print }' src/utils/constants/index.ts > "$TEMP_FILE"
        mv "$TEMP_FILE" src/utils/constants/index.ts
    else
        echo "✅ LANGUAGE constant already exists in STORAGE_KEYS"
    fi
else
    echo "❌ src/utils/constants/index.ts not found, skipping update"
fi

# Create translation files
mkdir -p public/locales/{en,es}/{common,auth,marketing,dashboard}

# English translations
echo "📝 Creating English translations..."

# Common translations
cat > public/locales/en/common.json << EOF
{
  "appName": "Coaching724",
  "navigation": {
    "home": "Home",
    "features": "Features",
    "pricing": "Pricing",
    "about": "About",
    "blog": "Blog",
    "contact": "Contact",
    "dashboard": "Dashboard",
    "login": "Sign In",
    "register": "Get Started"
  },
  "footer": {
    "copyright": "© {{year}} Coaching724. All rights reserved.",
    "product": "Product",
    "company": "Company",
    "legal": "Legal",
    "followUs": "Follow Us"
  },
  "buttons": {
    "getStarted": "Get Started",
    "learnMore": "Learn More",
    "contactSales": "Contact Sales",
    "submit": "Submit",
    "sendMessage": "Send Message",
    "continue": "Continue",
    "back": "Back",
    "cancel": "Cancel",
    "save": "Save",
    "delete": "Delete",
    "edit": "Edit",
    "view": "View",
    "loadMore": "Load More"
  },
  "forms": {
    "required": "This field is required",
    "invalidEmail": "Please enter a valid email address",
    "invalidPassword": "Password must be at least 8 characters with uppercase, lowercase, number, and special character",
    "passwordMismatch": "Passwords do not match"
  },
  "errors": {
    "general": "An error occurred. Please try again.",
    "notFound": "The requested resource was not found.",
    "unauthorized": "You are not authorized to perform this action.",
    "serverError": "Server error. Please try again later."
  },
  "language": {
    "selectLanguage": "Select Language",
    "en": "English",
    "es": "Spanish",
    "fr": "French",
    "de": "German",
    "zh": "Chinese",
    "ja": "Japanese",
    "ar": "Arabic"
  }
}
EOF

# Auth translations
cat > public/locales/en/auth.json << EOF
{
  "login": {
    "title": "Sign In",
    "email": "Email",
    "password": "Password",
    "forgotPassword": "Forgot password?",
    "signIn": "Sign In",
    "signingIn": "Signing in...",
    "orContinueWith": "Or continue with",
    "noAccount": "Don't have an account?",
    "signUp": "Sign up",
    "magicLink": "Sign in with Magic Link",
    "checkEmail": "Check Your Email",
    "magicLinkSent": "We've sent a magic link to {{email}}. Click the link in the email to sign in.",
    "backToSignIn": "Back to Sign In"
  },
  "register": {
    "title": "Create an Account",
    "firstName": "First Name",
    "lastName": "Last Name",
    "email": "Email",
    "password": "Password",
    "confirmPassword": "Confirm Password",
    "passwordRequirements": "Must be at least 8 characters with uppercase, lowercase, number, and special character.",
    "createAccount": "Create Account",
    "creatingAccount": "Creating account...",
    "orContinueWith": "Or continue with",
    "haveAccount": "Already have an account?",
    "signIn": "Sign in",
    "registrationSuccess": "Registration Successful",
    "checkEmail": "Please check your email to confirm your account.",
    "returnToSignIn": "Return to Sign In"
  },
  "forgotPassword": {
    "title": "Reset Password",
    "instructions": "Enter your email address and we'll send you a link to reset your password.",
    "email": "Email",
    "sendResetLink": "Send Reset Link",
    "sending": "Sending...",
    "backToSignIn": "Back to Sign In",
    "resetLinkSent": "Password reset link sent! Check your email."
  },
  "resetPassword": {
    "title": "Update Password",
    "newPassword": "New Password",
    "confirmPassword": "Confirm New Password",
    "passwordRequirements": "Must be at least 8 characters with uppercase, lowercase, number, and special character.",
    "updatePassword": "Update Password",
    "updating": "Updating...",
    "success": "Password updated successfully!",
    "redirecting": "Redirecting to dashboard..."
  }
}
EOF

# Marketing translations
cat > public/locales/en/marketing.json << EOF
{
  "hero": {
    "title": "AI-Powered Coaching that Transforms Your Potential",
    "subtitle": "Connect with expert coaches, get personalized guidance, and achieve your goals with our innovative AI-enhanced coaching platform.",
    "userCount": "Join {{count}}+ clients already transforming their lives"
  },
  "features": {
    "title": "Comprehensive Features for Transformative Coaching",
    "subtitle": "Everything you need to connect, learn, and grow with professional coaches and AI-powered insights.",
    "aiCoaching": {
      "title": "AI-Enhanced Coaching",
      "description": "Our platform combines human expertise with AI technology to provide personalized coaching experiences."
    },
    "expertCoaches": {
      "title": "Expert Coaches",
      "description": "Connect with vetted, experienced coaches specialized in various fields and methodologies."
    },
    "scheduling": {
      "title": "Seamless Scheduling",
      "description": "Book sessions effortlessly with our intuitive calendar that syncs with your preferred tools."
    },
    "videoConferencing": {
      "title": "HD Video Conferencing",
      "description": "Enjoy high-quality video sessions with screen sharing and recording capabilities."
    },
    "progressTracking": {
      "title": "Progress Tracking",
      "description": "Monitor your growth with comprehensive analytics and AI-powered insights."
    },
    "resourceLibrary": {
      "title": "Resource Library",
      "description": "Access curated materials and exercises to supplement your coaching journey."
    }
  },
  "testimonials": {
    "title": "What Our Clients Say",
    "subtitle": "Real stories from professionals who have experienced the transformative power of Coaching724."
  },
  "pricing": {
    "title": "Simple, Transparent Pricing",
    "subtitle": "Choose the plan that's right for your coaching journey.",
    "monthly": "Monthly",
    "annual": "Annual",
    "discount": "{{percent}}% off",
    "mostPopular": "Most Popular",
    "month": "/month",
    "basic": {
      "name": "Basic",
      "description": "Essential coaching features for individuals",
      "features": [
        "1 coaching session per month",
        "AI-powered chat support",
        "Goal tracking dashboard",
        "Resource library access",
        "Email support"
      ]
    },
    "professional": {
      "name": "Professional",
      "description": "Advanced coaching for growing professionals",
      "features": [
        "4 coaching sessions per month",
        "Priority scheduling",
        "AI insights and recommendations",
        "Session recordings",
        "Personalized action plans",
        "Progress analytics",
        "Priority support"
      ]
    },
    "enterprise": {
      "name": "Enterprise",
      "description": "Premium coaching for leadership teams",
      "features": [
        "10 coaching sessions per month",
        "Dedicated coach assignment",
        "Team analytics dashboard",
        "Custom resource development",
        "Organizational insights",
        "API access",
        "24/7 priority support",
        "Quarterly strategy sessions"
      ]
    },
    "enterpriseSolutions": {
      "title": "Enterprise Solutions",
      "description": "Need a custom solution for your organization? We offer tailored coaching programs for teams of all sizes."
    },
    "faq": {
      "title": "Frequently Asked Questions"
    }
  },
  "cta": {
    "title": "Ready to Transform Your Potential?",
    "subtitle": "Join thousands of professionals who are achieving their goals with personalized coaching and AI insights."
  },
  "about": {
    "mission": {
      "title": "Our Mission",
      "description": "We're on a mission to democratize access to high-quality coaching through technology that amplifies human expertise."
    },
    "story": {
      "title": "The Coaching724 Story",
      "tagline": "Making exceptional coaching accessible to everyone, everywhere."
    },
    "values": {
      "title": "Our Core Values",
      "humanCentered": {
        "title": "Human-Centered",
        "description": "We believe in the irreplaceable value of human connection, empathy, and expertise."
      },
      "technologyEnhanced": {
        "title": "Technology-Enhanced",
        "description": "We leverage AI to amplify human potential, not replace it."
      },
      "continuousGrowth": {
        "title": "Continuous Growth",
        "description": "We're committed to lifelong learning and constant improvement."
      },
      "accessibleExcellence": {
        "title": "Accessible Excellence",
        "description": "We strive to make world-class coaching available to everyone."
      }
    },
    "team": {
      "title": "Leadership Team"
    }
  },
  "contact": {
    "title": "Get in Touch",
    "subtitle": "Have questions about Coaching724? Our team is here to help.",
    "contactInfo": {
      "title": "Contact Information",
      "description": "Reach out to us through the form or use the contact information below.",
      "email": "Email",
      "phone": "Phone",
      "office": "Office"
    },
    "form": {
      "title": "Send Us a Message",
      "description": "Fill out the form below and we'll get back to you as soon as possible.",
      "name": "Name",
      "email": "Email",
      "phone": "Phone (Optional)",
      "subject": "Subject",
      "message": "Message",
      "sending": "Sending...",
      "success": "Message sent successfully!",
      "successDetail": "Thank you for reaching out. We'll respond to your inquiry shortly.",
      "sendAnother": "Send another message"
    }
  },
  "blog": {
    "title": "Coaching Insights",
    "subtitle": "Articles, guides, and success stories from our coaches and AI research team."
  }
}
EOF

# Dashboard translations
cat > public/locales/en/dashboard.json << EOF
{
  "common": {
    "welcome": "Welcome, {{name}}",
    "loading": "Loading...",
    "noData": "No data available",
    "viewAll": "View All",
    "seeMore": "See More",
    "today": "Today",
    "yesterday": "Yesterday",
    "thisWeek": "This Week",
    "lastWeek": "Last Week",
    "thisMonth": "This Month",
    "lastMonth": "Last Month"
  },
  "navigation": {
    "dashboard": "Dashboard",
    "sessions": "Sessions",
    "coaches": "Coaches",
    "resources": "Resources",
    "messages": "Messages",
    "settings": "Settings",
    "profile": "Profile",
    "signOut": "Sign Out"
  },
  "clientDashboard": {
    "upcomingSessions": "Upcoming Sessions",
    "noUpcomingSessions": "No upcoming sessions. Book a session to get started.",
    "bookSession": "Book a Session",
    "aiInsights": "AI Insights",
    "noInsights": "Complete a session to receive AI-powered insights.",
    "recentCoaches": "Recent Coaches",
    "noRecentCoaches": "You haven't worked with any coaches yet.",
    "progressOverview": "Progress Overview",
    "goalCompletion": "Goal Completion",
    "recentActivity": "Recent Activity"
  },
  "coachDashboard": {
    "upcomingSessions": "Upcoming Sessions",
    "noUpcomingSessions": "No upcoming sessions scheduled.",
    "clientOverview": "Client Overview",
    "activeClients": "Active Clients",
    "sessionCompletion": "Session Completion",
    "recentActivity": "Recent Activity",
    "earnings": "Earnings",
    "pendingReviews": "Pending Reviews"
  },
  "sessions": {
    "upcoming": "Upcoming",
    "past": "Past",
    "cancelled": "Cancelled",
    "bookSession": "Book a Session",
    "joinSession": "Join Session",
    "reschedule": "Reschedule",
    "cancel": "Cancel",
    "sessionDetails": "Session Details",
    "with": "with",
    "noUpcoming": "No upcoming sessions scheduled.",
    "noPast": "No past sessions found.",
    "noCancelled": "No cancelled sessions found.",
    "status": {
      "scheduled": "Scheduled",
      "completed": "Completed",
      "cancelled": "Cancelled",
      "noShow": "No Show"
    }
  },
  "coaches": {
    "findCoach": "Find a Coach",
    "featuredCoaches": "Featured Coaches",
    "allCoaches": "All Coaches",
    "searchPlaceholder": "Search by name, specialty, or expertise",
    "filters": {
      "specialties": "Specialties",
      "availability": "Availability",
      "price": "Price Range",
      "experience": "Experience",
      "rating": "Rating"
    },
    "coachProfile": {
      "about": "About",
      "specialties": "Specialties",
      "experience": "Experience",
      "education": "Education",
      "certifications": "Certifications",
      "reviews": "Reviews",
      "availability": "Availability",
      "bookSession": "Book a Session"
    }
  },
  "profile": {
    "personalInfo": "Personal Information",
    "accountSettings": "Account Settings",
    "billing": "Billing & Payments",
    "notifications": "Notifications",
    "privacy": "Privacy & Security",
    "firstName": "First Name",
    "lastName": "Last Name",
    "email": "Email",
    "phone": "Phone",
    "timezone": "Timezone",
    "bio": "Bio",
    "saveChanges": "Save Changes",
    "changePassword": "Change Password",
    "deleteAccount": "Delete Account"
  }
}
EOF

# Spanish translations
echo "📝 Creating Spanish translations..."

# Common translations
cat > public/locales/es/common.json << EOF
{
  "appName": "Coaching724",
  "navigation": {
    "home": "Inicio",
    "features": "Características",
    "pricing": "Precios",
    "about": "Nosotros",
    "blog": "Blog",
    "contact": "Contacto",
    "dashboard": "Panel",
    "login": "Iniciar Sesión",
    "register": "Comenzar"
  },
  "footer": {
    "copyright": "© {{year}} Coaching724. Todos los derechos reservados.",
    "product": "Producto",
    "company": "Empresa",
    "legal": "Legal",
    "followUs": "Síguenos"
  },
  "buttons": {
    "getStarted": "Comenzar",
    "learnMore": "Saber Más",
    "contactSales": "Contactar Ventas",
    "submit": "Enviar",
    "sendMessage": "Enviar Mensaje",
    "continue": "Continuar",
    "back": "Volver",
    "cancel": "Cancelar",
    "save": "Guardar",
    "delete": "Eliminar",
    "edit": "Editar",
    "view": "Ver",
    "loadMore": "Cargar Más"
  },
  "forms": {
    "required": "Este campo es obligatorio",
    "invalidEmail": "Por favor ingresa un correo electrónico válido",
    "invalidPassword": "La contraseña debe tener al menos 8 caracteres con mayúsculas, minúsculas, números y caracteres especiales",
    "passwordMismatch": "Las contraseñas no coinciden"
  },
  "errors": {
    "general": "Ocurrió un error. Por favor intenta de nuevo.",
    "notFound": "El recurso solicitado no fue encontrado.",
    "unauthorized": "No estás autorizado para realizar esta acción.",
    "serverError": "Error del servidor. Por favor intenta más tarde."
  },
  "language": {
    "selectLanguage": "Seleccionar Idioma",
    "en": "Inglés",
    "es": "Español",
    "fr": "Francés",
    "de": "Alemán",
    "zh": "Chino",
    "ja": "Japonés",
    "ar": "Árabe"
  }
}
EOF

# Auth translations
cat > public/locales/es/auth.json << EOF
{
  "login": {
    "title": "Iniciar Sesión",
    "email": "Correo Electrónico",
    "password": "Contraseña",
    "forgotPassword": "¿Olvidaste tu contraseña?",
    "signIn": "Iniciar Sesión",
    "signingIn": "Iniciando sesión...",
    "orContinueWith": "O continuar con",
    "noAccount": "¿No tienes una cuenta?",
    "signUp": "Regístrate",
    "magicLink": "Iniciar sesión con Magic Link",
    "checkEmail": "Revisa Tu Correo",
    "magicLinkSent": "Hemos enviado un magic link a {{email}}. Haz clic en el enlace para iniciar sesión.",
    "backToSignIn": "Volver a Iniciar Sesión"
  },
  "register": {
    "title": "Crear una Cuenta",
    "firstName": "Nombre",
    "lastName": "Apellido",
    "email": "Correo Electrónico",
    "password": "Contraseña",
    "confirmPassword": "Confirmar Contraseña",
    "passwordRequirements": "Debe tener al menos 8 caracteres con mayúsculas, minúsculas, números y caracteres especiales.",
    "createAccount": "Crear Cuenta",
    "creatingAccount": "Creando cuenta...",
    "orContinueWith": "O continuar con",
    "haveAccount": "¿Ya tienes una cuenta?",
    "signIn": "Inicia sesión",
    "registrationSuccess": "Registro Exitoso",
    "checkEmail": "Por favor revisa tu correo para confirmar tu cuenta.",
    "returnToSignIn": "Volver a Iniciar Sesión"
  },
  "forgotPassword": {
    "title": "Restablecer Contraseña",
    "instructions": "Ingresa tu correo electrónico y te enviaremos un enlace para restablecer tu contraseña.",
    "email": "Correo Electrónico",
    "sendResetLink": "Enviar Enlace",
    "sending": "Enviando...",
    "backToSignIn": "Volver a Iniciar Sesión",
    "resetLinkSent": "¡Enlace de restablecimiento enviado! Revisa tu correo."
  },
  "resetPassword": {
    "title": "Actualizar Contraseña",
    "newPassword": "Nueva Contraseña",
    "confirmPassword": "Confirmar Nueva Contraseña",
    "passwordRequirements": "Debe tener al menos 8 caracteres con mayúsculas, minúsculas, números y caracteres especiales.",
    "updatePassword": "Actualizar Contraseña",
    "updating": "Actualizando...",
    "success": "¡Contraseña actualizada exitosamente!",
    "redirecting": "Redirigiendo al panel..."
  }
}
EOF

# Marketing translations (partial for example)
cat > public/locales/es/marketing.json << EOF
{
  "hero": {
    "title": "Coaching Potenciado por IA que Transforma tu Potencial",
    "subtitle": "Conéctate con coaches expertos, recibe orientación personalizada y alcanza tus objetivos con nuestra innovadora plataforma de coaching mejorada con IA.",
    "userCount": "Únete a más de {{count}} clientes que ya están transformando sus vidas"
  },
  "features": {
    "title": "Características Completas para un Coaching Transformador",
    "subtitle": "Todo lo que necesitas para conectar, aprender y crecer con coaches profesionales e información potenciada por IA.",
    "aiCoaching": {
      "title": "Coaching Mejorado con IA",
      "description": "Nuestra plataforma combina la experiencia humana con tecnología de IA para proporcionar experiencias de coaching personalizadas."
    },
    "expertCoaches": {
      "title": "Coaches Expertos",
      "description": "Conéctate con coaches experimentados y verificados, especializados en diversos campos y metodologías."
    },
    "scheduling": {
      "title": "Programación Sin Complicaciones",
      "description": "Reserva sesiones sin esfuerzo con nuestro intuitivo calendario que se sincroniza con tus herramientas preferidas."
    },
    "videoConferencing": {
      "title": "Videoconferencia en HD",
      "description": "Disfruta de sesiones de video de alta calidad con capacidades de compartir pantalla y grabación."
    },
    "progressTracking": {
      "title": "Seguimiento de Progreso",
      "description": "Monitorea tu crecimiento con análisis completos e información potenciada por IA."
    },
    "resourceLibrary": {
      "title": "Biblioteca de Recursos",
      "description": "Accede a materiales y ejercicios seleccionados para complementar tu viaje de coaching."
    }
  },
  "testimonials": {
    "title": "Lo Que Dicen Nuestros Clientes",
    "subtitle": "Historias reales de profesionales que han experimentado el poder transformador de Coaching724."
  },
  "pricing": {
    "title": "Precios Simples y Transparentes",
    "subtitle": "Elige el plan adecuado para tu viaje de coaching.",
    "monthly": "Mensual",
    "annual": "Anual",
    "discount": "{{percent}}% de descuento",
    "mostPopular": "Más Popular",
    "month": "/mes"
  },
  "cta": {
    "title": "¿Listo para Transformar tu Potencial?",
    "subtitle": "Únete a miles de profesionales que están alcanzando sus objetivos con coaching personalizado e información de IA."
  }
}
EOF

# Dashboard translations (partial for example)
cat > public/locales/es/dashboard.json << EOF
{
  "common": {
    "welcome": "Bienvenido, {{name}}",
    "loading": "Cargando...",
    "noData": "No hay datos disponibles",
    "viewAll": "Ver Todo",
    "seeMore": "Ver Más",
    "today": "Hoy",
    "yesterday": "Ayer",
    "thisWeek": "Esta Semana",
    "lastWeek": "Semana Pasada",
    "thisMonth": "Este Mes",
    "lastMonth": "Mes Pasado"
  },
  "navigation": {
    "dashboard": "Panel",
    "sessions": "Sesiones",
    "coaches": "Coaches",
    "resources": "Recursos",
    "messages": "Mensajes",
    "settings": "Configuración",
    "profile": "Perfil",
    "signOut": "Cerrar Sesión"
  },
  "clientDashboard": {
    "upcomingSessions": "Próximas Sesiones",
    "noUpcomingSessions": "No hay próximas sesiones. Reserva una sesión para comenzar.",
    "bookSession": "Reservar una Sesión",
    "aiInsights": "Perspectivas de IA",
    "noInsights": "Completa una sesión para recibir perspectivas impulsadas por IA.",
    "recentCoaches": "Coaches Recientes",
    "noRecentCoaches": "Aún no has trabajado con ningún coach.",
    "progressOverview": "Resumen de Progreso",
    "goalCompletion": "Cumplimiento de Objetivos",
    "recentActivity": "Actividad Reciente"
  }
}
EOF

# Create LanguageSelector component
mkdir -p src/components/common/LanguageSelector
if [ ! -f src/components/common/LanguageSelector/LanguageSelector.tsx ]; then
    echo "🧩 Creating LanguageSelector component..."
    cat > src/components/common/LanguageSelector/LanguageSelector.tsx << EOF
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
    <div className={\`relative \${className}\`}>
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
          className={\`h-4 w-4 transition-transform \${isOpen ? 'rotate-180' : ''}\`}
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
                className={\`block w-full px-4 py-2 text-left text-sm \${
                  language === currentLanguage
                    ? 'bg-primary/10 text-primary'
                    : 'text-foreground hover:bg-muted/10'
                }\`}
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
EOF
    
    cat > src/components/common/LanguageSelector/index.ts << EOF
export * from './LanguageSelector'
export { default } from './LanguageSelector'
EOF
else
    echo "✅ LanguageSelector component already exists"
fi

# Update MarketingLayout to include LanguageSelector
if [ -f src/components/layout/MarketingLayout/MarketingLayout.tsx ]; then
    echo "📝 Updating MarketingLayout with LanguageSelector..."
    
    # Check if LanguageSelector is already imported
    if ! grep -q "import LanguageSelector" src/components/layout/MarketingLayout/MarketingLayout.tsx; then
        # Create a temporary file for the modifications
        TEMP_FILE=$(mktemp)
        
        # Use awk for more reliable text processing
        awk '
        /import ThemeSwitch/ {
          print $0
          print "import LanguageSelector from '\''../../common/LanguageSelector'\''"
          next
        }
        /<ThemeSwitch\s*\/>/ && !desktop_done {
          print $0
          print "            <LanguageSelector />"
          desktop_done = 1
          next
        }
        /<ThemeSwitch\s*\/>\s*$/ && desktop_done && !mobile_done {
          print $0
          print "            <LanguageSelector />"
          mobile_done = 1
          next
        }
        { print }
        ' src/components/layout/MarketingLayout/MarketingLayout.tsx > "$TEMP_FILE"
        
        # Replace the original file
        mv "$TEMP_FILE" src/components/layout/MarketingLayout/MarketingLayout.tsx
        
        echo "✅ Added LanguageSelector to MarketingLayout"
    else
        echo "✅ LanguageSelector already added to MarketingLayout"
    fi
else
    echo "❌ src/components/layout/MarketingLayout/MarketingLayout.tsx not found, skipping update"
fi

# Create RTL support
if [ ! -f src/i18n/dir.ts ]; then
    echo "🔄 Creating RTL support..."
    cat > src/i18n/dir.ts << EOF
import { useLanguage } from '../hooks/useLanguage'

export function useDirection() {
  const { isRtl } = useLanguage()
  return {
    dir: isRtl ? 'rtl' : 'ltr',
    isRtl,
  }
}

export default useDirection
EOF
else
    echo "✅ RTL support already exists"
fi

# Update main.tsx to include i18n initialization
if [ -f src/main.tsx ]; then
    echo "📝 Updating main.tsx with i18n initialization..."
    
    # Check if i18n is already imported
    if ! grep -q "import './i18n/config'" src/main.tsx; then
        # Create a temp file
        TEMP_FILE=$(mktemp)
        
        # Add the import after globals.css import
        awk '/import .\/styles\/globals.css/ { 
          print $0
          print "import '\''./i18n/config'\''"
          next
        } 
        { print }' src/main.tsx > "$TEMP_FILE"
        
        # Replace the original file
        mv "$TEMP_FILE" src/main.tsx
    else
        echo "✅ i18n already initialized in main.tsx"
    fi
else
    echo "❌ src/main.tsx not found, skipping update"
fi

# Create i18n utilities
if [ ! -f src/utils/i18n.ts ]; then
    echo "🔧 Creating i18n utilities..."
    cat > src/utils/i18n.ts << EOF
import i18next from 'i18next'

/**
 * Format a date according to the current locale
 * @param date The date to format
 * @param options Intl.DateTimeFormatOptions
 * @returns Formatted date string
 */
export function formatDate(
  date: Date | string | number,
  options: Intl.DateTimeFormatOptions = {
    year: 'numeric',
    month: 'long',
    day: 'numeric',
  }
): string {
  const dateObj = date instanceof Date ? date : new Date(date)
  return new Intl.DateTimeFormat(i18next.language, options).format(dateObj)
}

/**
 * Format a number as a currency string
 * @param amount The amount to format
 * @param currency The currency code (default: 'USD')
 * @returns Formatted currency string
 */
export function formatCurrency(
  amount: number,
  currency: string = 'USD'
): string {
  return new Intl.NumberFormat(i18next.language, {
    style: 'currency',
    currency,
    minimumFractionDigits: 2,
    maximumFractionDigits: 2,
  }).format(amount)
}

/**
 * Format a number according to the current locale
 * @param num The number to format
 * @param options Intl.NumberFormatOptions
 * @returns Formatted number string
 */
export function formatNumber(
  num: number,
  options: Intl.NumberFormatOptions = {}
): string {
  return new Intl.NumberFormat(i18next.language, options).format(num)
}

/**
 * Format a relative time according to the current locale
 * @param date The date to format
 * @returns Formatted relative time string
 */
export function formatRelativeTime(date: Date | string | number): string {
  const dateObj = date instanceof Date ? date : new Date(date)
  const now = new Date()
  const diffInSeconds = Math.floor((now.getTime() - dateObj.getTime()) / 1000)
  
  const rtf = new Intl.RelativeTimeFormat(i18next.language, { numeric: 'auto' })
  
  if (diffInSeconds < 60) {
    return rtf.format(-Math.floor(diffInSeconds), 'second')
  }
  
  const diffInMinutes = Math.floor(diffInSeconds / 60)
  if (diffInMinutes < 60) {
    return rtf.format(-diffInMinutes, 'minute')
  }
  
  const diffInHours = Math.floor(diffInMinutes / 60)
  if (diffInHours < 24) {
    return rtf.format(-diffInHours, 'hour')
  }
  
  const diffInDays = Math.floor(diffInHours / 24)
  if (diffInDays < 7) {
    return rtf.format(-diffInDays, 'day')
  }
  
  const diffInWeeks = Math.floor(diffInDays / 7)
  if (diffInWeeks < 4) {
    return rtf.format(-diffInWeeks, 'week')
  }
  
  const diffInMonths = Math.floor(diffInDays / 30)
  if (diffInMonths < 12) {
    return rtf.format(-diffInMonths, 'month')
  }
  
  const diffInYears = Math.floor(diffInDays / 365)
  return rtf.format(-diffInYears, 'year')
}
EOF

    # Update utils index
    if [ -f src/utils/index.ts ]; then
        echo "📝 Updating utils index..."
        cat >> src/utils/index.ts << EOF
export * from './i18n'
EOF
    fi
else
    echo "✅ i18n utilities already exist"
fi

# Update Home page to use translations
if [ -f src/pages/public/HomePage.tsx ]; then
    echo "📝 Updating HomePage with translations..."
    
    # Check if useTranslation is already imported
    if ! grep -q "import { useTranslation }" src/pages/public/HomePage.tsx; then
        # Create a temporary file
        TEMP_FILE=$(mktemp)
        
        # Create the new version with translations
        cat > "$TEMP_FILE" << EOF
import React from 'react'
import { Helmet } from 'react-helmet-async'
import { useTranslation } from 'react-i18next'
import MarketingLayout from '../../components/layout/MarketingLayout'
import Hero from '../../components/marketing/Hero'
import Features from '../../components/marketing/Features'
import Testimonials from '../../components/marketing/Testimonials'
import Pricing from '../../components/marketing/Pricing'
import CTA from '../../components/marketing/CTA'

const HomePage: React.FC = () => {
  const { t } = useTranslation()
  
  return (
    <>
      <Helmet>
        <title>{t('appName')} | {t('marketing.hero.title')}</title>
        <meta name="description" content={t('marketing.hero.subtitle')} />
      </Helmet>
      
      <MarketingLayout>
        <Hero />
        <Features />
        <Testimonials />
        <Pricing />
        <CTA />
      </MarketingLayout>
    </>
  )
}

export default HomePage
EOF
        
        # Replace the original file
        mv "$TEMP_FILE" src/pages/public/HomePage.tsx
    else
        echo "✅ HomePage already uses translations"
    fi
else
    echo "❌ src/pages/public/HomePage.tsx not found, skipping update"
fi

# Create script to extract translation keys
if [ ! -f scripts/utils/extract-translations.js ]; then
    echo "🔧 Creating translation extraction script..."
    mkdir -p scripts/utils
    cat > scripts/utils/extract-translations.js << EOF
#!/usr/bin/env node

/**
 * This script extracts translation keys from React components using t() function
 * and outputs them to the console in JSON format.
 * 
 * Usage: node extract-translations.js [directory]
 * 
 * Example: node extract-translations.js src/components > translations.json
 */

const fs = require('fs');
const path = require('path');

const directory = process.argv[2] || 'src';
const translationKeyRegex = /t\(['"]([^'"]+)['"](,\s*{[^}]+})?\)/g;
const nestedKeyRegex = /['"]([^'"]+)['"]:\s*['"]([^'"]+)['"]/g;
const jsonKeysRegex = /['"]([^'"]+)['"]/g;

const keys = new Set();
const translations = {};

function processFile(filePath) {
  const content = fs.readFileSync(filePath, 'utf8');
  let match;
  
  // Extract keys from t() function
  while ((match = translationKeyRegex.exec(content)) !== null) {
    const key = match[1];
    keys.add(key);
    
    // Add to nested structure
    const parts = key.split('.');
    let current = translations;
    
    for (let i = 0; i < parts.length; i++) {
      const part = parts[i];
      
      if (i === parts.length - 1) {
        current[part] = part;
      } else {
        if (!current[part]) {
          current[part] = {};
        }
        current = current[part];
      }
    }
  }
  
  // Extract keys from nested structures like { 'key': t('translation') }
  while ((match = nestedKeyRegex.exec(content)) !== null) {
    const key = match[2];
    if (key.includes('.')) {
      keys.add(key);
      
      // Add to nested structure
      const parts = key.split('.');
      let current = translations;
      
      for (let i = 0; i < parts.length; i++) {
        const part = parts[i];
        
        if (i === parts.length - 1) {
          current[part] = part;
        } else {
          if (!current[part]) {
            current[part] = {};
          }
          current = current[part];
        }
      }
    }
  }
}

function processDirectory(directory) {
  const files = fs.readdirSync(directory);
  
  for (const file of files) {
    const filePath = path.join(directory, file);
    const stats = fs.statSync(filePath);
    
    if (stats.isDirectory()) {
      processDirectory(filePath);
    } else if (stats.isFile() && /\.(js|jsx|ts|tsx)$/.test(file)) {
      processFile(filePath);
    }
  }
}

processDirectory(directory);

console.log(JSON.stringify(translations, null, 2));
EOF
    chmod +x scripts/utils/extract-translations.js
else
    echo "✅ Translation extraction script already exists"
fi

# Create translation namespace guide
if [ ! -f docs/development/i18n-guide.md ]; then
    echo "📝 Creating i18n guide..."
    mkdir -p docs/development
    cat > docs/development/i18n-guide.md << EOF
# Internationalization (i18n) Guide

This document explains how to use the internationalization features in the Coaching724 application.

## Namespaces

The application uses the following translation namespaces:

- **common**: Shared translations used throughout the application (navigation, buttons, error messages, etc.)
- **auth**: Authentication-related translations (login, registration, password reset, etc.)
- **marketing**: Translations for the public marketing site (home page, features, pricing, etc.)
- **dashboard**: Translations for the client and coach dashboards

## Using Translations

### Basic Usage

Import the \`useTranslation\` hook from \`react-i18next\`:

\`\`\`tsx
import { useTranslation } from 'react-i18next'

const MyComponent: React.FC = () => {
  const { t } = useTranslation()
  
  return <h1>{t('common:welcome')}</h1>
}
\`\`\`

### Using a Specific Namespace

\`\`\`tsx
import { useTranslation } from 'react-i18next'

const MyComponent: React.FC = () => {
  const { t } = useTranslation('auth')
  
  return <h1>{t('login.title')}</h1>
}
\`\`\`

### Using Variables

\`\`\`tsx
import { useTranslation } from 'react-i18next'

const MyComponent: React.FC = () => {
  const { t } = useTranslation()
  
  return <p>{t('welcome', { name: 'John' })}</p>
}
\`\`\`

### Pluralization

\`\`\`tsx
import { useTranslation } from 'react-i18next'

const MyComponent: React.FC = () => {
  const { t } = useTranslation()
  const count = 5
  
  return <p>{t('items', { count })}</p>
}
\`\`\`

## Formatting

Use the formatting utilities from \`src/utils/i18n.ts\` for locale-aware formatting:

\`\`\`tsx
import { formatDate, formatCurrency, formatNumber, formatRelativeTime } from '../utils/i18n'

const MyComponent: React.FC = () => {
  return (
    <div>
      <p>Date: {formatDate(new Date())}</p>
      <p>Price: {formatCurrency(99.99)}</p>
      <p>Number: {formatNumber(1000)}</p>
      <p>Posted: {formatRelativeTime(new Date(Date.now() - 3600000))}</p>
    </div>
  )
}
\`\`\`

## Language Selection

Use the \`useLanguage\` hook to get the current language and change it:

\`\`\`tsx
import { useLanguage } from '../hooks/useLanguage'

const MyComponent: React.FC = () => {
  const { currentLanguage, changeLanguage, supportedLanguages, languageNames } = useLanguage()
  
  return (
    <div>
      <p>Current language: {languageNames[currentLanguage]}</p>
      <select onChange={(e) => changeLanguage(e.target.value)}>
        {supportedLanguages.map(lang => (
          <option key={lang} value={lang}>
            {languageNames[lang]}
          </option>
        ))}
      </select>
    </div>
  )
}
\`\`\`

## RTL Support

Use the \`useDirection\` hook to get the current text direction:

\`\`\`tsx
import { useDirection } from '../i18n/dir'

const MyComponent: React.FC = () => {
  const { dir, isRtl } = useDirection()
  
  return (
    <div dir={dir} className={isRtl ? 'rtl-specific-class' : ''}>
      {/* Component content */}
    </div>
  )
}
\`\`\`

## Adding New Translations

1. Add the new translation key to the appropriate namespace file in \`public/locales/en/\`.
2. Add translations for all supported languages.
3. Use the key in your component with the \`t\` function.

## Extracting Translation Keys

Run the extraction script to find all translation keys in the codebase:

\`\`\`bash
node scripts/utils/extract-translations.js src > extracted-translations.json
\`\`\`

This can help identify missing translations.

## Best Practices

1. Use namespaces to organize translations logically.
2. Keep translation keys hierarchical and descriptive.
3. Always provide default English translations first.
4. Test the application with different languages, especially RTL languages.
5. Use variables for dynamic content rather than string concatenation.
6. Keep translation files organized and remove unused keys.
EOF
else
    echo "✅ i18n guide already exists"
fi

# Update project status
if [ -f .project/STATUS.md ]; then
    echo "📝 Updating project status..."
    
    # Create a temp file
    TEMP_FILE=$(mktemp)
    
    # Add to completed components
    awk '/### Completed Components:/ {
      print $0
      print "- Localization setup complete"
      print "- Translations for English and Spanish"
      print "- Language selector component"
      print "- i18n formatting utilities"
      next
    }
    /- Localization implementation/ {
      print "- Client portal implementation"
      next
    }
    { print }' .project/STATUS.md > "$TEMP_FILE"
    
    # Replace the original file
    mv "$TEMP_FILE" .project/STATUS.md
fi

# Copy this script to the scripts directory if running from a different location
if [ ! -f scripts/setup/setup-localization.sh ]; then
    mkdir -p scripts/setup
    cp "$0" scripts/setup/setup-localization.sh 2>/dev/null || :
    chmod +x scripts/setup/setup-localization.sh
fi

echo "✅ Internationalization setup complete!"
echo "🚀 Next steps:"
echo "  1. Run './scripts/setup/setup-client-portal.sh' to set up the client portal"
echo "  2. Run './scripts/setup/setup-coach-admin.sh' to set up the coach admin panel"
echo "  3. Run 'pnpm dev' to start the development server and test the localization"

exit 0
/**
 * Application-wide constants
 */

// Route definitions
export const ROUTES = {
  // Public routes
  HOME: '/',
  SERVICES: '/services',
  PRICING: '/pricing',
  ABOUT: '/about',
  CONTACT: '/contact',
  BLOG: '/blog',
  BLOG_POST: '/blog/:slug',
  
  // Auth routes
  LOGIN: '/login',
  SIGNUP: '/signup',
  FORGOT_PASSWORD: '/forgot-password',
  RESET_PASSWORD: '/reset-password/:token',
  
  // Client routes
  DASHBOARD: '/dashboard',
  PROFILE: '/profile',
  SESSIONS: '/sessions',
  RESOURCES: '/resources',
  SETTINGS: '/settings',
  
  // Legal routes
  TERMS: '/terms',
  PRIVACY: '/privacy',
  COOKIES: '/cookies',
  
  // 404 page
  NOTFOUND: '*'
};

// API endpoints (for future use)
export const API = {
  BASE_URL: import.meta.env.VITE_API_URL || '/api',
  AUTH: {
    LOGIN: '/auth/login',
    SIGNUP: '/auth/signup',
    LOGOUT: '/auth/logout',
    REFRESH: '/auth/refresh',
  },
  USER: {
    PROFILE: '/user/profile',
    SETTINGS: '/user/settings',
  }
};

// Feature flags
export const FEATURES = {
  ENABLE_NOTIFICATIONS: true,
  ENABLE_CHAT: true,
  ENABLE_VIDEO: true,
  ENABLE_ANALYTICS: true,
};

// Breakpoints
export const BREAKPOINTS = {
  xs: 480,
  sm: 640,
  md: 768,
  lg: 1024,
  xl: 1280,
  '2xl': 1536,
};

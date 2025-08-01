/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        background: {
          DEFAULT: '#F2F2F5',
          dark: '#1E2A38'
        },
        foreground: {
          DEFAULT: '#1E2A38',
          dark: '#F2F2F5'
        },
        primary: { 
          DEFAULT: '#17A79D', 
          hover: '#148F77', 
          active: '#0F5C51',
          light: '#E6F7F6'
        },
        secondary: { 
          DEFAULT: '#8E44AD', 
          hover: '#7A3590', 
          active: '#682D7A',
          light: '#F5EBFA'
        },
        highlight: {
          DEFAULT: '#D4AF37',
          hover: '#C1A033',
          active: '#A38A2A',
          light: '#FBF6E6'
        },
        muted: {
          DEFAULT: '#6B7280',
          hover: '#4B5563',
          light: '#F3F4F6'
        }
      },
      fontFamily: {
        sans: ['SF Pro Text', 'Inter', 'system-ui', 'sans-serif'],
        display: ['SF Pro Display', 'Inter', 'system-ui', 'sans-serif'],
      }
    },
  },
  plugins: [],
}

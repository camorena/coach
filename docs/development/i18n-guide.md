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

Import the `useTranslation` hook from `react-i18next`:

```tsx
import { useTranslation } from 'react-i18next'

const MyComponent: React.FC = () => {
  const { t } = useTranslation()

  return <h1>{t('common:welcome')}</h1>
}
```

### Using a Specific Namespace

```tsx
import { useTranslation } from 'react-i18next'

const MyComponent: React.FC = () => {
  const { t } = useTranslation('auth')

  return <h1>{t('login.title')}</h1>
}
```

### Using Variables

```tsx
import { useTranslation } from 'react-i18next'

const MyComponent: React.FC = () => {
  const { t } = useTranslation()

  return <p>{t('welcome', { name: 'John' })}</p>
}
```

### Pluralization

```tsx
import { useTranslation } from 'react-i18next'

const MyComponent: React.FC = () => {
  const { t } = useTranslation()
  const count = 5

  return <p>{t('items', { count })}</p>
}
```

## Formatting

Use the formatting utilities from `src/utils/i18n.ts` for locale-aware formatting:

```tsx
import {
  formatDate,
  formatCurrency,
  formatNumber,
  formatRelativeTime,
} from '../utils/i18n'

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
```

## Language Selection

Use the `useLanguage` hook to get the current language and change it:

```tsx
import { useLanguage } from '../hooks/useLanguage'

const MyComponent: React.FC = () => {
  const { currentLanguage, changeLanguage, supportedLanguages, languageNames } =
    useLanguage()

  return (
    <div>
      <p>Current language: {languageNames[currentLanguage]}</p>
      <select onChange={e => changeLanguage(e.target.value)}>
        {supportedLanguages.map(lang => (
          <option key={lang} value={lang}>
            {languageNames[lang]}
          </option>
        ))}
      </select>
    </div>
  )
}
```

## RTL Support

Use the `useDirection` hook to get the current text direction:

```tsx
import { useDirection } from '../i18n/dir'

const MyComponent: React.FC = () => {
  const { dir, isRtl } = useDirection()

  return (
    <div dir={dir} className={isRtl ? 'rtl-specific-class' : ''}>
      {/* Component content */}
    </div>
  )
}
```

## Adding New Translations

1. Add the new translation key to the appropriate namespace file in `public/locales/en/`.
2. Add translations for all supported languages.
3. Use the key in your component with the `t` function.

## Extracting Translation Keys

Run the extraction script to find all translation keys in the codebase:

```bash
node scripts/utils/extract-translations.js src > extracted-translations.json
```

This can help identify missing translations.

## Best Practices

1. Use namespaces to organize translations logically.
2. Keep translation keys hierarchical and descriptive.
3. Always provide default English translations first.
4. Test the application with different languages, especially RTL languages.
5. Use variables for dynamic content rather than string concatenation.
6. Keep translation files organized and remove unused keys.

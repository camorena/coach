import { useLanguage } from '../hooks/useLanguage'

export function useDirection() {
  const { isRtl } = useLanguage()
  return {
    dir: isRtl ? 'rtl' : 'ltr',
    isRtl,
  }
}

export default useDirection

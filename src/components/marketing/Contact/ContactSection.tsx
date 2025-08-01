import React, { useState } from 'react'
import { useTranslation } from 'react-i18next'
import Button from '../../common/Button'
import Card from '../../common/Card'

export interface ContactSectionProps {
  className?: string
  title?: string
  subtitle?: string
}

export const ContactSection: React.FC<ContactSectionProps> = ({
  className = '',
  title,
  subtitle,
}) => {
  const { t } = useTranslation()
  const [formState, setFormState] = useState({
    name: '',
    email: '',
    subject: '',
    message: '',
  })
  const [formStatus, setFormStatus] = useState<'idle' | 'submitting' | 'success' | 'error'>('idle')

  const defaultTitle = t('contact.title', 'Get in Touch')
  const defaultSubtitle = t('contact.subtitle', 'Have questions or need more information? Our team is here to help.')

  const handleChange = (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement | HTMLSelectElement>) => {
    const { name, value } = e.target
    setFormState((prev) => ({ ...prev, [name]: value }))
  }

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setFormStatus('submitting')

    // Mock form submission - replace with actual API call in production
    try {
      // Simulate API call
      await new Promise((resolve) => setTimeout(resolve, 1500))
      
      // Mock success
      setFormStatus('success')
      setFormState({
        name: '',
        email: '',
        subject: '',
        message: '',
      })
    } catch (error) {
      console.error('Error submitting form:', error)
      setFormStatus('error')
    }
  }

  return (
    <section className={`py-16 ${className}`}>
      <div className="container mx-auto px-4 md:px-6">
        <div className="max-w-3xl mx-auto text-center mb-12">
          <h2 className="text-3xl md:text-4xl font-bold mb-4 font-display">
            {title || defaultTitle}
          </h2>
          <p className="text-xl text-muted">
            {subtitle || defaultSubtitle}
          </p>
        </div>

        <div className="grid grid-cols-1 lg:grid-cols-2 gap-12">
          <div>
            <h3 className="text-2xl font-bold mb-6">{t('contact.formTitle', 'Send Us a Message')}</h3>
            <Card>
              {formStatus === 'success' ? (
                <div className="text-center py-8">
                  <div className="text-success mb-4">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-16 h-16 mx-auto">
                      <path fillRule="evenodd" d="M2.25 12c0-5.385 4.365-9.75 9.75-9.75s9.75 4.365 9.75 9.75-4.365 9.75-9.75 9.75S2.25 17.385 2.25 12zm13.36-1.814a.75.75 0 10-1.22-.872l-3.236 4.53L9.53 12.22a.75.75 0 00-1.06 1.06l2.25 2.25a.75.75 0 001.14-.094l3.75-5.25z" clipRule="evenodd" />
                    </svg>
                  </div>
                  <h4 className="text-xl font-bold mb-2">{t('contact.successTitle', 'Message Sent!')}</h4>
                  <p className="text-muted mb-6">{t('contact.successMessage', 'Thank you for reaching out. We\'ll get back to you as soon as possible.')}</p>
                  <Button 
                    onClick={() => setFormStatus('idle')}
                    variant="outline"
                  >
                    {t('contact.sendAnother', 'Send Another Message')}
                  </Button>
                </div>
              ) : (
                <form onSubmit={handleSubmit}>
                  <div className="form-control">
                    <label htmlFor="name" className="label">{t('contact.form.name', 'Name')}</label>
                    <input
                      type="text"
                      id="name"
                      name="name"
                      value={formState.name}
                      onChange={handleChange}
                      className="input"
                      required
                    />
                  </div>

                  <div className="form-control">
                    <label htmlFor="email" className="label">{t('contact.form.email', 'Email')}</label>
                    <input
                      type="email"
                      id="email"
                      name="email"
                      value={formState.email}
                      onChange={handleChange}
                      className="input"
                      required
                    />
                  </div>

                  <div className="form-control">
                    <label htmlFor="subject" className="label">{t('contact.form.subject', 'Subject')}</label>
                    <select
                      id="subject"
                      name="subject"
                      value={formState.subject}
                      onChange={handleChange}
                      className="select"
                      required
                    >
                      <option value="">{t('contact.form.selectSubject', 'Select a subject')}</option>
                      <option value="general">{t('contact.form.subjects.general', 'General Inquiry')}</option>
                      <option value="pricing">{t('contact.form.subjects.pricing', 'Pricing Question')}</option>
                      <option value="support">{t('contact.form.subjects.support', 'Technical Support')}</option>
                      <option value="demo">{t('contact.form.subjects.demo', 'Request a Demo')}</option>
                      <option value="feedback">{t('contact.form.subjects.feedback', 'Feedback')}</option>
                    </select>
                  </div>

                  <div className="form-control">
                    <label htmlFor="message" className="label">{t('contact.form.message', 'Message')}</label>
                    <textarea
                      id="message"
                      name="message"
                      rows={5}
                      value={formState.message}
                      onChange={handleChange}
                      className="textarea"
                      required
                    ></textarea>
                  </div>

                  <Button
                    type="submit"
                    fullWidth
                    isLoading={formStatus === 'submitting'}
                    className="mt-4"
                  >
                    {t('contact.form.submit', 'Send Message')}
                  </Button>

                  {formStatus === 'error' && (
                    <div className="mt-4 p-3 bg-error/10 text-error rounded">
                      {t('contact.form.error', 'There was an error submitting your message. Please try again.')}
                    </div>
                  )}
                </form>
              )}
            </Card>
          </div>

          <div>
            <h3 className="text-2xl font-bold mb-6">{t('contact.infoTitle', 'Contact Information')}</h3>
            <Card className="mb-6">
              <div className="flex items-start mb-6">
                <div className="text-primary mr-4">
                  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-6 h-6">
                    <path fillRule="evenodd" d="M11.54 22.351l.07.04.028.016a.76.76 0 00.723 0l.028-.015.071-.041a16.975 16.975 0 001.144-.742 19.58 19.58 0 002.683-2.282c1.944-1.99 3.963-4.98 3.963-8.827a8.25 8.25 0 00-16.5 0c0 3.846 2.02 6.837 3.963 8.827a19.58 19.58 0 002.682 2.282 16.975 16.975 0 001.145.742zM12 13.5a3 3 0 100-6 3 3 0 000 6z" clipRule="evenodd" />
                  </svg>
                </div>
                <div>
                  <h4 className="font-semibold mb-1">{t('contact.address.title', 'Address')}</h4>
                  <p className="text-muted">
                    123 Coaching Street<br />
                    San Francisco, CA 94107<br />
                    United States
                  </p>
                </div>
              </div>

              <div className="flex items-start mb-6">
                <div className="text-primary mr-4">
                  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-6 h-6">
                    <path fillRule="evenodd" d="M1.5 4.5a3 3 0 013-3h1.372c.86 0 1.61.586 1.819 1.42l1.105 4.423a1.875 1.875 0 01-.694 1.955l-1.293.97c-.135.101-.164.249-.126.352a11.285 11.285 0 006.697 6.697c.103.038.25.009.352-.126l.97-1.293a1.875 1.875 0 011.955-.694l4.423 1.105c.834.209 1.42.959 1.42 1.82V19.5a3 3 0 01-3 3h-2.25C8.552 22.5 1.5 15.448 1.5 6.75V4.5z" clipRule="evenodd" />
                  </svg>
                </div>
                <div>
                  <h4 className="font-semibold mb-1">{t('contact.phone.title', 'Phone')}</h4>
                  <p className="text-muted">
                    +1 (555) 123-4567
                  </p>
                </div>
              </div>

              <div className="flex items-start">
                <div className="text-primary mr-4">
                  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="w-6 h-6">
                    <path d="M1.5 8.67v8.58a3 3 0 003 3h15a3 3 0 003-3V8.67l-8.928 5.493a3 3 0 01-3.144 0L1.5 8.67z" />
                    <path d="M22.5 6.908V6.75a3 3 0 00-3-3h-15a3 3 0 00-3 3v.158l9.714 5.978a1.5 1.5 0 001.572 0L22.5 6.908z" />
                  </svg>
                </div>
                <div>
                  <h4 className="font-semibold mb-1">{t('contact.email.title', 'Email')}</h4>
                  <p className="text-muted">
                    info@coaching724.com
                  </p>
                </div>
              </div>
            </Card>

            <h3 className="text-2xl font-bold mb-6">{t('contact.hours.title', 'Business Hours')}</h3>
            <Card>
              <div className="space-y-3">
                <div className="flex justify-between">
                  <span>{t('contact.hours.monday', 'Monday - Friday')}</span>
                  <span className="font-medium">9:00 AM - 6:00 PM</span>
                </div>
                <div className="flex justify-between">
                  <span>{t('contact.hours.saturday', 'Saturday')}</span>
                  <span className="font-medium">10:00 AM - 4:00 PM</span>
                </div>
                <div className="flex justify-between">
                  <span>{t('contact.hours.sunday', 'Sunday')}</span>
                  <span className="font-medium">{t('contact.hours.closed', 'Closed')}</span>
                </div>
              </div>
            </Card>
          </div>
        </div>
      </div>
    </section>
  )
}

export default ContactSection

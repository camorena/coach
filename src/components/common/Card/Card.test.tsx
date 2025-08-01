import { render, screen, fireEvent } from '@testing-library/react'
import { Card } from './Card'

describe('Card', () => {
  it('renders children correctly', () => {
    render(<Card>Card Content</Card>)
    expect(screen.getByText('Card Content')).toBeInTheDocument()
  })

  it('calls onClick when clicked', () => {
    const handleClick = jest.fn()
    render(<Card onClick={handleClick}>Clickable Card</Card>)
    fireEvent.click(screen.getByText('Clickable Card'))
    expect(handleClick).toHaveBeenCalledTimes(1)
  })

  it('applies different variants', () => {
    const { rerender } = render(<Card variant="default">Default Card</Card>)
    expect(screen.getByText('Default Card').parentElement).toHaveClass('bg-white')
    
    rerender(<Card variant="glass">Glass Card</Card>)
    expect(screen.getByText('Glass Card').parentElement).toHaveClass('backdrop-blur-sm')
  })

  it('applies different rounded styles', () => {
    const { rerender } = render(<Card rounded="sm">Small Rounded</Card>)
    expect(screen.getByText('Small Rounded').parentElement).toHaveClass('rounded-sm')
    
    rerender(<Card rounded="xl">Extra Large Rounded</Card>)
    expect(screen.getByText('Extra Large Rounded').parentElement).toHaveClass('rounded-xl')
  })

  it('applies different shadows', () => {
    const { rerender } = render(<Card shadow="none">No Shadow</Card>)
    expect(screen.getByText('No Shadow').parentElement).not.toHaveClass('shadow')
    
    rerender(<Card shadow="lg">Large Shadow</Card>)
    expect(screen.getByText('Large Shadow').parentElement).toHaveClass('shadow-md')
  })

  it('applies different padding', () => {
    const { rerender } = render(<Card padding="none">No Padding</Card>)
    expect(screen.getByText('No Padding').parentElement).toHaveClass('p-0')
    
    rerender(<Card padding="lg">Large Padding</Card>)
    expect(screen.getByText('Large Padding').parentElement).toHaveClass('p-8')
  })

  it('applies border conditionally', () => {
    const { rerender } = render(<Card border={true}>With Border</Card>)
    expect(screen.getByText('With Border').parentElement).toHaveClass('border')
    
    rerender(<Card border={false}>No Border</Card>)
    expect(screen.getByText('No Border').parentElement).not.toHaveClass('border')
  })
})

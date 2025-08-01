import type { Meta, StoryObj } from '@storybook/react'
import { Card } from './Card'

const meta: Meta<typeof Card> = {
  title: 'Components/Card',
  component: Card,
  parameters: {
    layout: 'centered',
  },
  tags: ['autodocs'],
  argTypes: {
    variant: {
      control: 'select',
      options: ['default', 'glass'],
    },
    rounded: {
      control: 'select',
      options: ['sm', 'md', 'lg', 'xl', '2xl'],
    },
    shadow: {
      control: 'select',
      options: ['none', 'sm', 'md', 'lg', 'xl'],
    },
    padding: {
      control: 'select',
      options: ['none', 'sm', 'md', 'lg', 'xl'],
    },
    border: {
      control: 'boolean',
    },
  },
}

export default meta
type Story = StoryObj<typeof Card>

export const Default: Story = {
  args: {
    children: (
      <div className="w-72">
        <h3 className="text-xl font-bold mb-2">Card Title</h3>
        <p className="text-muted">This is a default card with standard styling.</p>
      </div>
    ),
  },
}

export const Glass: Story = {
  args: {
    variant: 'glass',
    children: (
      <div className="w-72">
        <h3 className="text-xl font-bold mb-2">Glass Card</h3>
        <p className="text-muted">This card has a glassmorphism effect.</p>
      </div>
    ),
  },
}

export const NoBorder: Story = {
  args: {
    border: false,
    children: (
      <div className="w-72">
        <h3 className="text-xl font-bold mb-2">No Border</h3>
        <p className="text-muted">This card has no border.</p>
      </div>
    ),
  },
}

export const ExtraRounded: Story = {
  args: {
    rounded: '2xl',
    children: (
      <div className="w-72">
        <h3 className="text-xl font-bold mb-2">Extra Rounded</h3>
        <p className="text-muted">This card has extra rounded corners.</p>
      </div>
    ),
  },
}

export const LargeShadow: Story = {
  args: {
    shadow: 'xl',
    children: (
      <div className="w-72">
        <h3 className="text-xl font-bold mb-2">Large Shadow</h3>
        <p className="text-muted">This card has a large shadow effect.</p>
      </div>
    ),
  },
}

export const LargePadding: Story = {
  args: {
    padding: 'xl',
    children: (
      <div className="w-72">
        <h3 className="text-xl font-bold mb-2">Large Padding</h3>
        <p className="text-muted">This card has extra large padding.</p>
      </div>
    ),
  },
}

export const Clickable: Story = {
  args: {
    onClick: () => alert('Card clicked!'),
    children: (
      <div className="w-72">
        <h3 className="text-xl font-bold mb-2">Clickable Card</h3>
        <p className="text-muted">Click this card to trigger an action.</p>
      </div>
    ),
  },
}

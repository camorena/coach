#!/bin/bash
# generate-component.sh
# Generates a new React component with TypeScript and optional Storybook story

set -e # Exit on error

# Check if component name is provided
if [ -z "$1" ]; then
  echo "❌ Error: Component name is required"
  echo "Usage: ./scripts/utils/generate-component.sh ComponentName [path/to/directory]"
  exit 1
fi

COMPONENT_NAME="$1"
COMPONENT_DIR="${2:-src/components/common}"

# Create component directory
mkdir -p "$COMPONENT_DIR/$COMPONENT_NAME"

# Create component file
cat > "$COMPONENT_DIR/$COMPONENT_NAME/$COMPONENT_NAME.tsx" << COMP
import React from 'react'

export interface ${COMPONENT_NAME}Props {
  children?: React.ReactNode
  className?: string
}

export const $COMPONENT_NAME: React.FC<${COMPONENT_NAME}Props> = ({ 
  children,
  className = '',
}) => {
  return (
    <div className={`${className}`}>
      {children}
    </div>
  )
}

export default $COMPONENT_NAME
COMP

# Create component test file
cat > "$COMPONENT_DIR/$COMPONENT_NAME/$COMPONENT_NAME.test.tsx" << TEST
import { render, screen } from '@testing-library/react'
import { $COMPONENT_NAME } from './$COMPONENT_NAME'

describe('$COMPONENT_NAME', () => {
  it('renders children correctly', () => {
    render(<$COMPONENT_NAME>Test Content</$COMPONENT_NAME>)
    expect(screen.getByText('Test Content')).toBeInTheDocument()
  })

  it('applies custom className', () => {
    const { container } = render(<$COMPONENT_NAME className="custom-class">Content</$COMPONENT_NAME>)
    expect(container.firstChild).toHaveClass('custom-class')
  })
})
TEST

# Create component story file
cat > "$COMPONENT_DIR/$COMPONENT_NAME/$COMPONENT_NAME.stories.tsx" << STORY
import type { Meta, StoryObj } from '@storybook/react'
import { $COMPONENT_NAME } from './$COMPONENT_NAME'

const meta: Meta<typeof $COMPONENT_NAME> = {
  title: 'Components/$COMPONENT_NAME',
  component: $COMPONENT_NAME,
  parameters: {
    layout: 'centered',
  },
  tags: ['autodocs'],
}

export default meta
type Story = StoryObj<typeof $COMPONENT_NAME>

export const Default: Story = {
  args: {
    children: 'Default $COMPONENT_NAME',
  },
}

export const CustomClass: Story = {
  args: {
    children: 'Custom Class $COMPONENT_NAME',
    className: 'bg-primary text-white p-4 rounded',
  },
}
STORY

# Create index file for easy imports
cat > "$COMPONENT_DIR/$COMPONENT_NAME/index.ts" << INDEX
export * from './$COMPONENT_NAME'
export { default } from './$COMPONENT_NAME'
INDEX

echo "✅ Component $COMPONENT_NAME created successfully in $COMPONENT_DIR/$COMPONENT_NAME"

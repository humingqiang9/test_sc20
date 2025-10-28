import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders component with name prop', () => {
    render(<MyComponent name="John" />);
    
    const headingElement = screen.getByRole('heading', { 
      name: /hello, john!/i 
    });
    expect(headingElement).toBeInTheDocument();
  });

  test('renders children when provided', () => {
    render(
      <MyComponent name="Jane">
        <span>Child content</span>
      </MyComponent>
    );
    
    const childElement = screen.getByText(/child content/i);
    expect(childElement).toBeInTheDocument();
  });

  test('does not render children container when no children provided', () => {
    render(<MyComponent name="Bob" />);
    
    const childrenDiv = screen.queryByTestId('children');
    expect(childrenDiv).not.toBeInTheDocument();
  });

  test('applies correct class to root element', () => {
    render(<MyComponent name="Alice" />);
    
    const rootElement = screen.getByTestId('my-component');
    expect(rootElement).toHaveClass('my-component');
  });
});
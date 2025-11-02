import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<MyComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('renders without crashing with empty props', () => {
    render(<MyComponent />);
    
    // Check that the component renders without errors
    expect(screen.getByRole('generic', { class: 'my-component' })).toBeInTheDocument();
  });

  test('displays correct heading level', () => {
    const title = 'Sample Title';
    render(<MyComponent title={title} description="Sample Description" />);
    
    const heading = screen.getByRole('heading', { level: 1 });
    expect(heading).toHaveTextContent(title);
  });
});
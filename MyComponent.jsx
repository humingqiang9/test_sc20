import React from 'react';

const MyComponent = ({ name, children }) => {
  return (
    <div className="my-component" data-testid="my-component">
      <h1>Hello, {name}!</h1>
      {children && <div className="children" data-testid="children">{children}</div>}
    </div>
  );
};

export default MyComponent;
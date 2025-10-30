import React from 'react';

const Greeting = ({ name, greeting = "Hola" }) => {
  return (
    <div>
      <h1>{greeting}, {name}!</h1>
    </div>
  );
};

export default Greeting;
import React, { useState, useEffect } from 'react';
import axios from 'axios';
import './App.css';

function App() {
  const [message, setMessage] = useState('');

  useEffect(() => {
    axios.get('http://localhost:5000/api')
      .then(response => {
        setMessage(response.data.message);
      })
      .catch(error => {
        console.error('Error fetching data:', error);
        setMessage('Could not connect to the backend');
      });
  }, []);

  return (
    <div className="App">
      <header className="App-header">
        <h1>Welcome to My App</h1>
        <p>Backend says: {message}</p>
      </header>
    </div>
  );
}

export default App;
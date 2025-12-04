import React, { useState, useEffect } from 'react';
import './App.css';

// En développement local (sur la machine): http://localhost:30100
// En production (dans le cluster): http://backend-service:8000
const API_URL = process.env.REACT_APP_API_URL || 
                (typeof window !== 'undefined' && window.location.hostname === 'localhost' 
                  ? 'http://localhost:30100' 
                  : 'http://backend-service:8000');

function App() {
  const [items, setItems] = useState([]);
  const [newItem, setNewItem] = useState({ name: '', description: '' });
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);
  const [backendStatus, setBackendStatus] = useState(null);

  // Vérifier le statut du backend
  useEffect(() => {
    fetch(`${API_URL}/health`)
      .then(res => res.json())
      .then(data => setBackendStatus(data))
      .catch(err => setBackendStatus({ status: 'error', message: err.message }));
  }, []);

  // Charger les items
  useEffect(() => {
    fetchItems();
  }, []);

  const fetchItems = async () => {
    setLoading(true);
    setError(null);
    try {
      const response = await fetch(`${API_URL}/items/`);
      if (!response.ok) throw new Error('Failed to fetch items');
      const data = await response.json();
      setItems(data);
    } catch (err) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    if (!newItem.name || !newItem.description) {
      alert('Please fill in all fields');
      return;
    }

    try {
      const response = await fetch(`${API_URL}/items/`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(newItem),
      });
      
      if (!response.ok) throw new Error('Failed to create item');
      
      setNewItem({ name: '', description: '' });
      fetchItems();
    } catch (err) {
      setError(err.message);
    }
  };

  const handleDelete = async (id) => {
    try {
      const response = await fetch(`${API_URL}/items/${id}`, {
        method: 'DELETE',
      });
      
      if (!response.ok) throw new Error('Failed to delete item');
      
      fetchItems();
    } catch (err) {
      setError(err.message);
    }
  };

  return (
    <div className="App">
      <header className="App-header">
        <h1>🚀 Microservices Application</h1>
        <p>DevOps Exam - Kubernetes Deployment</p>
        
        {/* Statut du backend */}
        <div className="status-badge">
          {backendStatus ? (
            <span className={backendStatus.status === 'healthy' ? 'status-ok' : 'status-error'}>
              Backend: {backendStatus.status} | Database: {backendStatus.database || 'unknown'}
            </span>
          ) : (
            <span>Checking backend status...</span>
          )}
        </div>
      </header>

      <main className="container">
        {/* Formulaire d'ajout */}
        <section className="form-section">
          <h2>➕ Add New Item</h2>
          <form onSubmit={handleSubmit}>
            <input
              type="text"
              placeholder="Item name"
              value={newItem.name}
              onChange={(e) => setNewItem({ ...newItem, name: e.target.value })}
            />
            <input
              type="text"
              placeholder="Description"
              value={newItem.description}
              onChange={(e) => setNewItem({ ...newItem, description: e.target.value })}
            />
            <button type="submit">Add Item</button>
          </form>
        </section>

        {/* Liste des items */}
        <section className="items-section">
          <h2>📋 Items List</h2>
          
          {error && <div className="error-message">❌ Error: {error}</div>}
          
          {loading ? (
            <p>Loading...</p>
          ) : items.length === 0 ? (
            <p className="empty-state">No items yet. Add your first item above!</p>
          ) : (
            <div className="items-grid">
              {items.map((item) => (
                <div key={item.id} className="item-card">
                  <h3>{item.name}</h3>
                  <p>{item.description}</p>
                  <button 
                    className="delete-btn" 
                    onClick={() => handleDelete(item.id)}
                  >
                    🗑️ Delete
                  </button>
                </div>
              ))}
            </div>
          )}
        </section>
      </main>

      <footer className="App-footer">
        <p>DIT - Dakar Institute of Technology | Exam DevOps 2025</p>
      </footer>
    </div>
  );
}

export default App;

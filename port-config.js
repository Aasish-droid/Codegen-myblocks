// Port Configuration for Codegen Application
// Frontend port: 11055, Backend port: 11056

const config = {
  // Frontend port (Next.js) - Port 11055
  FRONTEND_PORT: 11055,
  
  // Backend port (Node.js) - Port 11056
  BACKEND_PORT: 11056,
  
  // API URL (automatically generated)
  get API_URL() {
    return `http://localhost:${this.BACKEND_PORT}`;
  },
  
  // Frontend URL (automatically generated)
  get FRONTEND_URL() {
    return `http://localhost:${this.FRONTEND_PORT}`;
  }
};

module.exports = config;

// Usage:
// const config = require('./port-config');
// console.log(`Frontend: ${config.FRONTEND_URL}`);
// console.log(`Backend: ${config.API_URL}`); 
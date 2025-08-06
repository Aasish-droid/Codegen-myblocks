#!/bin/sh
# Start both frontend and backend services

# Start the backend server
node server/index.js &

# Start the frontend server
npm start

# Keep the container running
wait


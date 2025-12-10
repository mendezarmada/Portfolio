#!/bin/bash

# Function to kill background processes on exit
cleanup() {
    echo "Stopping processes..."
    kill $FLASK_PID $VITE_PID
}
trap cleanup EXIT

echo "Starting Backend..."
cd backend
source venv/bin/activate
python run.py &
FLASK_PID=$!
cd ..

echo "Starting Frontend..."
cd frontend
npm run dev &
VITE_PID=$!
cd ..

echo "Application running."
echo "Frontend (Development): http://localhost:5173"
echo "Backend (API): http://localhost:5000"
echo "Press Ctrl+C to stop."
wait

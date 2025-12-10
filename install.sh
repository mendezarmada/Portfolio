#!/bin/bash

echo "Installing Backend Dependencies..."
cd backend
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
cd ..

echo "Installing Frontend Dependencies..."
cd frontend
npm install
cd ..

echo "Done!"

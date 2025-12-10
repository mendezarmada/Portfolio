# Stage 1: Build the Vue frontend
FROM node:18-alpine as build-stage
WORKDIR /app
COPY frontend/package*.json ./
RUN npm install
COPY frontend/ .
RUN npm run build

# Stage 2: Setup the Flask backend
FROM python:3.9-slim
WORKDIR /app

# Install system dependencies if needed (e.g. for Pillow if we were processing images)
# RUN apt-get update && apt-get install -y ...

# Copy backend requirements and install
COPY backend/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy backend code
COPY backend/ .

# Copy built frontend assets from stage 1
# The Flask app is configured to serve static files from ../frontend/dist
# So we need to replicate that structure or adjust the config.
# In app/__init__.py we set static_folder='../../frontend/dist'
# So inside the container, if WORKDIR is /app (which contains backend code),
# we should place frontend/dist at /app/../frontend/dist -> /frontend/dist
COPY --from=build-stage /app/dist /frontend/dist

# Create photos directory
RUN mkdir /photos

# Environment variables
ENV FLASK_APP=run.py
ENV FLASK_ENV=production
# We need to tell Flask where the photos are.
# In app/__init__.py we look for 'photos' in project root.
# If WORKDIR is /app (backend), project root is /
# So /photos is correct.

EXPOSE 5000

CMD ["gunicorn", "-b", "0.0.0.0:5000", "run:app"]

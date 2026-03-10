FROM node:20-slim

WORKDIR /app

# copy package manifests first to leverage Docker layer caching
COPY package*.json ./

# Install all dependencies (dev + prod) from package.json
RUN npm install --silent

# Copy source
COPY . .

# Ensure CI mode for non-interactive test runs
ENV CI=true

# Run tests by default in the container
CMD ["npm", "test"]

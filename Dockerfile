FROM node:20.14.0-alpine
# Set working directory
WORKDIR /app
# Copy package files
COPY package*.json ./
# Install dependencies
RUN npm install
# Copy rest of the app
COPY . .
# Expose React default port
EXPOSE 3000
# Start React app
CMD ["npm", "run", "dev"]
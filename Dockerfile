# --- Stage 1: Build with Vite ---
FROM node:18-alpine AS builder

# Set working directory
WORKDIR /app

# Install dependencies
COPY package.json package-lock.json* ./
RUN npm install

# Copy the rest of the files
COPY . .

# Build the app using Vite
RUN npm run build



# --- Stage 2: Serve with Nginx ---
FROM nginx:alpine

# Copy built files to Nginx's public folder
COPY --from=builder /app/build /usr/share/nginx/html

RUN ls -hsal /usr/share/nginx/html/*

# Optional: Replace default Nginx config (optional but good practice for SPAs)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Expose port
EXPOSE 80

# Run Nginx (default)
CMD ["nginx", "-g", "daemon off;"]

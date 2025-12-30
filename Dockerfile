# # Stage 1: install dependencies
# FROM node:20-alpine AS deps
# WORKDIR /app
# COPY package*.json ./
# RUN npm ci --omit=dev

# # Stage 2: production build
# FROM node:20-alpine AS runner
# WORKDIR /app
# ENV NODE_ENV=production

# # Copy dependencies and app source code
# COPY --from=deps /app/node_modules ./node_modules
# COPY . .

# # Run as a non-root user
# RUN addgroup -S nodejs && adduser -S nodeuser -G nodejs
# USER nodeuser

# EXPOSE 4000
# CMD ["node", "index.js"]


# Use Node.js official image
FROM node:20-alpine AS deps

# Set working directory
WORKDIR /app

# Copy package.json and package-lock.json
COPY package*.json ./

# Install only production dependencies
RUN npm install --production

# Copy app source code
COPY . .

# Expose the port (matches your .env PORT=4000)
EXPOSE 4000

# Start the app
CMD ["node", "index.js"]


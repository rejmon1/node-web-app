FROM node:18-alpine

WORKDIR /app

# Install dependencies
COPY package.json package-lock.json* ./
RUN npm install --production || npm install

# Copy app
COPY . .

ENV PORT=8080
EXPOSE 8080

CMD ["node", "server.js"]

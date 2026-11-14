FROM node:22-alpine

WORKDIR /app

# Copy application files & SQLite database
COPY package.json ./
COPY server.js ./
COPY nes_po.db ./
COPY extracted_logo.png ./
COPY public ./public

ENV NODE_ENV=production
ENV HOST=0.0.0.0
ENV PORT=3000

EXPOSE 3000

CMD ["node", "server.js"]

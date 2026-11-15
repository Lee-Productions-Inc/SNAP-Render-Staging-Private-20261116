FROM node:22-bookworm-slim

ENV NODE_ENV=production
ENV HOME=/var/data

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY server.js ./

EXPOSE 10000
CMD ["node", "server.js"]

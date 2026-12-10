
FROM node:22-alpine AS builder

WORKDIR /app

COPY package.json .
RUN npm install --omit=dev
COPY app/server.js ./server.js

FROM node:22-alpine AS production

ENV NODE_ENV=production

WORKDIR /app

COPY --from=builder --chown=node:node /app/package.json .
COPY --from=builder --chown=node:node /app/server.js .

USER node

EXPOSE 3000

CMD ["node", "server.js"]

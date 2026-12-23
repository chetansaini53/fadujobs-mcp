FROM node:22-alpine

WORKDIR /app

COPY package.json index.js glama.json ./

RUN chown -R node:node /app

USER node

ENV NODE_ENV=production
ENV FADUJOBS_API_BASE=https://fadujobs.com/api

ENTRYPOINT ["node", "/app/index.js"]

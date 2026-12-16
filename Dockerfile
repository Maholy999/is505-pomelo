FROM node:24-alpine

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY api ./api
COPY server ./server
COPY build.mjs ./
COPY LICENSE dashboard.css dashboard.js index.html store.js timer.html ./

RUN npm run build

ENV PORT=3000
ENV HOST=0.0.0.0
EXPOSE 3000

CMD ["node", "server/local.mjs"]

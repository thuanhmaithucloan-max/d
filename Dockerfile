FROM node:20-slim

WORKDIR /app

COPY package.json package-lock.json* ./
RUN npm install --omit=dev

COPY . .

ENV PORT=1234
EXPOSE 1234

CMD ["node", "index.js"]

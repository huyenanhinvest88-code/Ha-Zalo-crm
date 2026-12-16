FROM node:22-slim
WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev
COPY . .
RUN node unpack.mjs
ENV NODE_ENV=production
CMD ["node", "--no-warnings", "server.js"]

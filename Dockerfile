FROM node:22-slim
WORKDIR /app
COPY bundle/ /tmp/bundle/
RUN cat /tmp/bundle/part_* | base64 -d > /tmp/app.tgz && echo "ae16b0e7057aaab6f7579257012ab7bd9b235278a532a7498e795cd997da97c4  /tmp/app.tgz" | sha256sum -c && tar xzf /tmp/app.tgz -C /app && rm -rf /tmp/bundle /tmp/app.tgz
RUN npm ci --omit=dev
ENV NODE_ENV=production
CMD ["node", "--no-warnings", "server.js"]

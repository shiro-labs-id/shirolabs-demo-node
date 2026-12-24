FROM node:22-alpine
WORKDIR /app
COPY package.json .
RUN npm install --omit=dev
RUN echo M6-DISABLE-QUEUE-TEST-20261224 && sleep 300
COPY server.js .
EXPOSE 3000
CMD ["node", "server.js"]

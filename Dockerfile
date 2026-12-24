FROM node:22-alpine
WORKDIR /app
COPY package.json .
RUN npm install --omit=dev
RUN echo M6-WATCHDOG-TIMEOUT-TEST-20261224 && sleep 900
COPY server.js .
EXPOSE 3000
CMD ["node", "server.js"]

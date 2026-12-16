FROM node:22-alpine
WORKDIR /app
COPY package.json .
RUN npm install --omit=dev
COPY server.js .
RUN echo m3-timeout-test-1 && sleep 660
EXPOSE 3000
CMD ["node", "server.js"]

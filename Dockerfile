FROM node:22-alpine
WORKDIR /app
COPY package.json .
RUN npm install --omit=dev
RUN echo M6-MIXED-DISABLE-FINAL-TEST && sleep 420
COPY server.js .
EXPOSE 3000
CMD ["node", "server.js"]

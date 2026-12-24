FROM node:22-alpine
WORKDIR /app
COPY package.json .
RUN npm install --omit=dev
RUN echo M6-CONTROLLED-FAILURE-20261224 && sleep 150 && exit 1
COPY server.js .
EXPOSE 3000
CMD ["node", "server.js"]

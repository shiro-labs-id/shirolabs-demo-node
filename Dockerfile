FROM node:22-alpine
WORKDIR /app
COPY package.json .
RUN npm install --omit=dev
RUN echo M6-COALESCING-7835b52 && sleep 90
COPY server.js .
EXPOSE 3000
CMD ["node", "server.js"]

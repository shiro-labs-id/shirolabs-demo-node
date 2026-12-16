FROM node:22-alpine
WORKDIR /app
COPY package.json .
RUN npm install --omit=dev
COPY server.js .
RUN echo m3-kill-test-2-start && sleep 900 && echo m3-kill-test-2-end
EXPOSE 3000
CMD ["node", "server.js"]

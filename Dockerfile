FROM node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install --omit=dev

COPY . .

# โฟลเดอร์เก็บไฟล์อัปโหลด (server.js เสิร์ฟไฟล์จากตรงนี้)
RUN mkdir -p uploads

EXPOSE 4000

CMD ["node", "src/server.js"]

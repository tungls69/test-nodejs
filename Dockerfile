FROM node:20-alpine

WORKDIR /app

# copy package.json + yarn.lock trước để cache install
COPY package.json yarn.lock ./
RUN yarn install

# copy toàn bộ source
COPY . .

EXPOSE 3000

CMD ["yarn", "dev"]

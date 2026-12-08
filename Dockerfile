FROM node:22-alpine@sha256:4e5e4d771c83a7427bf92fa7706b43a3bb0e0374ff2583319a4af2e46e05e694 AS build

WORKDIR /app

COPY package.json yarn.lock ./

RUN yarn install --frozen-lockfile

COPY . .

RUN yarn build:vercel

FROM node:22-alpine@sha256:4e5e4d771c83a7427bf92fa7706b43a3bb0e0374ff2583319a4af2e46e05e694

RUN npm install -g serve@14.2.8

COPY --from=build /app/dist /app

ENV NO_UPDATE_CHECK=1

USER node

EXPOSE 3000

CMD ["serve", "-s", "/app", "-l", "3000"]

FROM node:alpine AS base

# Setup env variables
ENV NODE_ENV=production

# install and use pnpm
RUN corepack enable && corepack prepare pnpm@10.14.0

RUN mkdir /bot
WORKDIR /bot
COPY . /bot

RUN yarn install && yarn cache clean

CMD ["pnpm", "start"]

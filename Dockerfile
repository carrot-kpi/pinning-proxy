FROM node:lts-alpine

ENV DOCKER=true
RUN npm i -g pnpm

WORKDIR /app
COPY package.json pnpm-lock.yaml /app/
COPY scripts/ /app/scripts/
RUN pnpm install --frozen-lockfile

COPY rollup.config.mjs tsconfig.json /app/
COPY src/ /app/src/
RUN NODE_ENV=production pnpm build

RUN pnpm prune --prod

RUN addgroup -S pinning-proxy-runners
RUN adduser -S -G pinning-proxy-runners pinning-proxy-runner
USER pinning-proxy-runner

ARG HOST
ENV HOST=$HOST

ARG PORT
ENV PORT=$PORT

ARG JWT_SECRET
ENV JWT_SECRET=$JWT_SECRET

ARG DB_CONNECTION_STRING
ENV DB_CONNECTION_STRING=$DB_CONNECTION_STRING

ARG IPFS_CLUSTER_BASE_URL
ENV IPFS_CLUSTER_BASE_URL=$IPFS_CLUSTER_BASE_URL

ARG IPFS_CLUSTER_AUTH_CREDENTIALS
ENV IPFS_CLUSTER_AUTH_CREDENTIALS=$IPFS_CLUSTER_AUTH_CREDENTIALS

EXPOSE $PORT
ENTRYPOINT ["node", "build/index.js"]

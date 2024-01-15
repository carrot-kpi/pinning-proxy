FROM oven/bun:slim

COPY package.json package.json
RUN bun install --production

COPY src/ src/
COPY rollup.config.mjs rollup.config.mjs
COPY tsconfig.json tsconfig.json
RUN NODE_ENV=production bun run build

RUN addgroup --system --gid 1001 runners
RUN adduser --system --uid 1001 runner
USER runner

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

CMD bun build/index.js

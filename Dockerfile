FROM docker.io/library/node:26-alpine

EXPOSE 8080

ENV TRIFID_CONFIG="config.yaml"

WORKDIR /app

# use tini for PID1
# https://github.com/krallin/tini
RUN apk add --no-cache tini

# Corepack is not shipped with Node.js anymore ; it provides the pinned version of pnpm
RUN npm install -g corepack@0.37.0 && corepack enable

# install dependencies
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
RUN pnpm install --frozen-lockfile --prod
COPY . .

# run as node user
USER 1000:1000

ENTRYPOINT ["tini", "--", "node", "/app/node_modules/trifid/dist/server.js"]

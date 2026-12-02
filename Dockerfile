# VPS FinOps Agent. Tanpa dependency npm, jadi cukup salin kode ke image Node.
FROM node:22-alpine

ENV NODE_ENV=production \
    PORT=8080 \
    DATA_FILE=/app/data/db.json

WORKDIR /app
COPY --chown=node:node package.json server.js ./
COPY --chown=node:node lib ./lib
COPY --chown=node:node public ./public
COPY --chown=node:node api ./api
RUN mkdir -p /app/data && chown node:node /app/data

USER node
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1:8080/api/me || exit 1
CMD ["node", "server.js"]

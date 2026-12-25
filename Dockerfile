FROM node:24-alpine

WORKDIR /app
ENV NODE_ENV=production
ENV PORT=8080
ENV DATA_DIR=/data

COPY server.js ./

# Optional Postgres driver: only used when DATABASE_URL points to a Postgres host that is not Neon.
RUN npm install --no-audit --no-fund --omit=dev pg@8

VOLUME ["/data"]
EXPOSE 8080

CMD ["node", "server.js"]

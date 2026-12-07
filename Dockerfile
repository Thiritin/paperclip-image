FROM node:24-trixie

RUN apt-get update \
 && apt-get install -y --no-install-recommends lsof postgresql-client procps tini \
 && rm -rf /var/lib/apt/lists/*

RUN npm install -g paperclipai@latest && rm -rf /root/.npm

USER node
ENTRYPOINT ["tini", "-s", "--"]
CMD ["paperclipai", "run", "--instance", "default"]

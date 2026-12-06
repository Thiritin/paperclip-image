FROM node:24-trixie

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      gh jq lsof postgresql-client procps ripgrep tini unzip \
      php8.4-cli php8.4-bcmath php8.4-curl php8.4-gd php8.4-intl php8.4-mbstring \
      php8.4-mysql php8.4-sqlite3 php8.4-xml php8.4-zip composer \
 && rm -rf /var/lib/apt/lists/*

RUN npm install -g \
      paperclipai@latest \
      @anthropic-ai/claude-code@latest \
      @openai/codex@latest \
      opencode-ai@latest \
      @playwright/mcp@latest \
 && cd /usr/local/lib/node_modules/@playwright/mcp \
 && npx playwright install --with-deps chrome \
 && rm -rf /var/lib/apt/lists/* /root/.npm

COPY etc/opencode/opencode.json /etc/opencode/opencode.json
ENV OPENCODE_CONFIG=/etc/opencode/opencode.json

USER node
ENTRYPOINT ["tini", "-s", "--"]
CMD ["paperclipai", "run", "--instance", "default"]

FROM node:22-slim

RUN apt-get update && apt-get install -y \
    git \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install Codex CLI
RUN npm install -g @openai/codex

# Create non-root user
RUN useradd -m -s /bin/bash coder

USER coder
WORKDIR /workspace

CMD ["bash", "-c", "echo 'Codex Docker Ready! Use: codex' && /bin/bash"]

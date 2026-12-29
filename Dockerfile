FROM debian:stable-slim
RUN apt-get update && apt-get install -y git tmux curl ca-certificates
RUN curl -fsSL -o /usr/local/bin/ttyd https://github.com/tsl0922/ttyd/releases/download/1.7.7/ttyd.x86_64 && chmod +x /usr/local/bin/ttyd
RUN curl -fsSL https://opencode.ai/install | bash
ENV PATH="/root/.opencode/bin:$PATH"
WORKDIR /work
CMD ["sh", "-c", "exec ttyd -W -p 10000 -c \"${LOGIN:?set LOGIN}\" tmux -u new -A -s code opencode"]

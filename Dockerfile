# Usando a versão estável mais recente do Alpine
FROM alpine:latest

# Instala dependências básicas e bibliotecas necessárias para o Hugo Extended
# (libstdc++ e gcompat são essenciais para o binário do Hugo Extended no Alpine)
RUN apk add --no-cache \
    curl \
    git \
    libc6-compat \
    libstdc++ \
    gcompat \
    nodejs \
    npm

# Define a versão do Hugo (ajuste se necessário)
ENV HUGO_VERSION=0.123.0

# Download e instalação do Hugo Extended
RUN curl -L https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_linux-64bit.tar.gz | tar -xz \
    && mv hugo /usr/local/bin/hugo \
    && chmod +x /usr/local/bin/hugo

# Define o diretório de trabalho dentro do container
WORKDIR /srv

# Expõe a porta padrão do servidor de desenvolvimento do Hugo
EXPOSE 1313

# Comando padrão para rodar o servidor com live reload acessível externamente
CMD ["hugo", "server", "--bind", "0.0.0.0", "--navigateToChanged", "--buildDrafts", "--buildFuture"]

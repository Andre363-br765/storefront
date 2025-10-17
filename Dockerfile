# ===========================
# Dockerfile para desenvolvimento
# ===========================

# Imagem base com Gradle + JDK 17
FROM gradle:8.14.0-jdk17-alpine

# Instala o bash 
RUN apk add --no-cache bash

# Define o diretório principal dentro do container
WORKDIR /storefront

# Copia só os arquivos essenciais do Gradle
COPY build.gradle.kts settings.gradle.kts ./ 

# Copia a pasta gradle (plugins e wrappers)
COPY gradle ./gradle

# Faz um build só pra baixar dependências — e guarda em cache
RUN gradle build -x test --quiet || true

# Copia o código do projeto e o script de inicialização
COPY src ./src
COPY start-dev.sh ./

# Dá permissão de execução ao script
RUN chmod +x start-dev.sh

# Expõe as portas da aplicação (Spring + debug)
EXPOSE 8081 5005

# Define variáveis padrão (usadas no Spring)
ENV SPRING_PROFILES_ACTIVE=dev
ENV DEBUG_PORT=5005

# Define o comando de inicialização
CMD ["bash", "start-dev.sh"]

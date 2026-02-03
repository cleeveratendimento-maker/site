
# Usamos uma imagem leve, pois o site já está pronto
FROM node:18-alpine

WORKDIR /app

# 1. Instala apenas o servidor web
RUN npm install -g serve

# 2. Copia seus arquivos (o site pronto) para o robô
COPY . .

# 3. Coloca no ar na porta 3000
CMD ["serve", "-s", ".", "-l", "3000"]

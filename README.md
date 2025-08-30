# ms_maiszaprelatorios

## Descrição

Este projeto é uma API para o Maiszap MS, utilizando Express, Prisma e Swagger para documentação.

## Instalação

1. Instale as dependências:

```sh
   npm install
```

2. Configure as variáveis de ambiente:
   Crie um arquivo `.env` na raiz do projeto e adicione as seguintes variáveis:

```env
   POSTGRES_HOST=161.35.187.72
   POSTGRES_USER=zpro
   POSTGRES_PASSWORD=Mvp@2024@dev
   POSTGRES_DB=postgres

   JWT_SECRET=DPHmNRZWZ4isLF9vXkMv1QabvpcA80Rc
   JWT_REFRESH_SECRET=EMPehEbrAdi7s8fGSeYzqGQbV5wrjH4i

   BACKEND_URL=https://chatapi.maisvoip.com.br

   DATABASE_URL=postgresql://${POSTGRES_USER}:${POSTGRES_PASSWORD}@${POSTGRES_HOST}:5432/${POSTGRES_DB}
   PORT=3014
```

3. Configure as migrations do prisma:

configurar a baseline do prisma (apenas a primeira instalação):

```sh
   npx prisma migrate resolve --applied 0_init
```

4. Rode as migrações do prisma:

```sh
   npx prisma migrate deploy
```

4. Inicie o Prisma

```sh
   npm run prisma
```

5. Inicie o servidor:

```sh
   npm run build
   npm run start
```

## Uso

Acesse a documentação da API no Swagger:

```
   http://localhost:3013/api-docs
```

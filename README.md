# BTM - Barreto Games Assistencia Tecnica

BTM e o sistema interno da Barreto Games para gestao de assistencia tecnica. O projeto esta em fase inicial de organizacao do monorepo, consolidacao do ambiente local, configuracao de banco DEV no Supabase e preparacao do frontend para deploy na Vercel.

## Principais funcionalidades previstas

- Cadastro e gestao de ordens de servico.
- Acompanhamento de diagnosticos, status e historico de atendimento.
- Consulta de diagnosticos anteriores para apoiar novos atendimentos.
- Autenticacao stateless com JWT.
- Separacao de ambientes DEV e PROD.
- Migracoes de banco controladas por Flyway.
- Base preparada para buscas semanticas com Spring AI e PGVector.

## Caracteristicas tecnicas

- Monorepo com `backend` e `frontend`.
- Backend com arquitetura em camadas: Controller, DTO, Filter, Mapper/Util, Service, Repository, Model e Exception.
- Entidades JPA nunca devem ser expostas diretamente pela API.
- Flyway e responsavel pela criacao/evolucao do schema.
- Hibernate deve ficar em `validate`, sem criar ou alterar tabelas automaticamente.
- Configuracoes sensiveis ficam fora do Git em arquivos `.env` ou variaveis de ambiente.

## Stack de desenvolvimento

### Backend

- Java 17
- Spring Boot 3.5.x
- Maven
- Spring Web
- Spring Security
- Spring Data JPA
- Jakarta Validation
- PostgreSQL Driver
- Flyway
- Spring AI PGVector
- JWT

### Frontend

- React
- TypeScript
- Vite
- Tailwind CSS
- Deploy planejado via Vercel

### Banco e infraestrutura

- PostgreSQL no Supabase
- Projetos separados para DEV e PROD
- Extensao PGVector para busca vetorial

## Estrutura do monorepo

```text
btm/
  backend/
    src/
    pom.xml
    .env.example
  frontend/
  README.md
```

## Como replicar e inicializar localmente

### 1. Clonar o repositorio

```bash
git clone <url-do-repositorio>
cd btm
```

### 2. Configurar variaveis do backend

Crie o arquivo real de ambiente a partir do exemplo:

```bash
cp backend/.env.example backend/.env
```

Preencha `backend/.env` com os dados reais do Supabase DEV (`btm-dev`) e com um `JWT_SECRET` seguro. O arquivo `.env` nao deve ser versionado.

> Observacao: Spring Boot nao carrega `.env` automaticamente. Configure essas variaveis no terminal, na IDE ou em uma extensao/ferramenta de carregamento de ambiente antes de iniciar a aplicacao.

### 3. Executar o backend em DEV

No Windows PowerShell:

```powershell
cd backend
.\mvnw.cmd spring-boot:run -Pdev
```

Em Linux/macOS:

```bash
cd backend
./mvnw spring-boot:run -Pdev
```

Por padrao, a API sobe em:

```text
http://localhost:8080
```

### 4. Executar o backend em PROD localmente

Use somente com variaveis de producao configuradas:

```powershell
cd backend
.\mvnw.cmd spring-boot:run -Pprod
```

### 5. Validar compilacao do backend

```powershell
cd backend
.\mvnw.cmd -DskipTests compile
```

### 6. Executar o frontend

O frontend sera consolidado na proxima fase do monorepo. Quando estiver configurado:

```bash
cd frontend
npm install
npm run dev
```

## Comandos uteis

```powershell
# Backend DEV
cd backend
.\mvnw.cmd spring-boot:run -Pdev

# Backend PROD
cd backend
.\mvnw.cmd spring-boot:run -Pprod

# Compilar sem testes
cd backend
.\mvnw.cmd -DskipTests compile
```

## Regras importantes do projeto

- Nao commitar `.env` ou qualquer segredo.
- Nao criar Services, Controllers ou regras de negocio antes da infraestrutura base estar validada.
- Toda mudanca de schema deve passar por Flyway.
- JPA deve permanecer em `validate`.
- O perfil DEV deve apontar para o Supabase DEV ou para fallback local controlado.

# 📝 Backend AIA - Assistente Interativo Acadêmico

Backend da aplicação AIA

## 🚀 Tecnologias utilizadas
- [Ruby](https://www.ruby-lang.org/)
- [Rails](https://rubyonrails.org/)
- [PostgreSQL](https://www.mongodb.com/)
- [JWT](https://jwt.io/)

## ⚙️ Configuração do ambiente

- ⚠️ Recomenda-se o uso de um ambiente linux para a utilização do Ruby

### 1. Pré-requisitos

- Ruby
- PostgreSQL

### 2. Clonar o repositório

```bash
git clone https://github.com/AIA-Assistente-Interativo-Academico/backend-server
```

### 3. Estrutura do arquivo .env:

```bash
DATABASE_USERNAME=
DATABASE_PASSWORD=
DATABASE_HOST=
DATABASE_PORT=
SECRET_KEY_BASE=
```

### 4. Rode a Aplicação:

```bash
cd backend-server
rails s
```

---

# 📌 Principais rotas da API

## 🔐 Autenticação

Todas as rotas protegidas exigem o header:

```http
Authorization: Bearer <token>
```

---

### 1. Cadastro de Usuário

#### POST `/auth/register`

Cadastra um novo usuário na aplicação.

- Request Body (JSON):

```json
{
    "email": "exemplo@gmail.com",
    "password": "exemplo",
    "password_confirmation": "exemplo"
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 201    | Usuário registrado.                         |
| 400    | Erro na requisição (ex.: dados inválidos).  |
| 422    | Usuário já cadastrado                       |
| 500    | Erro interno do servidor.                   |

---

### 2. Autenticação de Usuário

#### POST `/auth/login`

Realiza a autenticação do usuário utilizando um token JWT

- Request Body (JSON):

```json
{
    "email": "example@gmail.com",
    "password": "example"
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Usuário autenticado. Retorna o Token        |
| 400    | Erro na requisição (ex.: dados inválidos).  |
| 500    | Erro interno do servidor.                   |

---

### 3. Cadastro de Disciplina

#### POST `/subjects/`

Necessita da autenticação do usuário. Cria uma nova disciplina

- Request Body (JSON):

```json
{
    "name": "Grafos",
    "workload": "60"
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 201    | Disciplina criada com sucesso               |
| 400    | Erro na requisição (ex.: dados inválidos).  |
| 401    | Erro no token                               |
| 500    | Erro interno do servidor.                   |

---

### 4. Remoção de Disciplina

#### DELETE `/subjects/:id`

Necessita da autenticação do usuário. Remove uma disciplina

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 201    | Disciplina criada com sucesso               |
| 400    | Erro na requisição (ex.: dados inválidos).  |
| 401    | Erro no token                               |
| 500    | Erro interno do servidor.                   |

---

### 5. Modificação de Disciplina

#### PUT OU PATCH `/subjects/:id`

Necessita da autenticação do usuário. Altera uma disciplina existente

- Request Body (JSON):

```json
{
    "name": "Grafos",
    "workload": "60"
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Disciplina criada com sucesso               |
| 400    | Erro na requisição (ex.: dados inválidos).  |
| 401    | Erro no token                               |
| 500    | Erro interno do servidor.                   |

---

### 6. Verificar Disciplinas Cadastradas

#### GET `/subjects/`

Retorna todas as Disciplinas do usuário.

- Response Body(JSON):

```json
{
    "subjects": [
        {
            "id": 2,
            "name": "Teoria dos Grafos",
            "workload": 90,
            "total_classes": 0,
            "absences": 0,
            "absence_limit": 22,
            "status": "safe"
        },
        {
            "id": 3,
            "name": "Compiladores e Paradigmas de Programação",
            "workload": 60,
            "total_classes": 0,
            "absences": 0,
            "absence_limit": 15,
            "status": "safe"
        },
        {
            "id": 4,
            "name": "Compiladores e Paradigmas de Programação",
            "workload": 60,
            "total_classes": 0,
            "absences": 0,
            "absence_limit": 15,
            "status": "safe"
        }
    ]
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Retorna a lista com as tarefas do usuário   |
| 500    | Erro interno do servidor.                   |

---

### 7. Registro de Presença

#### POST `/subjects/:subject_id/attendances`

Registra uma Presença em uma disciplina

- Request Body(JSON):

```json
{
    "date": "2026-05-18", 
    "present": false
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 201    | Criado                                      |
| 404    | Erro na requisição. Disciplina não existe   |
| 401    | Token inválido                              |
| 500    | Erro interno do servidor.                   |

---

### 8. Modificar Presença

#### PUT `/subjects/:subject_id/attendances/:id`

Modifica uma Presença em uma disciplina

- Request Body(JSON):

```json
{
    "date": "2026-05-18", 
    "present": true
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 201    | Criado                                      |
| 404    | Erro na requisição. Disciplina não existe   |
| 401    | Token inválido                              |
| 500    | Erro interno do servidor.                   |

---

### 9. Remover presença

#### DELETE `/subjects/:subject_id/attendances/:id`

Remove uma presença de uma disciplina

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Remove a presença da disciplina             |
| 401    | Token inválido                              |
| 404    | Erro na requisição. Disciplina não existe   |
| 500    | Erro interno do servidor.                   |

---

### 10. Verificar presenças

#### GET `/subjects/`

Retorna todas as disciplinas cadastradas, junto com o número de presenças registradas.

- Response Body(JSON):
```json
{
    [
    {
        "id": 1,
        "name": "Teoria dos Grafos",
        "workload": 90,
        "total_classes": 27,
        "absences": 27,
        "absence_limit": 22,
        "status": "failed"
    },
    {
        "id": 6,
        "name": "Aula de Path of Exile",
        "workload": 120,
        "total_classes": 27,
        "absences": 23,
        "absence_limit": 30,
        "status": "warning"
    },
    {
        "id": 7,
        "name": "Projeto Integrador II",
        "workload": 90,
        "total_classes": 0,
        "absences": 0,
        "absence_limit": 22,
        "status": "safe"
    }
]
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Deleta a tarefa informada                   |
| 404    | Erro na requisição. Tarefa não existe       |
| 500    | Erro interno do servidor.                   |

---

### 11. Verificar presenças por disciplina

#### GET `/subjects/:subject_id/attendances`

Retorna uma lista com o as presenças da disciplina

- Response Body(JSON):
```json
{
    [
        {
            "id": 1,
            "subject_id": 1,
            "date": "2026-05-11",
            "present": false,
            "created_at": "2026-05-11T19:02:05.555Z",
            "updated_at": "2026-05-11T19:02:05.555Z"
        },
        {
            "id": 2,
            "subject_id": 1,
            "date": "2026-05-11",
            "present": false,
            "created_at": "2026-05-12T18:36:59.493Z",
            "updated_at": "2026-05-12T18:36:59.493Z"
        }
    ]
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Deleta a tarefa informada                   |
| 404    | Erro na requisição. Tarefa não existe       |
| 500    | Erro interno do servidor.                   |

---

### 12. Cadastrar Compromisso Acadêmico

#### POST `/appointments`

Cria um compromisso acadêmico

- Request Body(JSON):

```json
{
    "title": "Aula do Frontend", 
    "description": "Prova referente aos capítulos 1 ao 5", 
    "start_date": "2026-05-25", 
    "start_time": "14:00"
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 201    | Criado                                      |
| 401    | Token inválido                              |
| 500    | Erro interno do servidor.                   |

---

### 13. Atualizar Compromisso Acadêmico

#### PUT ou PATCH `/appointments/:id`

Atualiza um compromisso acadêmicio

- Request Body(JSON):

```json
{
    "title": "Aula do Frontend", 
    "description": "Prova referente aos capítulos 1 ao 5", 
    "start_date": "2026-05-25", 
    "start_time": "14:00",
    "completed": true
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | OK                                          |
| 401    | Token inválido                              |
| 500    | Erro interno do servidor.                   |

---

### 14. Listar Compromissos Acadêmicos

#### GET `/appointments/`

Retorna uma lista com todos os compromissos registrados

- Response Body(JSON):

```json
{
    [
        {
            "id": 2,
            "title": "Aula do Frontend",
            "description": "Prova referente aos capítulos 1 ao 5",
            "start_date": "2026-05-25",
            "start_time": "2000-01-01T14:00:00.000Z",
            "user_id": 2,
            "created_at": "2026-05-20T14:47:57.466Z",
            "updated_at": "2026-05-20T14:49:04.513Z",
            "completed": true
        }
    ]
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | OK                                          |
| 401    | Token inválido                              |
| 500    | Erro interno do servidor.                   |

---

### 15. Buscar um Compromisso acadêmico

#### GET `/appointments/:id`

Retorna um compromisso acadêmico específico

- Response Body(JSON):

```json
{
    {
        "id": 2,
        "title": "Aula do Frontend",
        "description": "Prova referente aos capítulos 1 ao 5",
        "start_date": "2026-05-25",
        "start_time": "2000-01-01T14:00:00.000Z",
        "user_id": 2,
        "created_at": "2026-05-20T14:47:57.466Z",
        "updated_at": "2026-05-20T14:49:04.513Z",
        "completed": true
    } 
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | OK                                          |
| 401    | Token inválido                              |
| 404    | Compromisso não encontrado                  |
| 500    | Erro interno do servidor.                   |

---

### 16. Apagar um compromisso acadêmico

#### DELETE `/appointments/:id`

Apaga um compromisso acadêmico

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | OK                                          |
| 401    | Token inválido                              |
| 404    | Compromisso não encontrado                  |
| 500    | Erro interno do servidor.                   |

---

### 17. Listar Certificados

#### GET `/certificates`

Lista os certificados do usuário autenticado.

**Resposta 200:**

```json
[
  {
    "id": 1,
    "name": "Certificado de Ruby on Rails",
    "description": "Curso completo de Rails",
    "file": {
      "filename": "certificado.pdf",
      "content_type": "application/pdf",
      "size": 204800,
      "url": "https://..."
    },
    "created_at": "2024-03-10T14:00:00Z",
    "updated_at": "2024-03-10T14:00:00Z"
  }
]
```

---

### 18. Buscar Certificado

#### GET `/certificates/:id`

Detalhe de um certificado do usuário autenticado.

**Resposta 200:** objeto do certificado (mesmo formato acima).  
**Resposta 404:** `{ "error": "Certificado não encontrado." }`

---

### 19. Criar Certificado

#### POST `/certificates`

Cria um novo certificado. Requer `multipart/form-data` por causa do upload.

**Body (multipart/form-data):**

| Campo | Obrigatório | Tipo | Descrição |
|---|---|---|---|
| `name` | ✅ | string | Nome do certificado |
| `file` | ✅ | file | PDF, JPG ou PNG — máx. 10MB |
| `description` | ❌ | string | Descrição opcional |

**Resposta 201:** objeto do certificado criado.  
**Resposta 422:** `{ "errors": ["Name não pode ficar em branco"] }`

> ⚠️ Usar `Content-Type: multipart/form-data` neste endpoint.  
> Para index, show, update e destroy usar `Content-Type: application/json`.

---

### 20. Atualizar Certificado

#### PATCH `/certificates/:id`

Atualiza `name` e/ou `description`. O arquivo não pode ser substituído.

**Body (JSON):**

```json
{
  "name": "Novo nome",
  "description": "Nova descrição"
}
```

**Resposta 200:** objeto do certificado atualizado.  
**Resposta 404:** certificado não encontrado (ou pertence a outro usuário).  
**Resposta 422:** erros de validação.

---

### 21. Remover Certificado

#### DELETE `/certificates/:id`

Remove o certificado e o arquivo associado.

**Resposta 200:** `{ "message": "Certificado removido com sucesso." }`  
**Resposta 404:** certificado não encontrado (ou pertence a outro usuário).

---

## Segurança

- Todas as rotas passam pelo `authenticate_request!` do `ApplicationController`.
- O `set_certificate` busca sempre dentro de `current_user.certificates`, garantindo que um usuário nunca acesse, edite ou delete certificado de outro.
- O `update` só permite `name` e `description` via strong parameters.
- O arquivo não pode ser substituído após o envio.
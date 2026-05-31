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

Necessita da autenticação do usuário. Cria uma nova disciplina.

> ℹ️ O campo `credits` é **opcional**. Se não informado, é calculado automaticamente
> pela carga horária (1 crédito = 15h). Exemplos: 30h → 2 créditos, 60h → 4 créditos.
> - `2` créditos (30h): usa A1 e A2 na média
> - Mais de `2` créditos: usa A1, A2 e A3 na média

- Request Body (JSON):

```json
{
    "name": "Grafos",
    "workload": 60,
    "credits": 4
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

Necessita da autenticação do usuário. Remove uma disciplina.

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Disciplina removida com sucesso             |
| 401    | Erro no token                               |
| 404    | Disciplina não encontrada                   |
| 500    | Erro interno do servidor.                   |

---

### 5. Modificação de Disciplina

#### PUT ou PATCH `/subjects/:id`

Necessita da autenticação do usuário. Altera uma disciplina existente.

> ℹ️ Também é por aqui que se registram as notas oficiais do aluno.
> Todos os campos de nota são opcionais — envie apenas os que já tiver disponíveis.

- Request Body (JSON):

```json
{
    "name": "Grafos",
    "workload": 60,
    "credits": 4,
    "grade_1": 7.0,
    "grade_2": 8.0,
    "grade_3": 6.5,
    "final_exam": null
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Disciplina atualizada com sucesso           |
| 400    | Erro na requisição (ex.: dados inválidos).  |
| 401    | Erro no token                               |
| 404    | Disciplina não encontrada                   |
| 500    | Erro interno do servidor.                   |

---

### 6. Verificar Disciplinas Cadastradas

#### GET `/subjects/`

Retorna todas as disciplinas do usuário, incluindo situação de frequência e notas registradas.

- Response Body (JSON):

```json
[
    {
        "id": 2,
        "name": "Teoria dos Grafos",
        "workload": 90,
        "credits": 4,
        "total_classes": 0,
        "absences": 0,
        "absence_limit": 22,
        "attendance_status": "safe",
        "grades": {
            "grade_1": 7.0,
            "grade_2": 8.0,
            "grade_3": null,
            "final_exam": null
        }
    }
]
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Retorna a lista de disciplinas do usuário   |
| 401    | Token inválido                              |
| 500    | Erro interno do servidor.                   |

---

### 7. Registro de Presença

#### POST `/subjects/:subject_id/attendances`

Registra uma presença em uma disciplina.

- Request Body (JSON):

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
| 401    | Token inválido                              |
| 404    | Disciplina não encontrada                   |
| 500    | Erro interno do servidor.                   |

---

### 8. Modificar Presença

#### PUT `/subjects/:subject_id/attendances/:id`

Modifica uma presença em uma disciplina.

- Request Body (JSON):

```json
{
    "date": "2026-05-18",
    "present": true
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Presença atualizada                         |
| 401    | Token inválido                              |
| 404    | Presença ou disciplina não encontrada       |
| 500    | Erro interno do servidor.                   |

---

### 9. Remover Presença

#### DELETE `/subjects/:subject_id/attendances/:id`

Remove uma presença de uma disciplina.

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Presença removida                           |
| 401    | Token inválido                              |
| 404    | Presença ou disciplina não encontrada       |
| 500    | Erro interno do servidor.                   |

---

### 10. Verificar Presenças por Disciplina

#### GET `/subjects/:subject_id/attendances`

Retorna a lista de presenças de uma disciplina.

- Response Body (JSON):

```json
[
    {
        "id": 1,
        "subject_id": 1,
        "date": "2026-05-11",
        "present": false,
        "created_at": "2026-05-11T19:02:05.555Z",
        "updated_at": "2026-05-11T19:02:05.555Z"
    }
]
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Retorna a lista de presenças                |
| 401    | Token inválido                              |
| 404    | Disciplina não encontrada                   |
| 500    | Erro interno do servidor.                   |

---

### 11. Cadastrar Compromisso Acadêmico

#### POST `/appointments`

Cria um compromisso acadêmico.

- Request Body (JSON):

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

### 12. Atualizar Compromisso Acadêmico

#### PUT ou PATCH `/appointments/:id`

Atualiza um compromisso acadêmico.

- Request Body (JSON):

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
| 404    | Compromisso não encontrado                  |
| 500    | Erro interno do servidor.                   |

---

### 13. Listar Compromissos Acadêmicos

#### GET `/appointments/`

Retorna uma lista com todos os compromissos registrados.

- Response Body (JSON):

```json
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
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | OK                                          |
| 401    | Token inválido                              |
| 500    | Erro interno do servidor.                   |

---

### 14. Buscar um Compromisso Acadêmico

#### GET `/appointments/:id`

Retorna um compromisso acadêmico específico.

- Response Body (JSON):

```json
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
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | OK                                          |
| 401    | Token inválido                              |
| 404    | Compromisso não encontrado                  |
| 500    | Erro interno do servidor.                   |

---

### 15. Apagar um Compromisso Acadêmico

#### DELETE `/appointments/:id`

Apaga um compromisso acadêmico.

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | OK                                          |
| 401    | Token inválido                              |
| 404    | Compromisso não encontrado                  |
| 500    | Erro interno do servidor.                   |

---

### 16. Listar Certificados

#### GET `/certificates`

Lista os certificados do usuário autenticado.

- Response Body (JSON):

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

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Retorna a lista de certificados             |
| 401    | Token inválido                              |
| 500    | Erro interno do servidor.                   |

---

### 17. Buscar Certificado

#### GET `/certificates/:id`

Detalhe de um certificado do usuário autenticado.

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Retorna o certificado                       |
| 401    | Token inválido                              |
| 404    | Certificado não encontrado                  |
| 500    | Erro interno do servidor.                   |

---

### 18. Criar Certificado

#### POST `/certificates`

Cria um novo certificado. Requer `multipart/form-data` por causa do upload.

> ⚠️ Usar `Content-Type: multipart/form-data` neste endpoint.
> Para os demais endpoints de certificados usar `Content-Type: application/json`.

- Request Body (multipart/form-data):

| Campo         | Obrigatório | Tipo    | Descrição                    |
|---------------|-------------|---------|------------------------------|
| `name`        | ✅          | string  | Nome do certificado          |
| `file`        | ✅          | arquivo | PDF, JPG ou PNG — máx. 10MB |
| `description` | ❌          | string  | Descrição opcional           |

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 201    | Certificado criado com sucesso              |
| 401    | Token inválido                              |
| 422    | Dados inválidos                             |
| 500    | Erro interno do servidor.                   |

---

### 19. Atualizar Certificado

#### PATCH `/certificates/:id`

Atualiza `name` e/ou `description`. O arquivo não pode ser substituído.

- Request Body (JSON):

```json
{
  "name": "Novo nome",
  "description": "Nova descrição"
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Certificado atualizado                      |
| 401    | Token inválido                              |
| 404    | Certificado não encontrado                  |
| 422    | Dados inválidos                             |
| 500    | Erro interno do servidor.                   |

---

### 20. Remover Certificado

#### DELETE `/certificates/:id`

Remove o certificado e o arquivo associado.

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Certificado removido com sucesso            |
| 401    | Token inválido                              |
| 404    | Certificado não encontrado                  |
| 500    | Erro interno do servidor.                   |

---

## 🎓 Notas e Médias

> Tela dedicada ao acompanhamento acadêmico. Separada do cadastro de disciplinas.
> As notas são registradas via `PATCH /subjects/:id` e consultadas aqui.

**Fórmulas utilizadas (UERN):**

| Tipo de disciplina         | Fórmula                            | Aprovação |
|----------------------------|------------------------------------|-----------|
| Mais de 2 créditos (> 30h) | `MP = (A1×4 + A2×5 + A3×6) / 15` | MP ≥ 7,0  |
| 2 créditos (= 30h)         | `MP = (A1×4 + A2×5) / 9`          | MP ≥ 7,0  |
| Exame final                | `MF = (MP + EF) / 2`              | MF ≥ 6,0  |

> Exame final necessário quando `4,0 < MP < 7,0`.

**Valores possíveis de `grade_status`:**

| Valor               | Significado                                      |
|---------------------|--------------------------------------------------|
| `approved`          | Aprovado direto (MP ≥ 7,0)                       |
| `approved_by_exam`  | Aprovado pelo exame final (MF ≥ 6,0)             |
| `needs_final_exam`  | Precisa de exame final (4,0 < MP < 7,0)          |
| `failed`            | Reprovado                                        |
| `partial`           | Algumas notas registradas, média incalculável     |
| `pending`           | Nenhuma nota registrada ainda                    |

---

### 21. Painel Geral de Notas

#### GET `/grades`

Retorna um resumo geral e a situação de notas de todas as disciplinas do usuário.

- Response Body (JSON):

```json
{
  "summary": {
    "total": 3,
    "approved": 1,
    "approved_by_exam": 0,
    "needs_final_exam": 1,
    "failed": 0,
    "pending": 1
  },
  "subjects": [
    {
      "subject_id": 1,
      "subject_name": "Cálculo I",
      "credits": 4,
      "grade_status": "approved",
      "status_message": "Aprovado por média.",
      "weighted_average": 7.5,
      "final_average": null,
      "minimum_final_exam": null,
      "grades": {
        "grade_1": 7.0,
        "grade_2": 7.5,
        "grade_3": 8.0,
        "final_exam": null
      }
    },
    {
      "subject_id": 2,
      "subject_name": "Física I",
      "credits": 4,
      "grade_status": "needs_final_exam",
      "status_message": "Média entre 4,0 e 7,0. Necessário exame final.",
      "weighted_average": 5.6,
      "final_average": null,
      "minimum_final_exam": 6.4,
      "grades": {
        "grade_1": 5.0,
        "grade_2": 6.0,
        "grade_3": 5.5,
        "final_exam": null
      }
    },
    {
      "subject_id": 3,
      "subject_name": "Inglês",
      "credits": null,
      "grade_status": "pending",
      "status_message": "Aguardando notas.",
      "weighted_average": null,
      "final_average": null,
      "minimum_final_exam": null,
      "grades": {
        "grade_1": null,
        "grade_2": null,
        "grade_3": null,
        "final_exam": null
      }
    }
  ]
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Retorna o painel de notas                   |
| 401    | Token inválido                              |
| 500    | Erro interno do servidor.                   |

---

### 22. Detalhe de Notas por Disciplina

#### GET `/grades/:subject_id`

Retorna as notas e situação acadêmica detalhada de uma disciplina, incluindo frequência.

- Response Body (JSON):

```json
{
  "subject_id": 1,
  "subject_name": "Cálculo I",
  "credits": 4,
  "grade_status": "approved",
  "status_message": "Aprovado por média.",
  "weighted_average": 7.5,
  "final_average": null,
  "minimum_final_exam": null,
  "grades": {
    "grade_1": 7.0,
    "grade_2": 7.5,
    "grade_3": 8.0,
    "final_exam": null
  },
  "attendance": {
    "total_classes": 40,
    "absences": 4,
    "absence_limit": 15,
    "status": "safe"
  }
}
```

- **Respostas possíveis:**

| Código | Descrição                                   |
|--------|---------------------------------------------|
| 200    | Retorna o detalhe da disciplina             |
| 401    | Token inválido                              |
| 404    | Disciplina não encontrada                   |
| 500    | Erro interno do servidor.                   |

---

### 23. Simulador de Notas

#### POST `/grades/simulate`

Calcula a média com notas hipotéticas. **Não salva nada no banco e não precisa de uma disciplina cadastrada.**
Útil para simular cenários como "quanto preciso tirar na A3 para passar?".

- Request Body (JSON) — disciplina com mais de 2 créditos:

```json
{
  "grade_1": 6.0,
  "grade_2": 5.5,
  "grade_3": 7.0
}
```

- Request Body (JSON) — disciplina com 2 créditos:

```json
{
  "grade_1": 6.0,
  "grade_2": 5.5,
  "two_credit_subject": true
}
```

- Request Body (JSON) — incluindo exame final na simulação:

```json
{
  "grade_1": 5.0,
  "grade_2": 6.0,
  "grade_3": 5.5,
  "final_exam": 8.0
}
```

- Response Body (JSON):

```json
{
  "simulation": {
    "weighted_average": 5.6,
    "final_average": 6.8,
    "grade_status": "approved_by_exam",
    "status_message": "Aprovado pelo exame final.",
    "minimum_final_exam": null,
    "grades": {
      "grade_1": 5.0,
      "grade_2": 6.0,
      "grade_3": 5.5,
      "final_exam": 8.0
    }
  }
}
```

- **Respostas possíveis:**

| Código | Descrição                                         |
|--------|---------------------------------------------------|
| 200    | Retorna o resultado da simulação                  |
| 401    | Token inválido                                    |
| 422    | Nota inválida (fora do intervalo 0–10 ou ausente) |
| 500    | Erro interno do servidor.                         |

> ℹ️ O campo `minimum_final_exam` aparece quando `grade_status` é `needs_final_exam`,
> indicando a nota mínima necessária no exame final para aprovação.

---

## 🔒 Segurança

- Todas as rotas passam pelo `authenticate_request!` do `ApplicationController`.
- Buscas de recursos usam sempre `current_user` como escopo — um usuário nunca acessa dados de outro.
- O arquivo de certificado não pode ser substituído após o envio.
- Notas fora do intervalo 0–10 são rejeitadas com erro `422`.
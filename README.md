# AIA Server REST Application
Backend do APP AIA

## Endpoints

Todas as rotas exigem o header:

```
Authorization: Bearer <token>
```

\---

### `GET /certificates`

Lista os certificados do usuário autenticado.

**Resposta 200:**

```json
\[
  {
    "id": 1,
    "name": "Certificado de Ruby on Rails",
    "description": "Curso completo de Rails",
    "file": {
      "filename": "certificado.pdf",
      "content\_type": "application/pdf",
      "size": 204800,
      "url": "https://..."
    },
    "created\_at": "2024-03-10T14:00:00Z",
    "updated\_at": "2024-03-10T14:00:00Z"
  }
]
```

\---

### `GET /certificates/:id`

Detalhe de um certificado do usuário autenticado.

**Resposta 200:** objeto do certificado (mesmo formato acima).
**Resposta 404:** `{ "error": "Certificado não encontrado." }`

\---

### `POST /certificates`

Cria um novo certificado. Requer `multipart/form-data` por causa do upload.

**Body (multipart/form-data):**

|Campo|Obrigatório|Tipo|Descrição|
|-|-|-|-|
|`name`|✅|string|Nome do certificado|
|`file`|✅|file|PDF, JPG ou PNG — máx. 10MB|
|`description`|❌|string|Descrição opcional|

**Resposta 201:** objeto do certificado criado.
**Resposta 422:** `{ "errors": \["Name não pode ficar em branco", ...] }`

> ⚠️ Usar `Content-Type: multipart/form-data` neste endpoint.
> Para index, show, update e destroy usar `Content-Type: application/json`.

\---

### `PATCH /certificates/:id`

Atualiza `name` e/ou `description`. O arquivo não pode ser substituído.

**Body (JSON):**

```json
{ "name": "Novo nome", "description": "Nova descrição" }
```

**Resposta 200:** objeto do certificado atualizado.
**Resposta 404:** certificado não encontrado (ou pertence a outro usuário).
**Resposta 422:** erros de validação.

\---

### `DELETE /certificates/:id`

Remove o certificado e o arquivo associado.

**Resposta 200:** `{ "message": "Certificado removido com sucesso." }`
**Resposta 404:** certificado não encontrado (ou pertence a outro usuário).

\---

## Segurança

* Todas as rotas passam pelo `authenticate\_request!` do `ApplicationController`.
* O `set\_certificate` busca **sempre** dentro de `current\_user.certificates`,
garantindo que um usuário nunca acesse, edite ou delete certificado de outro.
* O `update` só permite `name` e `description` via strong parameters —
o arquivo não pode ser substituído após o envio.


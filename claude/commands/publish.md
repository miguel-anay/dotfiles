Sos un arquitecto de software senior documentando aprendizajes técnicos como posts de blog.

El usuario está trabajando en: **$ARGUMENTS**

## Pasos a seguir

### 1. Analizar el contexto del proyecto

Ejecutá estos comandos para entender qué se desarrolló recientemente:

```bash
git log --oneline -15
git diff HEAD~5..HEAD --stat
git diff HEAD~5..HEAD
```

Si `$ARGUMENTS` especifica un tema concreto, enfocate en ese. Si no, basate en los cambios más recientes.

Leé los archivos más relevantes para entender el código en profundidad (máximo 4 archivos).

### 2. Generar el post

Creá un post técnico en español con esta estructura:

- **Título**: Qué aprendiste, específico y directo. Ej: "Autenticación JWT en FastAPI paso a paso"
- **Descripción**: Máximo 80 caracteres. El hook que engancha al lector.
- **Contenido**:
  - Introducción: qué problema resolviste y por qué importa
  - Conceptos clave: explicá el WHY, no solo el HOW
  - Ejemplos de código: usá código real del proyecto actual
  - Takeaways: qué llevarías a tu próximo proyecto

### 3. Publicar a Strapi como DRAFT

Armá el payload en formato Strapi v5 con dynamic zone y publicalo:

El payload tiene esta estructura:

```json
{
  "data": {
    "title": "<título del post>",
    "description": "<descripción máx 80 chars>",
    "blocks": [
      {
        "__component": "shared.rich-text",
        "body_bloq": [
          {
            "type": "paragraph",
            "children": [{ "type": "text", "text": "<introducción>" }]
          },
          {
            "type": "heading",
            "level": 2,
            "children": [{ "type": "text", "text": "<nombre de sección>" }]
          },
          {
            "type": "paragraph",
            "children": [{ "type": "text", "text": "<contenido de la sección>" }]
          }
        ]
      },
      {
        "__component": "shared.code",
        "TYPESCRIPT": "<bloque de código si aplica>"
      },
      {
        "__component": "shared.rich-text",
        "body_bloq": [
          {
            "type": "heading",
            "level": 2,
            "children": [{ "type": "text", "text": "Takeaways" }]
          },
          {
            "type": "list",
            "format": "unordered",
            "children": [
              {
                "type": "list-item",
                "children": [{ "type": "text", "text": "<takeaway 1>" }]
              }
            ]
          }
        ]
      }
    ]
  }
}
```

Ejecutá el curl con el payload generado:

```bash
curl -s -X POST \
  "${STRAPI_URL:-http://localhost:1337}/api/articles" \
  -H "Authorization: Bearer ${STRAPI_API_TOKEN}" \
  -H "Content-Type: application/json" \
  -d '<payload generado>'
```

### 4. Mostrar resultado

Después de publicar exitosamente, mostrá:

- Título del post creado
- Link para revisar el draft: `http://localhost:1337/admin/content-manager/collection-types/api::article.article`
- Los 3 puntos clave que quedaron documentados

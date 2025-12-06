# API REST - Controle de Estoque

## 🚀 Rotas da API

### Categorias
```
GET    /api/categorias       - Lista todas as categorias
GET    /api/categorias/{id}  - Busca categoria por ID
POST   /api/categorias       - Cria nova categoria
PUT    /api/categorias/{id}  - Atualiza categoria
DELETE /api/categorias/{id}  - Remove categoria
```

### Fornecedores
```
GET    /api/fornecedores       - Lista todos os fornecedores
GET    /api/fornecedores/{id}  - Busca fornecedor por ID
POST   /api/fornecedores       - Cria novo fornecedor
PUT    /api/fornecedores/{id}  - Atualiza fornecedor
DELETE /api/fornecedores/{id}  - Remove fornecedor
```

### Produtos
```
GET    /api/produtos       - Lista todos os produtos
GET    /api/produtos/{id}  - Busca produto por ID
POST   /api/produtos       - Cria novo produto (com categoria, fornecedores e estoque)
PUT    /api/produtos/{id}  - Atualiza produto
DELETE /api/produtos/{id}  - Remove produto
```

### Clientes
```
GET    /api/clientes       - Lista todos os clientes
GET    /api/clientes/{id}  - Busca cliente por ID
POST   /api/clientes       - Cria novo cliente
PUT    /api/clientes/{id}  - Atualiza cliente
DELETE /api/clientes/{id}  - Remove cliente
```

### Vendas
```
GET    /api/vendas       - Lista todas as vendas
GET    /api/vendas/{id}  - Busca venda por ID
POST   /api/vendas       - Registra nova venda (com validação e baixa automática de estoque)
```

## 📝 Exemplos de JSON

### Criar Categoria
```json
POST /api/categorias
{
  "nome": "Eletrônicos"
}
```

### Criar Fornecedor
```json
POST /api/fornecedores
{
  "nome": "TechSupply Inc"
}
```

### Criar Produto
```json
POST /api/produtos
{
  "nome": "Notebook Gamer Pro",
  "preco": 4500.00,
  "categoria": {"id": 1},
  "fornecedores": [{"id": 1}],
  "estoque": {"quantidade": 15}
}
```

### Criar Cliente
```json
POST /api/clientes
{
  "nome": "João Silva",
  "email": "joao@email.com",
  "telefone": "(19) 99999-9999"
}
```

### Registrar Venda
```json
POST /api/vendas
{
  "clienteId": 1,
  "itens": [
    {
      "produtoId": 1,
      "quantidade": 2
    }
  ]
}
```

## ⚙️ Como Executar

```bash
# Configurar senha do banco em application.properties
spring.datasource.password=SUA_SENHA

# Executar aplicação
mvn spring-boot:run
```

A API estará disponível em: `http://localhost:8080`

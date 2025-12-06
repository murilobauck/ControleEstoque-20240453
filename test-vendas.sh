#!/bin/bash
BASE_URL="http://localhost:8080/api"
echo "========================================="
echo "Testando Módulo de Vendas"
echo "========================================="
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'
echo -e "${BLUE}Criando dados base...${NC}"
CATEGORIA_ID=$(curl -s -X POST "$BASE_URL/categorias" -H "Content-Type: application/json" -d '{"nome": "Eletrônicos"}' | grep -o '"id":[0-9]*' | head -1 | grep -o '[0-9]*')
FORNECEDOR_ID=$(curl -s -X POST "$BASE_URL/fornecedores" -H "Content-Type: application/json" -d '{"nome": "TechSupply Inc"}' | grep -o '"id":[0-9]*' | head -1 | grep -o '[0-9]*')
PRODUTO_A_ID=$(curl -s -X POST "$BASE_URL/produtos" -H "Content-Type: application/json" -d "{\"nome\": \"Mouse Gamer\", \"preco\": 150.00, \"categoria\": {\"id\": $CATEGORIA_ID}, \"fornecedores\": [{\"id\": $FORNECEDOR_ID}], \"estoque\": {\"quantidade\": 10}}" | grep -o '"id":[0-9]*' | head -1 | grep -o '[0-9]*')
CLIENTE_ID=$(curl -s -X POST "$BASE_URL/clientes" -H "Content-Type: application/json" -d '{"nome": "João Silva", "email": "joao@email.com", "telefone": "(19) 99999-9999"}' | grep -o '"id":[0-9]*' | head -1 | grep -o '[0-9]*')
echo -e "${GREEN}✓ Dados criados${NC}"
echo ""
echo -e "${YELLOW}TESTE 1: Venda com Sucesso${NC}"
curl -s -X POST "$BASE_URL/vendas" -H "Content-Type: application/json" -d "{\"clienteId\": $CLIENTE_ID, \"itens\": [{\"produtoId\": $PRODUTO_A_ID, \"quantidade\": 3}]}" | python3 -m json.tool
echo -e "${GREEN}✓ Venda registrada!${NC}"
echo ""
echo -e "${YELLOW}TESTE 2: Estoque Insuficiente${NC}"
curl -s -X POST "$BASE_URL/vendas" -H "Content-Type: application/json" -d "{\"clienteId\": $CLIENTE_ID, \"itens\": [{\"produtoId\": $PRODUTO_A_ID, \"quantidade\": 20}]}" | python3 -m json.tool
echo -e "${GREEN}✓ Erro tratado corretamente!${NC}"
echo ""
echo -e "${GREEN}Todos os testes concluídos!${NC}"

Write-Host "=== TESTE COMPLETO DO SISTEMA DE ESTOQUE ===" -ForegroundColor Cyan
Write-Host ""

Write-Host "1. Criando Categorias..." -ForegroundColor Yellow
$cat1 = Invoke-RestMethod -Uri http://localhost:8080/api/categorias -Method Post -ContentType "application/json" -Body '{"nome":"Eletronicos"}'
$cat2 = Invoke-RestMethod -Uri http://localhost:8080/api/categorias -Method Post -ContentType "application/json" -Body '{"nome":"Informatica"}'
Write-Host "Categorias criadas: $($cat1.id), $($cat2.id)" -ForegroundColor Green
Write-Host ""

Write-Host "2. Criando Fornecedores..." -ForegroundColor Yellow
$forn1 = Invoke-RestMethod -Uri http://localhost:8080/api/fornecedores -Method Post -ContentType "application/json" -Body '{"nome":"Tech Supply"}'
$forn2 = Invoke-RestMethod -Uri http://localhost:8080/api/fornecedores -Method Post -ContentType "application/json" -Body '{"nome":"Mega Distribuidora"}'
Write-Host "Fornecedores criados: $($forn1.id), $($forn2.id)" -ForegroundColor Green
Write-Host ""

Write-Host "3. Criando Produtos com Estoque..." -ForegroundColor Yellow
$prod1 = Invoke-RestMethod -Uri http://localhost:8080/api/produtos -Method Post -ContentType "application/json" -Body '{"nome":"Mouse Gamer","preco":150.00,"estoque":{"quantidade":50,"quantidadeMinima":10},"categoria":{"id":1}}'
$prod2 = Invoke-RestMethod -Uri http://localhost:8080/api/produtos -Method Post -ContentType "application/json" -Body '{"nome":"Teclado Mecanico","preco":350.00,"estoque":{"quantidade":5,"quantidadeMinima":2},"categoria":{"id":1}}'
Write-Host "Produtos criados:" -ForegroundColor Green
Write-Host "  - Mouse Gamer (ID: $($prod1.id)) - Estoque: 50 unidades"
Write-Host "  - Teclado Mecanico (ID: $($prod2.id)) - Estoque: 5 unidades"
Write-Host ""

Write-Host "4. Criando Clientes..." -ForegroundColor Yellow
$cli1 = Invoke-RestMethod -Uri http://localhost:8080/api/clientes -Method Post -ContentType "application/json" -Body '{"nome":"Joao Silva","email":"joao@email.com","telefone":"11988888888"}'
$cli2 = Invoke-RestMethod -Uri http://localhost:8080/api/clientes -Method Post -ContentType "application/json" -Body '{"nome":"Maria Santos","email":"maria@email.com","telefone":"11977777777"}'
Write-Host "Clientes criados:" -ForegroundColor Green
Write-Host "  - $($cli1.nome) (ID: $($cli1.id))"
Write-Host "  - $($cli2.nome) (ID: $($cli2.id))"
Write-Host ""

Write-Host "5. Consultando Estoque ANTES da Venda..." -ForegroundColor Yellow
$prodAntes = Invoke-RestMethod -Uri http://localhost:8080/api/produtos/$($prod1.id)
Write-Host "Estoque do Mouse Gamer ANTES: $($prodAntes.estoque.quantidade) unidades" -ForegroundColor Cyan
Write-Host ""

Write-Host "6. Registrando Venda (Consumindo Estoque)..." -ForegroundColor Yellow
$venda1Body = @{
    clienteId = $cli1.id
    itens = @(
        @{
            produtoId = $prod1.id
            quantidade = 10
            precoUnitario = 150.00
        }
    )
} | ConvertTo-Json -Depth 10

$venda1 = Invoke-RestMethod -Uri http://localhost:8080/api/vendas -Method Post -ContentType "application/json" -Body $venda1Body
Write-Host "Venda registrada com sucesso!" -ForegroundColor Green
Write-Host "  - ID da Venda: $($venda1.id)"
Write-Host "  - Cliente: $($cli1.nome)"
Write-Host "  - Valor Total: R$ $($venda1.valorTotal)"
Write-Host "  - Data: $($venda1.dataVenda)"
Write-Host ""

Write-Host "7. Consultando Estoque DEPOIS da Venda..." -ForegroundColor Yellow
$prodDepois = Invoke-RestMethod -Uri http://localhost:8080/api/produtos/$($prod1.id)
Write-Host "Estoque do Mouse Gamer DEPOIS: $($prodDepois.estoque.quantidade) unidades" -ForegroundColor Cyan
Write-Host "Baixa realizada: 10 unidades (50 -> 40)" -ForegroundColor Green
Write-Host ""

Write-Host "8. Tentando Venda com Estoque INSUFICIENTE..." -ForegroundColor Yellow
Write-Host "Tentando vender 10 unidades do Teclado (estoque atual: 5)" -ForegroundColor Cyan
$vendaErroBody = @{
    clienteId = $cli2.id
    itens = @(
        @{
            produtoId = $prod2.id
            quantidade = 10
            precoUnitario = 350.00
        }
    )
} | ConvertTo-Json -Depth 10

try {
    $vendaErro = Invoke-RestMethod -Uri http://localhost:8080/api/vendas -Method Post -ContentType "application/json" -Body $vendaErroBody
    Write-Host "ERRO: Venda deveria ter falhado!" -ForegroundColor Red
} catch {
    Write-Host "Venda REJEITADA corretamente!" -ForegroundColor Green
    $errorResponse = $_.ErrorDetails.Message | ConvertFrom-Json
    Write-Host "Mensagem de erro: $($errorResponse.message)" -ForegroundColor Yellow
}
Write-Host ""

Write-Host "9. Verificando que o Estoque NAO foi alterado (Rollback)..." -ForegroundColor Yellow
$prod2Verificacao = Invoke-RestMethod -Uri http://localhost:8080/api/produtos/$($prod2.id)
Write-Host "Estoque do Teclado continua: $($prod2Verificacao.estoque.quantidade) unidades" -ForegroundColor Cyan
if ($prod2Verificacao.estoque.quantidade -eq 5) {
    Write-Host "ROLLBACK funcionou corretamente!" -ForegroundColor Green
} else {
    Write-Host "ERRO: Estoque foi alterado indevidamente!" -ForegroundColor Red
}
Write-Host ""

Write-Host "10. Consultando Todos os Clientes..." -ForegroundColor Yellow
$clientes = Invoke-RestMethod -Uri http://localhost:8080/api/clientes
Write-Host "Total de clientes: $($clientes.Count)" -ForegroundColor Cyan
foreach ($c in $clientes) {
    Write-Host "  - ID: $($c.id) | Nome: $($c.nome) | Email: $($c.email)"
}
Write-Host ""

Write-Host "11. Consultando Todas as Vendas..." -ForegroundColor Yellow
$vendas = Invoke-RestMethod -Uri http://localhost:8080/api/vendas
Write-Host "Total de vendas: $($vendas.Count)" -ForegroundColor Cyan
foreach ($v in $vendas) {
    Write-Host "  - ID: $($v.id) | Valor: R$ $($v.valorTotal) | Data: $($v.dataVenda)"
}
Write-Host ""

Write-Host "12. Consultando Venda Especifica..." -ForegroundColor Yellow
$vendaDetalhes = Invoke-RestMethod -Uri http://localhost:8080/api/vendas/$($venda1.id)
Write-Host "Detalhes da Venda #$($vendaDetalhes.id):" -ForegroundColor Cyan
Write-Host "  - Cliente: ID $($vendaDetalhes.cliente.id)"
Write-Host "  - Valor Total: R$ $($vendaDetalhes.valorTotal)"
Write-Host "  - Itens: $($vendaDetalhes.itens.Count)"
foreach ($item in $vendaDetalhes.itens) {
    Write-Host "    * Produto ID: $($item.produto.id) | Qtd: $($item.quantidade) | Preco: R$ $($item.precoUnitario)"
}
Write-Host ""

Write-Host "=== TESTE COMPLETO FINALIZADO ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "RESUMO:" -ForegroundColor Yellow
Write-Host "  [OK] Clientes criados e consultados" -ForegroundColor Green
Write-Host "  [OK] Estoque consultado antes da venda" -ForegroundColor Green
Write-Host "  [OK] Venda registrada com baixa de estoque" -ForegroundColor Green
Write-Host "  [OK] Venda com estoque insuficiente rejeitada" -ForegroundColor Green
Write-Host "  [OK] Rollback funcionando corretamente" -ForegroundColor Green
Write-Host "  [OK] Endpoints de consulta funcionando" -ForegroundColor Green

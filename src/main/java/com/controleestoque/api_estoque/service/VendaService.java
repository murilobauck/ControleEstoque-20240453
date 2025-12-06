package com.controleestoque.api_estoque.service;
import com.controleestoque.api_estoque.dto.ItemVendaDTO;
import com.controleestoque.api_estoque.dto.VendaDTO;
import com.controleestoque.api_estoque.exception.EstoqueInsuficienteException;
import com.controleestoque.api_estoque.exception.ResourceNotFoundException;
import com.controleestoque.api_estoque.model.*;
import com.controleestoque.api_estoque.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
@Service
@RequiredArgsConstructor
public class VendaService {
    private final VendaRepository repository;
    private final ClienteRepository clienteRepo;
    private final ProdutoRepository produtoRepo;
    private final EstoqueRepository estoqueRepo;
    
    @Transactional(readOnly = true)
    public List<Venda> listarTodas() {
        return repository.findAll();
    }
    
    @Transactional(readOnly = true)
    public Venda buscarPorId(Long id) {
        return repository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Venda nao encontrada: " + id));
    }
    @Transactional
    public Venda registrarVenda(VendaDTO dados) {
        Cliente cli = clienteRepo.findById(dados.getClienteId())
            .orElseThrow(() -> new ResourceNotFoundException("Cliente nao encontrado: " + dados.getClienteId()));
        
        Venda venda = new Venda(cli);
        
        for (ItemVendaDTO item : dados.getItens()) {
            Produto prod = produtoRepo.findById(item.getProdutoId())
                .orElseThrow(() -> new ResourceNotFoundException("Produto nao encontrado: " + item.getProdutoId()));
            
            Estoque est = prod.getEstoque();
            if (est == null) {
                throw new ResourceNotFoundException("Estoque nao encontrado: " + prod.getNome());
            }
            
            Integer qtdDisponivel = est.getQuantidade();
            Integer qtdSolicitada = item.getQuantidade();
            
            if (qtdDisponivel < qtdSolicitada) {
                throw new EstoqueInsuficienteException(prod.getNome(), qtdDisponivel, qtdSolicitada);
            }
            
            ItemVenda itemVenda = new ItemVenda(prod, qtdSolicitada, prod.getPreco());
            venda.adicionarItem(itemVenda);
            
            est.setQuantidade(qtdDisponivel - qtdSolicitada);
            estoqueRepo.save(est);
        }
        
        venda.calcularValorTotal();
        return repository.save(venda);
    }
}

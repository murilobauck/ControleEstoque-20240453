package com.controleestoque.api_estoque.service;
import com.controleestoque.api_estoque.exception.ResourceNotFoundException;
import com.controleestoque.api_estoque.model.Cliente;
import com.controleestoque.api_estoque.repository.ClienteRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
@Service
@RequiredArgsConstructor
public class ClienteService {
    private final ClienteRepository repository;
    
    @Transactional(readOnly = true)
    public List<Cliente> listarTodos() {
        return repository.findAll();
    }
    
    @Transactional(readOnly = true)
    public Cliente buscarPorId(Long id) {
        return repository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Cliente nao encontrado: " + id));
    }
    
    @Transactional
    public Cliente criar(Cliente dados) {
        return repository.save(dados);
    }
    
    @Transactional
    public Cliente atualizar(Long id, Cliente dados) {
        Cliente cli = buscarPorId(id);
        cli.setNome(dados.getNome());
        cli.setEmail(dados.getEmail());
        cli.setTelefone(dados.getTelefone());
        return repository.save(cli);
    }
    
    @Transactional
    public void deletar(Long id) {
        Cliente cli = buscarPorId(id);
        repository.delete(cli);
    }
}

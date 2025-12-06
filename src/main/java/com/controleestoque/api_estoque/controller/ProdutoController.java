package com.controleestoque.api_estoque.controller;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.springframework.http.*;
import org.springframework.web.bind.annotation.*;
import com.controleestoque.api_estoque.model.Fornecedor;
import com.controleestoque.api_estoque.model.Produto;
import com.controleestoque.api_estoque.repository.CategoriaRepository;
import com.controleestoque.api_estoque.repository.FornecedorRepository;
import com.controleestoque.api_estoque.repository.ProdutoRepository;
import lombok.RequiredArgsConstructor;
@RestController
@RequestMapping("/api/produtos")
@RequiredArgsConstructor
public class ProdutoController {
    private final ProdutoRepository repository;
    private final CategoriaRepository categoriaRepo;
    private final FornecedorRepository fornecedorRepo;
    
    @GetMapping
    public List<Produto> listar() {
        return repository.findAll();
    }
    
    @GetMapping("/{id}")
    public ResponseEntity<Produto> buscar(@PathVariable Long id) {
        return repository.findById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }
    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public ResponseEntity<Produto> salvar(@RequestBody Produto dados) {
        if (dados.getCategoria() != null && dados.getCategoria().getId() != null) {
            categoriaRepo.findById(dados.getCategoria().getId())
                .ifPresent(dados::setCategoria);
        } else {
             return ResponseEntity.badRequest().build();
        }
        if (dados.getFornecedores() != null && !dados.getFornecedores().isEmpty()) {
            Set<Fornecedor> fornecedores = new HashSet<>();
            dados.getFornecedores().forEach(f -> {
                fornecedorRepo.findById(f.getId())
                    .ifPresent(fornecedores::add);
            });
            dados.setFornecedores(fornecedores);
        }
        Produto novo = repository.save(dados);
        return ResponseEntity.status(HttpStatus.CREATED).body(novo);
    }
    @PutMapping("/{id}")
    public ResponseEntity<Produto> atualizar(@PathVariable Long id, @RequestBody Produto dados) {
        return repository.findById(id)
                .map(prod -> {
                    prod.setNome(dados.getNome());
                    prod.setPreco(dados.getPreco());
                    if (dados.getCategoria() != null && dados.getCategoria().getId() != null) {
                        categoriaRepo.findById(dados.getCategoria().getId())
                            .ifPresent(prod::setCategoria);
                    }
                    if (dados.getEstoque() != null) {
                        if (prod.getEstoque() != null) {
                            prod.getEstoque().setQuantidade(dados.getEstoque().getQuantidade());
                        } else {
                            prod.setEstoque(dados.getEstoque());
                        }
                    }
                    Produto atualizado = repository.save(prod);
                    return ResponseEntity.ok(atualizado);
                })
                .orElse(ResponseEntity.notFound().build());
    }
    
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> remover(@PathVariable Long id) {
        if (!repository.existsById(id)) {
            return ResponseEntity.notFound().build();
        }
        repository.deleteById(id);
        return ResponseEntity.noContent().build();
    }
}

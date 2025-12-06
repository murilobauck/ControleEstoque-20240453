package com.controleestoque.api_estoque.controller;
import com.controleestoque.api_estoque.dto.VendaDTO;
import com.controleestoque.api_estoque.model.Venda;
import com.controleestoque.api_estoque.service.VendaService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;
@RestController
@RequestMapping("/api/vendas")
@RequiredArgsConstructor
public class VendaController {
    private final VendaService vendaService;
    @GetMapping
    public List<Venda> listarTodas() {
        return vendaService.listarTodas();
    }
    @GetMapping("/{id}")
    public ResponseEntity<Venda> buscarPorId(@PathVariable Long id) {
        Venda venda = vendaService.buscarPorId(id);
        return ResponseEntity.ok(venda);
    }
    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public Venda registrarVenda(@RequestBody VendaDTO vendaDTO) {
        return vendaService.registrarVenda(vendaDTO);
    }
}

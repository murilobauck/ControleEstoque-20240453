package com.controleestoque.api_estoque.exception;
public class EstoqueInsuficienteException extends RuntimeException {
    private String produtoNome;
    private Integer quantidadeDisponivel;
    private Integer quantidadeSolicitada;
    public EstoqueInsuficienteException(String produtoNome, Integer quantidadeDisponivel, Integer quantidadeSolicitada) {
        super(String.format("Estoque insuficiente para o produto '%s'. Disponível: %d, Solicitado: %d", 
            produtoNome, quantidadeDisponivel, quantidadeSolicitada));
        this.produtoNome = produtoNome;
        this.quantidadeDisponivel = quantidadeDisponivel;
        this.quantidadeSolicitada = quantidadeSolicitada;
    }
    public String getProdutoNome() { return produtoNome; }
    public Integer getQuantidadeDisponivel() { return quantidadeDisponivel; }
    public Integer getQuantidadeSolicitada() { return quantidadeSolicitada; }
}

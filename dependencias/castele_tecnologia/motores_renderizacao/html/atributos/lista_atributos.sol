local ListaAtributos = {}
ListaAtributos.__nome = "lista_atributos"
ListaAtributos.__índice = ListaAtributos

defina_metatabela(ListaAtributos, {
  __chame = função(ego, propriedades)
    retorne defina_metatabela(propriedades ou {}, ego)
  fim
})

função ListaAtributos:renderize()
  local partes = {}

  para chave, valor em obtenha_pares(ego) faça
    tabela.insira(partes, valor:renderize())
  fim
  
  retorne tabela.concatene(partes)
fim

retorne ListaAtributos


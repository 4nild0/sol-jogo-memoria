Lista = {}
Lista.__índice = Lista

defina_metatabela(Lista, {
  __chame = função(ego)
    retorne defina_metatabela({ itens = {} }, Lista)
  fim
})

função Lista.acrescente(ego, item)
  tabela.insira(ego.itens, item)
fim

função Lista.tamanho(ego)
  retorne #ego.itens
fim

função Lista.obtenha(ego, índice)
  retorne ego.itens[índice]
fim

retorne Lista
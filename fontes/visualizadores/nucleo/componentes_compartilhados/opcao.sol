Opção = {}
Opção.__índice = Opção

defina_metatabela(Opção, {
  __chame = função(ego, característica)
    se característica == nulo então
      retorne defina_metatabela({}, ego)
    fim
    retorne defina_metatabela(característica, ego)
  fim
})

retorne Opção

local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Cabeçalho = {}
Cabeçalho.__nome = "Cabeçalho"
Cabeçalho.__índice = Elemento

defina_metatabela(Cabeçalho, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Cabeçalho


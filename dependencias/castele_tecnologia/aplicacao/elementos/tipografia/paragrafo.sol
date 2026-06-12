local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Parágrafo = {}
Parágrafo.__nome = "Parágrafo"
Parágrafo.__índice = Elemento

defina_metatabela(Parágrafo, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Parágrafo


local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Índice = {}
Índice.__nome = "Índice"
Índice.__índice = Elemento

defina_metatabela(Índice, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Índice


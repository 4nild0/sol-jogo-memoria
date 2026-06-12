local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Direcionador = {}
Direcionador.__nome = "Direcionador"
Direcionador.__índice = Elemento

defina_metatabela(Direcionador, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Direcionador


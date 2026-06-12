local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Identificador = {}
Identificador.__nome = "Identificador"
Identificador.__índice = Elemento

defina_metatabela(Identificador, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Identificador


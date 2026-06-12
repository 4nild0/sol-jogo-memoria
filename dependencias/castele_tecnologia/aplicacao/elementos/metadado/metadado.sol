local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Metadado = {}
Metadado.__nome = "Metadado"
Metadado.__índice = Elemento

defina_metatabela(Metadado, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Metadado


local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Meta = {}
Meta.__nome = "Meta"
Meta.__índice = Elemento

defina_metatabela(Meta, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Meta


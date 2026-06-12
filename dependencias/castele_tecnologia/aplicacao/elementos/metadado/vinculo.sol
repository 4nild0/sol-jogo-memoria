local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Vínculo = {}
Vínculo.__nome = "Vínculo"
Vínculo.__índice = Elemento

defina_metatabela(Vínculo, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Vínculo


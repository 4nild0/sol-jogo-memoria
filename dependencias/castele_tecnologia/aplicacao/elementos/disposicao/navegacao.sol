local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Navegação = {}
Navegação.__nome = "Navegação"
Navegação.__índice = Elemento

defina_metatabela(Navegação, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Navegação


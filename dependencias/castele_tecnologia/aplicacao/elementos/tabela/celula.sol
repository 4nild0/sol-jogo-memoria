local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Célula = {}
Célula.__nome = "Célula"
Célula.__índice = Elemento

defina_metatabela(Célula, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Célula


local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Seleção = {}
Seleção.__nome = "Seleção"
Seleção.__índice = Elemento

defina_metatabela(Seleção, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Seleção


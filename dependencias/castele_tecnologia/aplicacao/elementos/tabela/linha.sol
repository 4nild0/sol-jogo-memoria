local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Linha = {}
Linha.__nome = "Linha"
Linha.__índice = Elemento

defina_metatabela(Linha, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Linha


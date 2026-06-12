local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Roteiro = {}
Roteiro.__nome = "Roteiro"
Roteiro.__índice = Elemento

defina_metatabela(Roteiro, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Roteiro


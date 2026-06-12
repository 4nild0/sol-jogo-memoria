local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Progresso = {}
Progresso.__nome = "Progresso"
Progresso.__índice = Elemento

defina_metatabela(Progresso, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Progresso


local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Botão = {}
Botão.__nome = "Botão"
Botão.__índice = Elemento

defina_metatabela(Botão, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Botão


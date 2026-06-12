local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Robusto = {}
Robusto.__nome = "Robusto"
Robusto.__índice = Elemento

defina_metatabela(Robusto, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Robusto


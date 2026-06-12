local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Estilo = {}
Estilo.__nome = "Estilo"
Estilo.__índice = Elemento

defina_metatabela(Estilo, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Estilo


local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Lateral = {}
Lateral.__nome = "Lateral"
Lateral.__índice = Elemento

defina_metatabela(Lateral, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Lateral


local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Título = {}
Título.__nome = "Título"
Título.__índice = Elemento

defina_metatabela(Título, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Título


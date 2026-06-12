local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Texto = {}
Texto.__nome = "Texto"
Texto.__índice = Elemento

defina_metatabela(Texto, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Texto


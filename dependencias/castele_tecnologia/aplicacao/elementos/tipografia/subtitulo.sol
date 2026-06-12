local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Subtítulo = {}
Subtítulo.__nome = "Subtítulo"
Subtítulo.__índice = Elemento

defina_metatabela(Subtítulo, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Subtítulo


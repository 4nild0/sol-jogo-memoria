local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Vídeo = {}
Vídeo.__nome = "Vídeo"
Vídeo.__índice = Elemento

defina_metatabela(Vídeo, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Vídeo


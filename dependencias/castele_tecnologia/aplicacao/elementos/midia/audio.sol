local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Áudio = {}
Áudio.__nome = "Áudio"
Áudio.__índice = Elemento

defina_metatabela(Áudio, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Áudio


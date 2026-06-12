local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Imagem = {}
Imagem.__nome = "Imagem"
Imagem.__índice = Elemento

defina_metatabela(Imagem, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Imagem


local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Artigo = {}
Artigo.__nome = "Artigo"
Artigo.__índice = Elemento

defina_metatabela(Artigo, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Artigo


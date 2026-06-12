local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Rodapé = {}
Rodapé.__nome = "Rodapé"
Rodapé.__índice = Elemento

defina_metatabela(Rodapé, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Rodapé


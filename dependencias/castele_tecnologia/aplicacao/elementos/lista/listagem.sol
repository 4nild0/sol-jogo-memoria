local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Listagem = {}
Listagem.__nome = "Listagem"
Listagem.__índice = Elemento

defina_metatabela(Listagem, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Listagem


local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Item = {}
Item.__nome = "Item"
Item.__índice = Elemento

defina_metatabela(Item, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Item


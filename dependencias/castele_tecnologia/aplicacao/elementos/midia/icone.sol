local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Ícone = {}
Ícone.__nome = "Ícone"
Ícone.__índice = Elemento

defina_metatabela(Ícone, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Ícone


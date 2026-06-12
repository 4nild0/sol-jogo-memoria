local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Seção = {}
Seção.__nome = "Seção"
Seção.__índice = Elemento

defina_metatabela(Seção, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Seção


local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Opção = {}
Opção.__nome = "Opção"
Opção.__índice = Elemento

defina_metatabela(Opção, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Opção


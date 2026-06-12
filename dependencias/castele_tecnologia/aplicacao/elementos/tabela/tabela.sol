local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Tabela = {}
Tabela.__nome = "Tabela"
Tabela.__índice = Elemento

defina_metatabela(Tabela, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Tabela


local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Fundamento = {}
Fundamento.__nome = "Fundamento"
Fundamento.__índice = Elemento

defina_metatabela(Fundamento, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Fundamento


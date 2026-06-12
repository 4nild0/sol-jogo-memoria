local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Principal = {}
Principal.__nome = "Principal"
Principal.__índice = Elemento

defina_metatabela(Principal, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Principal


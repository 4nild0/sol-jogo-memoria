local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Demilitador = {}
Demilitador.__nome = "Demilitador"
Demilitador.__índice = Elemento

defina_metatabela(Demilitador, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Demilitador


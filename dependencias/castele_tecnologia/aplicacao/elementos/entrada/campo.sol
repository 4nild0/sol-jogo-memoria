local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Campo = {}
Campo.__nome = "Campo"
Campo.__índice = Elemento

defina_metatabela(Campo, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Campo


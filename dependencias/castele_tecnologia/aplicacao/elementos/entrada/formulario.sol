local Elemento = importe("castele_tecnologia.aplicacao.elementos.elemento")

local Formulário = {}
Formulário.__nome = "Formulário"
Formulário.__índice = Elemento

defina_metatabela(Formulário, {
  __chame = função (ego, propriedades)
    retorne defina_metatabela(propriedades, ego)
  fim
})

retorne Formulário


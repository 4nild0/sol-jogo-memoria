local Atributo = importe("atributos.atributo")

local Classe = {}
Classe.__nome = "classe"
Classe.__índice = Atributo

defina_metatabela(Classe, {
  __chame = função(ego, propriedades)
    retorne defina_metatabela(Atributo("class", propriedades), ego)
  fim
})

retorne Classe


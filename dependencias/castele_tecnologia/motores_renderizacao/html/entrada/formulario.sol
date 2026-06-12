pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Formulário = {}
Formulário.__nome = "form"
Formulário.__índice = Elemento

defina_metatabela(Formulário, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Formulário


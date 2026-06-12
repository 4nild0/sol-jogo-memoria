local Elemento = importe("elemento")
local Cabeçalho = importe("metadado.cabecalho")
local Título = importe("metadado.titulo")
local Registro = importe("registro")

local Aplicação = {}
Aplicação.__nome = "html"
Aplicação.__índice = Elemento

defina_metatabela(Aplicação, {
    __chame = função(ego, propriedades)
        se propriedades.idioma então
            propriedades.atributos = {
                lang = propriedades.idioma
            }
        fim
        
        se propriedades.título então
            propriedades.conteúdo = {
                Cabeçalho({
                    conteúdo = Título({ conteúdo = propriedades.título })
                })
            }
        fim
        
        Registro:traduza_nó(propriedades)
        retorne defina_metatabela(propriedades, ego)
    fim
})

retorne Aplicação

local ControladorInício = importe("controladores.controlador_inicio")
local Fundamento = importe("castele_tecnologia.aplicacao.elementos.disposicao.fundamento")

retorne {
    inicio = {
        nome = "inicio",
        endereço = "inicio",
        responda = função() 
            retorne ControladorInício.índice()
        fim
    }
}

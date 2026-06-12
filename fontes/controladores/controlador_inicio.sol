local PáginaInicial = importe("visualizadores.inicial.pagina_inicial")
local Menu = importe("visualizadores.nucleo.componentes_compartilhados.menu")
local Opção = importe("visualizadores.nucleo.componentes_compartilhados.opcao")
ControladorInício = {}
ControladorInício.__índice = ControladorInício

defina_metatabela(ControladorInício, {
  __chame = função(ego)
    retorne defina_metatabela({}, ego)
  fim
})

função ControladorInício.índice()
    retorne PáginaInicial()
fim

retorne ControladorInício

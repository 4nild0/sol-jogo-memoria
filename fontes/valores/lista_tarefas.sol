ListaTarefas = {}
ListaTarefas.__índice = defina_metatabela(ListaTarefas, { __índice = Lista })

defina_metatabela(ListaTarefas, {
  __índice = Lista,
  __chame = função(ego)
    local instância = Lista()
    retorne defina_metatabela(instância, ego)
  fim
})

retorne ListaTarefas
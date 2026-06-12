Tarefa = {}
Tarefa.__índice = Tarefa

defina_metatabela(Tarefa, {
  __chame = função(ego, nome, descrição, estado)
    local estado_texto = ""
    se estado == verdadeiro  então estado_texto = "Concluído" fim
    se estado == falso       então estado_texto = "Pendente"  fim
    se estado == nulo        então estado_texto = "Pendente"  fim
    se tipo(estado) == "texto" então estado_texto = estado   fim

    retorne defina_metatabela({
      nome      = nome,
      descrição = descrição,
      estado    = estado_texto
    }, Tarefa)
  fim
})

retorne Tarefa

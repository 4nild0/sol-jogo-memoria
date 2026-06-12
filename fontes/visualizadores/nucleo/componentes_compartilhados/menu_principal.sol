MenuPrincipal = {}
MenuPrincipal.__índice = MenuPrincipal

defina_metatabela(MenuPrincipal, {
    __chame = função(ego)
        retorne defina_metatabela({
            título = "Gerenciador de Tarefas",
            listaOpções = {
                Opção({
                    descrição = "Listar Tarefas",
                    ação = função(tarefas)
                        local tarefas = banco:busque({ tabela = "tarefas" })
                        exiba("\n--- LISTA DE TAREFAS ---")

                        se tarefas == nulo ou #tarefas == 0 então
                            exiba("Nenhuma tarefa cadastrada.")
                        fim

                        se tarefas ~= nulo então
                            para índice, t em obtenha_pares_indexados(tarefas) faça
                                exiba(índice .. ". [" .. t.estado .. "] " .. t.nome .. " — " .. t.descrição)
                            fim
                        fim

                        exiba("------------------------\n")
                    fim
                }),
                Opção({
                  descrição = "Criar Tarefa",
                  ação = função()
                    exiba("\nNome da tarefa:")
                    local nome = terminal.leia()
                    exiba("Descrição:")
                    local descrição = terminal.leia()
                    banco:insira({
                      tabela = "tarefas",
                      linhas = { { nome = nome, descrição = descrição, estado = "Pendente" } }
                    })
                  fim
                }),
                Opção({
                  descrição = "Exibir Tarefa",
                  ação = função()
                    local tarefas = banco:busque({ tabela = "tarefas" })
                    exiba("\n--- LISTA DE TAREFAS ---")

                    se tarefas ~= nulo então
                      para índice, t em obtenha_pares_indexados(tarefas) faça
                        exiba(índice .. ". " .. t.nome)
                      fim
                    fim

                    exiba("Número da tarefa:")
                    local idx = converta_para_número(terminal.leia())

                    se tarefas ~= nulo então
                      local t = tarefas[idx]
                      se t então
                        exiba("\nNome: "      .. t.nome)
                        exiba("Descrição: "  .. t.descrição)
                        exiba("Estado: "     .. t.estado .. "\n")
                      fim
                      se não t então
                        exiba("Tarefa não encontrada.\n")
                      fim
                    fim
                  fim
                }),
                Opção({
                  descrição = "Editar Tarefa",
                  ação = função()
                    local tarefas = banco:busque({ tabela = "tarefas" })
                    exiba("\n--- LISTA DE TAREFAS ---")
                    se tarefas ~= nulo então
                      para índice, t em obtenha_pares_indexados(tarefas) faça
                        exiba(índice .. ". " .. t.nome)
                      fim
                    fim
                    exiba("Número da tarefa para editar:")
                    local idx = converta_para_número(terminal.leia())
                    se tarefas ~= nulo então
                      local t = tarefas[idx]
                      se t então
                        exiba("Novo nome (atual: " .. t.nome .. "):")
                        local novo_nome = terminal.leia()
                        exiba("Nova descrição (atual: " .. t.descrição .. "):")
                        local nova_descrição = terminal.leia()
                        exiba("Novo estado — 1. Pendente  2. Em andamento  3. Concluído:")
                        local escolha_estado = converta_para_número(terminal.leia())
                        local estados = { "Pendente", "Em andamento", "Concluído" }
                        local novo_estado = estados[escolha_estado] ou t.estado
                        banco:atualize({
                          tabela     = "tarefas",
                          onde       = função(linha) retorne linha.nome == t.nome fim,
                          alterações = {
                            nome      = novo_nome,
                            descrição = nova_descrição,
                            estado    = novo_estado
                          }
                        })
                      fim
                      se não t então
                        exiba("Tarefa não encontrada.\n")
                      fim
                    fim
                  fim
                }),
                Opção({
                  descrição = "Remover Tarefa",
                  ação = função()
                    local tarefas = banco:busque({ tabela = "tarefas" })
                    exiba("\n--- LISTA DE TAREFAS ---")
                    se tarefas ~= nulo então
                      para índice, t em obtenha_pares_indexados(tarefas) faça
                        exiba(índice .. ". " .. t.nome)
                      fim
                    fim
                    exiba("Número da tarefa para remover:")
                    local idx = converta_para_número(terminal.leia())
                    se tarefas ~= nulo então
                      local t = tarefas[idx]
                      se t então
                        banco:exclua_linhas({
                          tabela = "tarefas",
                          onde   = função(linha) retorne linha.nome == t.nome fim
                        })
                      fim
                      se não t então
                        exiba("Tarefa não encontrada.\n")
                      fim
                    fim
                  fim
                }),
                Opção({
                  descrição = "Sair",
                  ação = função()
                    executando = falso
                    banco:desconecte()
                    exiba("Encerrando o sistema...")
                  fim
                })
            }
        }, ego)
    fim
})

função MenuPrincipal.renderize(ego)

  exiba("\n" .. ego.título .. ":")
  
  para índice, opção em obtenha_pares_indexados(ego.listaOpções) faça
    exiba(índice .. ". " .. opção.descrição)
  fim
fim
retorne MenuPrincipal

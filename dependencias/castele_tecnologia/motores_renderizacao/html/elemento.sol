local Elemento = {}
Elemento.__nome = "elemento"
Elemento.__índice = Elemento

defina_metatabela(Elemento, {
    __chame = função(ego, propriedades)
        local propriedades = propriedades ou {}
        
        retorne defina_metatabela({
            autocontida = propriedades.autocontida ou falso,
            atributos = propriedades.atributos ou {},
            conteúdo = propriedades.conteúdo ou {}
        }, ego)
    fim
})

função Elemento:limpe_html(texto)
    texto = converta_para_texto(texto ou "")

--    texto = texto:substitua_globalmente("&", "&amp;")
--    texto = texto:substitua_globalmente("<", "&lt;")
--    texto = texto:substitua_globalmente(">", "&gt;")
--    texto = texto:substitua_globalmente("\"", "&quot;")
--    texto = texto:substitua_globalmente("'", "&#39;")

    retorne texto
fim

função Elemento:valide_etiqueta(nome)
    retorne nome:encontre("^[%a][%w:-]*$")
fim

função Elemento:valide_atributo(nome)
    retorne nome:encontre("^[%a_:][%w_:%-]*$")
fim

função Elemento:renderize_nó(nó, partes)

    se nó == nulo então
        retorne
    fim

    local tipo_nó = obtenha_tipo(nó)

    se tipo_nó == "texto" ou
       tipo_nó == "número" ou
       tipo_nó == "lógico"
    então

        tabela.insira(
            partes,
            Elemento:limpe_html(nó)
        )

        retorne
    fim

    local metatabela = obtenha_metatabela(nó)

    se metatabela e metatabela.__nome então

        local nome = metatabela.__nome

        se não Elemento:valide_etiqueta(nome) então
            erro(
                "Nome de etiqueta inválido: "
                .. converta_para_texto(nome)
            )
        fim

        tabela.insira(partes, "<")
        tabela.insira(partes, nome)

        local meta_atributos = obtenha_metatabela(nó.atributos)


        se meta_atributos e meta_atributos.__nome == "lista_atributos" então
            tabela.insira(partes, nó.atributos:renderize())
        fim
        
        se não meta_atributos então
            para chave, valor em obtenha_pares(nó.atributos ou {}) faça

                se Elemento:valide_atributo(chave) então

                    tabela.insira(partes, " ")
                    tabela.insira(partes, chave)
                    tabela.insira(partes, "=\"")

                    tabela.insira(
                        partes,
                        Elemento:limpe_html(valor)
                    )

                    tabela.insira(partes, "\"")

                fim

            fim
        fim


        se nó.autocontida então
            tabela.insira(partes, " />")
            retorne
        fim

        tabela.insira(partes, ">")

        Elemento:renderize_nó(
            nó.conteúdo,
            partes
        )

        tabela.insira(partes, "</")
        tabela.insira(partes, nome)
        tabela.insira(partes, ">")

        retorne
    fim

    para _, filho em obtenha_pares(nó) faça
        Elemento:renderize_nó(
            filho,
            partes
        )
    fim

fim

função Elemento:renderize()
    se obtenha_metatabela(ego).__nome == nulo então
        lance_erro("Você deve colocar o nome da tag em '__nome'")
    fim
        
    local partes = {}

    se obtenha_metatabela(ego).__nome == "html" então
        tabela.insira(partes, "<!DOCTYPE html>")
    fim

    Elemento:renderize_nó(
        ego,
        partes
    )

    retorne tabela.concatene(partes)
fim

função Elemento:compile(diretório)
    local Registro = importe("castele_tecnologia.motores_renderizacao.html.registro")

    para chave, valor em obtenha_pares(ego.roteador.rotas) faça
        local árvore_da_rota = valor.responda()

        Registro:traduza_nó(árvore_da_rota)

        ego.conteúdo = { ego.conteúdo, árvore_da_rota }
        
        local html_completo = ego:renderize()

        local arquivo = terminal.abra(diretório .. chave .. ".html", "w")

        arquivo:escreva(html_completo)
        arquivo:despeje()
        arquivo:feche()
    fim
fim

retorne Elemento

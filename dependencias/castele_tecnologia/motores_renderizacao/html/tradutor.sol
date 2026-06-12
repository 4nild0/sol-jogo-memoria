local Tradutor = {}

Tradutor.mapa = {}

função Tradutor:registre(nome_abstrato, classe_html)
    Tradutor.mapa[nome_abstrato] = classe_html
fim

função Tradutor:traduza_nó(nó)
    se obtenha_tipo(nó) ~= "tabela" então retorne nó fim

    local metatabela_atual = obtenha_metatabela(nó)
    
    se metatabela_atual e Tradutor.mapa[metatabela_atual] então
        defina_metatabela(nó, Tradutor.mapa[metatabela_atual])
    fim

    para chave, valor em obtenha_pares(nó) faça
        se obtenha_tipo(valor) == "tabela" então
            Tradutor:traduza_nó(valor)
        fim
    fim

    retorne nó
fim

retorne Tradutor

local Fundamento   = importe("castele_tecnologia.aplicacao.elementos.disposicao.fundamento")
local Navegação    = importe("castele_tecnologia.aplicacao.elementos.disposicao.navegacao")
local Cabeçalho    = importe("castele_tecnologia.aplicacao.elementos.disposicao.cabecalho")
local Principal    = importe("castele_tecnologia.aplicacao.elementos.disposicao.principal")
local Rodapé       = importe("castele_tecnologia.aplicacao.elementos.disposicao.rodape")
local Seção        = importe("castele_tecnologia.aplicacao.elementos.disposicao.secao")
local Título       = importe("castele_tecnologia.aplicacao.elementos.tipografia.titulo")
local Subtítulo    = importe("castele_tecnologia.aplicacao.elementos.tipografia.subtitulo")
local Parágrafo    = importe("castele_tecnologia.aplicacao.elementos.tipografia.paragrafo")
local Texto        = importe("castele_tecnologia.aplicacao.elementos.tipografia.texto")
local Robusto      = importe("castele_tecnologia.aplicacao.elementos.tipografia.robusto")
local Botão        = importe("castele_tecnologia.aplicacao.elementos.acao.botao")
local Direcionador = importe("castele_tecnologia.aplicacao.elementos.acao.direcionador")
local Estilo       = importe("castele_tecnologia.aplicacao.elementos.metadado.estilo")
local Roteiro      = importe("castele_tecnologia.aplicacao.elementos.metadado.roteiro")

local PáginaInicial = {}
PáginaInicial.__nome = "PáginaInicial"
PáginaInicial.__índice = PáginaInicial

defina_metatabela(PáginaInicial, {
  __chame = função (ego)

    local arquivo_javascript = terminal.abra("C:/Desenvolvimento/castele-tecnologia-tarefas/fontes/visualizadores/inicial/teste.js", "r")
    
    conteúdo_javascript = arquivo_javascript:leia("*a")
    
    arquivo_javascript:despeje()
    arquivo_javascript:feche()
    
    retorne Fundamento({
      conteúdo = {

        Estilo({
          conteúdo = [[
            body { font-family: sans-serif; background: #0f172a; color: #e2e8f0; margin: 0; }
            nav { background: #1e293b; padding: 0.75rem 1.5rem; border-bottom: 1px solid #334155; }
            nav a { color: #7c3aed; text-decoration: none; font-weight: 600; }
            header { background: #1e1b4b; padding: 2rem 1.5rem; text-align: center; border-bottom: 2px solid #4c1d95; }
            header h1 { margin: 0; color: #c4b5fd; }
            main { max-width: 640px; margin: 2rem auto; padding: 0 1rem; }
            main h2 { text-align: center; color: #a78bfa; }
            footer { text-align: center; padding: 1.5rem; color: #475569; font-size: 0.85rem; border-top: 1px solid #1e293b; margin-top: 2rem; }
            #painel-status { display: flex; justify-content: center; gap: 2.5rem; margin: 1rem 0 1.5rem; text-align: center; }
            #painel-status strong { display: block; font-size: 1.6rem; color: #c4b5fd; }
            #painel-status span { font-size: 0.75rem; color: #94a3b8; text-transform: uppercase; letter-spacing: 0.08em; }
            #mensagem { text-align: center; color: #94a3b8; min-height: 1.5rem; margin-bottom: 1rem; }
            #mensagem.vitoria { color: #4ade80; font-size: 1.1rem; font-weight: 700; }
            #grade-cartas { display: grid; grid-template-columns: repeat(4, 1fr); gap: 12px; max-width: 480px; margin: 0 auto 1.5rem; }
            .carta { aspect-ratio: 1; border-radius: 12px; cursor: pointer; perspective: 600px; }
            .carta-interior { width: 100%; height: 100%; transform-style: preserve-3d; transition: transform 0.4s ease; position: relative; }
            .carta.virada .carta-interior, .carta.encontrada .carta-interior { transform: rotateY(180deg); }
            .carta-frente, .carta-verso { position: absolute; inset: 0; border-radius: 12px; backface-visibility: hidden; display: flex; align-items: center; justify-content: center; font-size: 2rem; }
            .carta-frente { background: #1e293b; border: 2px solid #334155; color: #7c3aed; font-weight: 700; font-size: 1.4rem; }
            .carta-verso { background: #2e1065; border: 2px solid #7c3aed; transform: rotateY(180deg); }
            .carta.encontrada .carta-verso { background: #14532d; border-color: #16a34a; }
            .carta:hover:not(.virada):not(.encontrada) .carta-frente { background: #293548; border-color: #7c3aed; }
            #area-botoes { display: flex; justify-content: center; margin: 1rem 0; }
            button { background: #4c1d95; color: #ede9fe; border: none; padding: 0.6rem 1.4rem; border-radius: 8px; font-size: 0.95rem; font-weight: 600; cursor: pointer; }
            button:hover { background: #5b21b6; }
          ]]
        }),

        Navegação({
          conteúdo = {
            Direcionador({
              atributos = {
                href = "/"
              },
              conteúdo = "Início"
            })
          }
        }),

        Cabeçalho({
          conteúdo = {
            Título({ conteúdo = "Castele Tecnologia" })
          }
        }),

        Principal({
          conteúdo = {
            Subtítulo({ conteúdo = "Jogo da Memória" }),

            Seção({
              atributos = { id = "painel-status" },
              conteúdo = {
                Seção({
                  conteúdo = {
                    Robusto({ atributos = { id = "stat-tentativas" }, conteúdo = "0" }),
                    Texto({ conteúdo = "Tentativas" })
                  }
                }),
                Seção({
                  conteúdo = {
                    Robusto({ atributos = { id = "stat-pares" }, conteúdo = "0/8" }),
                    Texto({ conteúdo = "Pares" })
                  }
                }),
                Seção({
                  conteúdo = {
                    Robusto({ atributos = { id = "stat-tempo" }, conteúdo = "0s" }),
                    Texto({ conteúdo = "Tempo" })
                  }
                })
              }
            }),

            Parágrafo({ atributos = { id = "mensagem" }, conteúdo = "Encontre todos os pares!" }),

            Seção({
              atributos = { id = "grade-cartas" },
              conteúdo = {}
            }),

            Seção({
              atributos = { id = "area-botoes" },
              conteúdo = {
                Botão({
                  atributos = {
                    onClick = [[ iniciarJogo() ]]
                  },
                  conteúdo = "Novo Jogo"
                })
              }
            })
          }
        }),

        Rodapé({ conteúdo = "&copy; Carneiro Tecnologia" }),

        Roteiro({ conteúdo = conteúdo_javascript })

      }
    })
  fim
})

retorne PáginaInicial


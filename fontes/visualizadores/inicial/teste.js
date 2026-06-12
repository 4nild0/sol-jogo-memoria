    const EMOJIS = ['🧠','🚀','🌙','⚡','🎯','🔮','🌊','💎'];

    let baralho = [];
    let viradas = [];
    let bloqueado = false;
    let tentativas = 0;
    let pares = 0;
    let tempo = 0;
    let intervaloTempo = null;

    function embaralhar(arr) {
      for (let i = arr.length - 1; i > 0; i--) {
        const j = Math.floor(Math.random() * (i + 1));
        [arr[i], arr[j]] = [arr[j], arr[i]];
      }
      return arr;
    }

    function iniciarJogo() {
      clearInterval(intervaloTempo);
      baralho = embaralhar([...EMOJIS, ...EMOJIS]);
      viradas = [];
      bloqueado = false;
      tentativas = 0;
      pares = 0;
      tempo = 0;

      atualizarStatus();
      document.getElementById('mensagem').className = '';
      document.getElementById('mensagem').textContent = 'Encontre todos os pares!';

      const grade = document.getElementById('grade-cartas');
      grade.innerHTML = '';

      baralho.forEach((emoji, idx) => {
        const carta = document.createElement('div');
        carta.className = 'carta';
        carta.dataset.indice = idx;
        carta.dataset.emoji = emoji;
        carta.innerHTML = `
          <div class="carta-interior">
            <div class="carta-frente">?</div>
            <div class="carta-verso">${emoji}</div>
          </div>
        `;
        carta.addEventListener('click', () => clicarCarta(carta));
        grade.appendChild(carta);
      });

      intervaloTempo = setInterval(() => {
        tempo++;
        document.getElementById('stat-tempo').textContent = tempo + 's';
      }, 1000);
    }

    function clicarCarta(carta) {
      if (
        bloqueado ||
        carta.classList.contains('virada') ||
        carta.classList.contains('encontrada')
      ) return;

      carta.classList.add('virada');
      viradas.push(carta);

      if (viradas.length === 2) {
        bloqueado = true;
        tentativas++;
        atualizarStatus();
        verificarPar();
      }
    }

    function verificarPar() {
      const [a, b] = viradas;

      if (a.dataset.emoji === b.dataset.emoji) {
        a.classList.add('encontrada');
        b.classList.add('encontrada');
        a.classList.remove('virada');
        b.classList.remove('virada');
        pares++;
        viradas = [];
        bloqueado = false;
        atualizarStatus();

        if (pares === EMOJIS.length) {
          clearInterval(intervaloTempo);
          const msg = document.getElementById('mensagem');
          msg.className = 'vitoria';
          msg.textContent = `🎉 Parabéns! ${tentativas} tentativas em ${tempo}s!`;
        }
      } else {
        setTimeout(() => {
          a.classList.remove('virada');
          b.classList.remove('virada');
          viradas = [];
          bloqueado = false;
        }, 900);
      }
    }

    function atualizarStatus() {
      document.getElementById('stat-tentativas').textContent = tentativas;
      document.getElementById('stat-pares').textContent = pares + '/' + EMOJIS.length;
    }

    window.addEventListener('DOMContentLoaded', iniciarJogo);
    

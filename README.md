# Painel de Bordo

Painel para deixar o celular no suporte, ao lado do notebook, enquanto você trabalha.
Mostra de relance o relógio, o expediente (com almoço e saída prevista), um ciclo de foco,
lembretes de pausa ativa e de água, a lista de tarefas e o histórico dos dias anteriores.

## Como usar
- **No navegador / iPhone:** abra o link do GitHub Pages deste repositório. No Safari, toque em
  *Compartilhar → Adicionar à Tela de Início* para usar como app em tela cheia. Funciona sem internet depois da primeira vez.
- **Android:** instale o `PainelDeBordo.apk` (gerado por `android/build.sh`), ou use o link como acima.

Os dados (tarefas, copos, ciclos, histórico) ficam salvos só no aparelho de cada pessoa, sem login.
Para levar para outro aparelho, use **Histórico → Backup**: gera um texto para copiar e colar no outro.

## Estrutura
| Arquivo | O que é |
|---|---|
| `index.html` | O painel inteiro (HTML, CSS e JavaScript num arquivo só) |
| `manifest.webmanifest`, `sw.js`, `icons/` | Deixam o site instalável e funcionando offline |
| `fonts/` | Fontes Inter e Space Grotesk embutidas |
| `android/` | Código do app Android, que mostra o `index.html` em tela cheia e com a tela sempre acesa |

## Atualizar
1. Edite o `index.html`.
2. Em `sw.js`, aumente a versão em `CACHE` (ex.: `painel-v2`) para os aparelhos baixarem a nova versão.
3. Para o Android, aumente `versionCode` em `android/src/AndroidManifest.xml` e rode
   `KS_PASS=... ./android/build.sh` com a chave `painel.jks` na pasta `android/`.
   A chave fica fora do GitHub; sem ela, o app não instala por cima da versão anterior.

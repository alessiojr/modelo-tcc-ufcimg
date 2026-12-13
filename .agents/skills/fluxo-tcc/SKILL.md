---
name: fluxo-tcc
description: Orienta a transição e as diferenças entre TCC 1 (\usarModoTCCum), TCC 2 (\usarModoTCCdois), Versão Final (\usarModoFinal) e a geração da Ata de TCC 1.
---

# Fluxo e Diferenças entre Versões do TCC

Use esta skill quando o aluno ou orientador pedir ajuda sobre o que escrever no **TCC 1**, como migrar para o **TCC 2**, como preparar a **Versão Final** ou como gerar a **Ata de TCC 1**.

## O que muda em cada modo (`dados.tex`)

1. **`\usarModoTCCum` (TCC 1 — Proposta):**
   - Inclui: Capa, Folha de Rosto, Termo de Uso de IA, Resumo/Abstract, Listas, Sumário, Capítulos 1–4, **Capítulo Cronograma** (`2-textual/cronograma.tex`), Referências, Apêndices e Anexos.
   - Omite: Capítulos 5–7, Dedicatória/Agradecimentos/Epígrafe, Folha de Aprovação e Ficha Catalográfica.
   - Foco do conteúdo: delimitar `QP` e `O1`–`O4` (Introdução), base teórica, comparativo de trabalhos relacionados, metodologia prevista e cronograma realista.
2. **`\usarModoTCCdois` (TCC 2 — Banca):**
   - Inclui: Dedicatória/Agradecimentos/Epígrafe e Capítulos 1–7 completos (com retorno explícito à `QP` e `O1`–`O4` na Conclusão).
   - Omite: Capítulo Cronograma, Folha de Aprovação e Ficha Catalográfica.
   - Mantém visíveis `\notaorientador{...}` e `\atencao{...}`.
3. **`\usarModoFinal` (Versão Final — Biblioteca):**
   - Tudo de TCC 2 + **Ficha Catalográfica** (`1-pre-textual/ficha-catalografica.pdf` ou modelo) + **Folha de Aprovação** (`1-pre-textual/folha-aprovacao.pdf` ou modelo editável).
   - Oculta automaticamente todas as notas de revisão (`\notaorientador` e `\atencao`).

## Ata de Defesa de TCC 1

- **Avulsa:** `./compile.sh --ata-tcc1` (gera `out/ata-tcc1.pdf` com título, autor, orientador, `\bancaum`, `\coordenador`, `\localdataata`, `\dataata` e `\resultadoata` de `dados.tex`).
- **Embutida na proposta:** descomentar `\incluirAtaTCCum` em `dados.tex` (usa `1-pre-textual/ata-tcc1.pdf` se existir, ou renderiza `1-pre-textual/ata-tcc1-conteudo.tex`).

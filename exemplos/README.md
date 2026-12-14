# Exemplos Gerados (Ordem Cronológica do TCC)

Esta pasta reúne os PDFs de demonstração na ordem em que são construídos ao longo do Trabalho de Conclusão de Curso na UFCIMG Campus Timóteo:

1. **`01-reunioes.pdf`** — **Caderno de Atas de Reunião e Devolutivas**  
   Gerado a partir de `4-reunioes/caderno-reunioes.tex` via `./compile.sh --reunioes` (ou `make reunioes`). Registra as conversas, decisões, devolutivas do orientador e próximos passos ao longo de todo o projeto.

2. **`02-exemplo-tcc1.pdf`** — **Proposta de TCC 1**  
   Gerado com `\usarModoTCCum` em `dados.tex` + `./compile.sh`. Contém Capa, Folha de Rosto, Termo de Uso de IA, Resumo/Abstract, Listas, Sumário, Capítulos 1 a 4 (`QP`, `O1`–`O4`, Referencial, Trabalhos Relacionados, Metodologia), **Cronograma** para o TCC 2, Referências, Apêndice e Anexos (sem Folha de Aprovação nem Ficha Catalográfica).

3. **`03-ata-tcc1.pdf`** — **Ata de Defesa de TCC 1**  
   Gerada de forma avulsa via `./compile.sh --ata-tcc1` (ou `make ata-tcc1`) a partir de `1-pre-textual/ata-tcc1.tex`, lendo automaticamente título, discente, orientador, banca, coordenador e data de `dados.tex`. Também pode ser embutida na proposta com `\incluirAtaTCCum`.

4. **`04-exemplo-tcc2.pdf`** — **Monografia de TCC 2 (Versão para Banca)**  
   Gerada com `\usarModoTCCdois` em `dados.tex` + `./compile.sh`. Inclui Dedicatória, Agradecimentos, Epígrafe e os Capítulos 1 a 7 completos (Desenvolvimento, Resultados e Conclusão retomando `QP` e `O1`–`O4`), mantendo visíveis notas de revisão (`\notaorientador`, `\atencao`) e ainda sem Folha de Aprovação nem Ficha Catalográfica.

5. **`05-folha-aprovacao.pdf`** — **Folha de Aprovação (para assinatura da banca)**  
   Página gerada automaticamente no modo final com os nomes definidos em `dados.tex` (Orientador, Coorientador se houver, Banca 1 e Banca 2) para impressão/assinatura na defesa do TCC 2. Após assinada, deve ser salva em `1-pre-textual/folha-aprovacao.pdf`.

6. **`06-exemplo-final.pdf`** — **Versão Final (Pós-defesa / Biblioteca)**  
   Gerada com `\usarModoFinal` em `dados.tex` + `./compile.sh`. Inclui a **Ficha Catalográfica** (`1-pre-textual/ficha-catalografica.pdf` ou modelo padrão) e a **Folha de Aprovação** assinada (`1-pre-textual/folha-aprovacao.pdf`), ocultando automaticamente todas as notas de revisão (`\notaorientador` e `\atencao`).

7. **`07-ata-tcc2.pdf`** — **Ata de Defesa Pública de TCC 2**  
   Gerada de forma avulsa via `./compile.sh --ata-tcc2` (ou `make ata-tcc2`) a partir de `1-pre-textual/ata-tcc2.tex`, lendo automaticamente título, discente, matrícula, orientador, banca, notas, média final, observações e data de `dados.tex`.

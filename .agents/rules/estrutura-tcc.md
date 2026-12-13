# Regra de Organização do TCC (CEFET-MG Timóteo v2)

Ao trabalhar neste repositório:

1. **Nunca edite `monografia.tex` para mudar título, autor, banca ou modo (`\usarModoTCCum` / `\usarModoTCCdois` / `\usarModoFinal`)** — todas essas configurações ficam em `dados.tex` (consulte a skill `fluxo-tcc` para detalhes do que muda em cada estágio).
2. **Mantenha os capítulos separados por responsabilidade** em `2-textual/` (`1-introducao.tex` a `7-conclusao.tex`, além de `cronograma.tex` para TCC 1).
3. **Use os ambientes padronizados** de `pacotes/ufcimg-estilos.sty` (`TccFigure`, `TccTable`, `TccLongTable`, `TccListing`, `TccEquation`) para garantir conformidade com a ABNT e geração correta das listas automáticas.
4. **Notas de revisão:** comentários do orientador ou pendências temporárias devem usar `\notaorientador{...}` ou `\atencao{...}` para serem ocultados automaticamente quando `\usarVersaoFinal` estiver ativo.
5. **Atas de orientação (`4-reunioes/`):** cada reunião deve gerar um arquivo datado `AAAA-MM-DD-assunto.tex` baseado em `4-reunioes/modelo-ata-reuniao.tex` e ser incluída em `4-reunioes/caderno-reunioes.tex`.
6. **Validação obrigatória:** após editar `.tex` ou `.bib`, rode `./compile.sh` (e `./compile.sh --reunioes` se alterou atas) e confirme ausência de referências indefinidas no log em `out/`.

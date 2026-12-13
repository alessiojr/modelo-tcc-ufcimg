# Contribuindo com o Modelo de TCC (UFCIMG)

Contribuições de alunos, professores e orientadores são bem-vindas!

## Como contribuir

1. Faça um *fork* do repositório e crie uma branch descritiva (`fix/norma-tabela` ou `feat/novo-exemplo`).
2. Realize as alterações mantendo a compatibilidade com os três modos em `dados.tex` (`\usarModoTCCum`, `\usarModoTCCdois`, `\usarModoFinal`).
3. Teste todas as compilações antes de abrir o Pull Request:
   ```bash
   ./compile.sh
   ./compile.sh --ata-tcc1
   ./compile.sh --reunioes
   ```
4. Confirme que não há referências indefinidas ou erros em `out/*.log`.
5. Abra um Pull Request descrevendo claramente o problema resolvido ou a melhoria adicionada.

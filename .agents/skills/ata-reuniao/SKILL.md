---
name: ata-reuniao
description: Cria e compila uma nova ata de reunião de orientação e devolutiva na pasta 4-reunioes/ a partir de notas ou transcrição de conversa com o aluno.
---

# Registrar Ata de Reunião e Devolutiva

Use esta skill quando o usuário pedir para registrar uma reunião de orientação, resumo de conversa ou devolutiva para o aluno.

## Passos

1. Leia `4-reunioes/modelo-ata-reuniao.tex` e `4-reunioes/caderno-reunioes.tex`.
2. Crie um novo arquivo em `4-reunioes/AAAA-MM-DD-assunto-curto.tex` (usando a data da reunião no formato `AAAA-MM-DD` no nome do arquivo e `DD/MM/AAAA` no ambiente `ataReuniao`).
3. Estruture o conteúdo usando os ambientes de `pacotes/ufcimg-reunioes.sty`:
   - `\begin{ataReuniao}{DD/MM/AAAA}{Assunto}{Orientador(a) e Discente}`
   - Pauta e Contextualização
   - Principais Definições e Decisões
   - `\begin{devolutiva}[Devolutiva do(a) Orientador(a)] ... \end{devolutiva}`
   - `\begin{proximosPassos}` com `\tarefa{Responsável}{Prazo}{Descrição}`
4. Adicione `\input{4-reunioes/AAAA-MM-DD-assunto-curto}` em `4-reunioes/caderno-reunioes.tex` em ordem cronológica.
5. Execute `./compile.sh --reunioes` e verifique se `out/reunioes.pdf` foi gerado sem erros.

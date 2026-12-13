# Modelo de TCC / Monografia — UFCIMG Campus Timóteo (v2)

Template LaTeX (`abnTeX2`) atualizado para a UFCIMG Campus Timóteo, incorporando melhorias estruturais, correções de formatação e boas práticas consolidadas dos TCCs anteriores do curso.

## Principais Melhorias (v2)

- **Estrutura modular limpa:** separação clara entre `dados.tex` (metadados), `1-pre-textual/`, `2-textual/`, `3-pos-textual/`, `pacotes/` e `figuras/`.
- **Correção no estilo institucional (`pacotes/abntex2-ufcimg-timoteo.sty`):** ajuste do tamanho de fonte do coorientador na folha de rosto e macros de revisão (`\notaorientador{...}` e `\atencao{...}`).
- **Componentes ABNT prontos (`pacotes/ufcimg-estilos.sty`):**
  - `TccFigure` — figuras centralizadas com legenda superior e `\fonte{...}` automático.
  - `TccTable` / `TccLongTable` — tabelas no padrão `booktabs` + `tabularx` com `\fonte{...}`.
  - `TccListing` — blocos de código-fonte com suporte completo a acentos UTF-8 em português e geração automática da *Lista de listagens*.
  - `TccEquation` — equações com espaçamento padronizado.
- **Compilação isolada em `out/`:** `./compile.sh` ou `make` geram `out/monografia.pdf` sem sujar a raiz com arquivos `.aux`/`.log`.
- **Compatível com Overleaf:** inclui `latexmkrc` configurado para resolver `pacotes/` automaticamente.

## Estrutura de Pastas

```text
modelo-tcc-ufcimg/
├── monografia.tex            # Arquivo principal (orquestrador)
├── dados.tex                 # Título, autor, orientador, curso e ano
├── referencias.bib           # Base bibliográfica BibTeX
├── compile.sh                # Script de compilação (gera out/monografia.pdf)
├── Makefile                  # Atalhos: make, make watch, make clean, make wordcount
├── latexmkrc                 # Suporte a latexmk / Overleaf
├── pacotes/
│   ├── abntex2-ufcimg-timoteo.sty
│   ├── ufcimg-estilos.sty
│   └── ufcimg-reunioes.sty
├── 1-pre-textual/            # Ficha catalográfica, aprovação, resumo, abstract, siglas...
├── 2-textual/                # Capítulos (1-introducao.tex ... 7-conclusao.tex)
├── 3-pos-textual/            # Apêndices e anexos
├── 4-reunioes/               # Atas de reunião e devolutivas
├── exemplos/                 # PDFs de demonstração (TCC 1, TCC 2, Final, Ata e Reuniões)
└── figuras/                  # Imagens do trabalho (.png, .jpg, .pdf)
```

## Modos do Trabalho (em `dados.tex`)

O aluno configura o documento escolhendo um único comando no topo de `dados.tex`. Como o projeto começa no **TCC 1** e evolui no mesmo repositório até a **Versão Final**, a tabela abaixo resume exatamente o que muda em cada estágio:

| Elemento / Comportamento | `\usarModoTCCum` (TCC 1 — Proposta) | `\usarModoTCCdois` (TCC 2 — Banca) | `\usarModoFinal` (Versão Final) |
| :--- | :---: | :---: | :---: |
| **Preâmbulo institucional** | Proposta de TCC I | Monografia de TCC | Monografia de TCC |
| **Capítulos 1 a 4** (Introdução a Metodologia) | Sim | Sim | Sim |
| **Capítulo Cronograma** (`2-textual/cronograma.tex`) | Sim | Não | Não |
| **Capítulos 5 a 7** (Desenvolvimento, Resultados, Conclusão) | Não | Sim | Sim |
| **Dedicatória, Agradecimentos e Epígrafe** | Não | Sim | Sim |
| **Termo de Uso de IA** (`1-pre-textual/termo-ia.tex`) | Sim | Sim | Sim |
| **Apêndices e Anexos** | Sim | Sim | Sim |
| **Notas de revisão** (`\notaorientador`, `\atencao`) | Visíveis | Visíveis | **Ocultas** |
| **Folha de Aprovação** | Não | Não | **Sim** (PDF ou editável) |
| **Ficha Catalográfica** | Não | Não | **Sim** (PDF ou modelo) |
| **Ata de Defesa de TCC 1** | Avulsa (`--ata-tcc1`) ou `\incluirAtaTCCum` | — | — |

### Fluxo recomendado do TCC 1 até a Versão Final

1. **Início (TCC 1):** deixe `\usarModoTCCum` ativo em `dados.tex`. Foque nos Capítulos 1 a 4 (`QP`, `O1`–`O4`, referencial, trabalhos relacionados, metodologia) e no **Cronograma** para o próximo semestre.
2. **Defesa de TCC 1 (Ata):** gere a ata avulsa com `./compile.sh --ata-tcc1` (ou `make ata-tcc1` → `out/ata-tcc1.pdf`), que lê automaticamente os dados de `dados.tex` (incluindo `\coordenador` e `\bancaum`). Se desejar embutir a ata ou seu PDF assinado na própria proposta, descomente `\incluirAtaTCCum` em `dados.tex`.
3. **Desenvolvimento (TCC 2):** troque apenas para `\usarModoTCCdois` em `dados.tex` e passe a redigir os Capítulos 5 a 7, mantendo o mesmo texto-base, figuras e `referencias.bib`.
4. **Entrega pós-defesa (Versão Final):** salve `1-pre-textual/folha-aprovacao.pdf` (assinada pela banca) e `1-pre-textual/ficha-catalografica.pdf` (emitida pela biblioteca) e ative `\usarModoFinal` em `dados.tex`. Todas as notas `\notaorientador` e `\atencao` serão ocultadas automaticamente.

- **Atas de Reunião e Devolutivas (`4-reunioes/`):**
  - Estilo dedicado em `pacotes/ufcimg-reunioes.sty` com ambientes `ataReuniao`, `devolutiva`, `proximosPassos` e `\tarefa{Responsável}{Prazo}{Descrição}`.
  - Copie `4-reunioes/modelo-ata-reuniao.tex` para `4-reunioes/AAAA-MM-DD-assunto.tex`, adicione o `\input{...}` em `4-reunioes/caderno-reunioes.tex` e compile com `./compile.sh --reunioes` ou `make reunioes` (gera `out/reunioes.pdf`).

## Como Usar

1. Edite `dados.tex` com seu nome, título, orientador, data e preâmbulo (TCC 1 ou TCC 2).
2. Preencha os arquivos em `1-pre-textual/`, `2-textual/` e `referencias.bib`.
3. Compile localmente:
   ```bash
   ./compile.sh        # ou: make
   ```
   O PDF será gerado em `out/monografia.pdf`.

## Checklist antes da entrega final

- [ ] Remover ou resolver todos os `\notaorientador{...}` e `\atencao{...}`.
- [ ] Substituir `1-pre-textual/folha-aprovacao.tex` pelo PDF assinado pela banca (`\includepdf{...}`).
- [ ] Inserir a ficha catalográfica fornecida pela biblioteca (`1-pre-textual/ficha-catalografica.tex`).
- [ ] Verificar se todas as figuras, tabelas e listagens possuem fonte e referência no texto.
- [ ] Conferir se não há citações ou referências indefinidas no log de compilação.

## Créditos e Repositório

- **Organização e Curadoria:** Prof. Aléssio Miranda Júnior ([alessiojr.com](https://alessiojr.com))
- **Repositório Oficial:** [https://github.com/alessiojr/modelo-tcc-ufcimg](https://github.com/alessiojr/modelo-tcc-ufcimg)

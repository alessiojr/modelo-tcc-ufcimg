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
└── figuras/                  # Imagens do trabalho (.png, .jpg, .pdf)
```

## Modos do Trabalho (em `dados.tex`)

O aluno configura o documento escolhendo um único comando no topo de `dados.tex`:

- `\usarModoTCCum` — **TCC 1 (Proposta)**: ajusta o preâmbulo para proposta de pesquisa, inclui o capítulo `2-textual/cronograma.tex` e omite Ficha Catalográfica, Folha de Aprovação e os capítulos finais (`5-desenvolvimento`, `6-resultados`, `7-conclusao`).
- `\usarModoTCCdois` — **TCC 2 (Versão para Banca)**: monografia completa com todos os capítulos, mantendo visíveis as notas de revisão (`\notaorientador{...}` e `\atencao{...}`), sem Ficha Catalográfica e sem Folha de Aprovação.
- `\usarModoFinal` — **Versão Final (Pós-defesa / Biblioteca)**: monografia completa com **Ficha Catalográfica** (`1-pre-textual/ficha-catalografica.pdf`) e **Folha de Aprovação** (`1-pre-textual/folha-aprovacao.pdf` ou modelo editável), ocultando automaticamente todas as notas de revisão (`\notaorientador` e `\atencao` em vermelho).
- **Ata de Defesa de TCC 1:**
  - Avulsa (para impressão/assinatura): execute `./compile.sh --ata-tcc1` ou `make ata-tcc1` (gera `out/ata-tcc1.pdf` usando os dados de `dados.tex`).
  - Embutida na proposta: descomente `\incluirAtaTCCum` em `dados.tex`.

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

# AGENTS.md — Modelo de TCC UFCIMG Campus Timóteo (v2)

Instruções gerais para agentes de IA que auxiliam na escrita, revisão, compilação e organização deste repositório de TCC (`abnTeX2` / ABNT NBR 14724).

## Estrutura de Pastas

```text
.
├── monografia.tex            # Orquestrador principal (não editar capítulos aqui)
├── dados.tex                 # Configuração central: modo, estágio, metadados, banca e ata
├── referencias.bib           # Base bibliográfica BibTeX (padrão abntex2-alf)
├── compile.sh                # Script principal de compilação (saída isolada em out/)
├── Makefile                  # Atalhos: make, make ata-tcc1, make reunioes, make watch, make clean
├── latexmkrc                 # Compatibilidade com latexmk e Overleaf
├── pacotes/
│   ├── abntex2-ufcimg-timoteo.sty  # Capa, folha de rosto, modos TCC1/TCC2/Final, macros de revisão
│   ├── ufcimg-estilos.sty           # Componentes ABNT (TccFigure, TccTable, TccListing, TccEquation)
│   └── ufcimg-reunioes.sty          # Estilo para atas de reunião e devolutivas
├── 1-pre-textual/            # Capa/rosto, aprovação, ficha, ata TCC1, termo de IA, resumo, siglas
├── 2-textual/                # Capítulos (1-introducao.tex ... 7-conclusao.tex + cronograma.tex)
├── 3-pos-textual/            # Apêndices e anexos
├── 4-reunioes/               # Caderno de atas de orientação e devolutivas por data
├── exemplos/                 # PDFs de demonstração (TCC 1, TCC 2, Versão Final, Ata e Reuniões)
├── figuras/                  # Imagens do trabalho (.png, .jpg, .pdf)
└── out/                      # PDFs gerados e arquivos auxiliares (.aux, .log, .bbl)
```

## Configuração Central (`dados.tex`)

Sempre leia `dados.tex` antes de alterar metadados ou estrutura:
- **Modo do trabalho:**
  - `\usarModoTCCum`: Proposta de TCC 1 (inclui `2-textual/cronograma.tex`, omite capítulos 5–7, folha de aprovação e ficha catalográfica).
  - `\usarModoTCCdois`: Monografia de TCC 2 para avaliação da banca (capítulos 1–7, exibe `\notaorientador{...}` e `\atencao{...}`, sem folha de aprovação e sem ficha catalográfica).
  - `\usarModoFinal`: Versão final pós-defesa para biblioteca (inclui Ficha Catalográfica e Folha de Aprovação, oculta comentários de revisão).
- **Ata de TCC 1 na proposta:** `\incluirAtaTCCum` (opcional).
- **Papéis configuráveis (opcionais quando `{}`):** `\orientador`, `\coorientador`, `\bancaum`, `\bancadois`, `\coordenador`.

## Comandos de Compilação

Execute sempre a partir da raiz do projeto:
- Monografia / Proposta: `./compile.sh` (ou `make`) → `out/monografia.pdf`
- Ata de Defesa de TCC 1 (avulsa): `./compile.sh --ata-tcc1` (ou `make ata-tcc1`) → `out/ata-tcc1.pdf`
- Ata de Defesa Pública de TCC 2 (avulsa): `./compile.sh --ata-tcc2` (ou `make ata-tcc2`) → `out/ata-tcc2.pdf`
- Caderno de Reuniões e Devolutivas: `./compile.sh --reunioes` (ou `make reunioes`) → `out/reunioes.pdf`
- Limpeza: `./compile.sh --clean` (ou `make clean`)

Após qualquer edição em `.tex` ou `.bib`, recompile e verifique se não há erros ou `There were undefined references/citations` em `out/monografia.log`.

## Convenções de Escrita e Componentes LaTeX

- **Idioma:** Português do Brasil (PT-BR), voz impessoal/acadêmica nos capítulos textuais.
- **Citações ABNT:** `\citeonline{chave}` no corpo da frase e `\cite{chave}` ao final. Toda chave citada deve existir em `referencias.bib`.
- **Figuras:** salve imagens em `figuras/` e use `\begin{TccFigure}[htbp]{Título}{fig:rotulo}{Fonte: ...} ... \end{TccFigure}`.
- **Tabelas:** use `booktabs` + `tabularx` dentro de `\begin{TccTable}[htbp]{Título}{tab:rotulo}{Fonte: ...} ... \end{TccTable}` (ou `TccLongTable` para tabelas multipágina).
- **Códigos:** use `\begin{TccListing}[language=Python]{Título}{lst:rotulo} ... \end{TccListing}` (já suporta acentos UTF-8).
- **Equações:** use `\begin{TccEquation}{eq:rotulo} ... \end{TccEquation}`.
- **Revisão do orientador:** use `\notaorientador{...}` para comentários que devem desaparecer automaticamente em `\usarVersaoFinal`.

## Atas de Reunião (`4-reunioes/`)

- Para registrar uma nova reunião/devolutiva: copie `4-reunioes/modelo-ata-reuniao.tex` para `4-reunioes/AAAA-MM-DD-assunto.tex`, preencha os ambientes `ataReuniao`, `devolutiva` e `proximosPassos`, adicione `\input{4-reunioes/AAAA-MM-DD-assunto}` em `4-reunioes/caderno-reunioes.tex` e compile com `./compile.sh --reunioes`.

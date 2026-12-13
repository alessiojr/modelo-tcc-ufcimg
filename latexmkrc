# Configuração compatível com Overleaf e latexmk local
ensure_path('TEXINPUTS', './pacotes//');

# Limpeza estendida para arquivos auxiliares
$clean_ext .= " bbl brf lol lof lot idx ilg ind synctex.gz";

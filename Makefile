.PHONY: all ata-tcc1 ata-tcc2 reunioes watch clean wordcount

all:
	./compile.sh

ata-tcc1:
	./compile.sh --ata-tcc1

ata-tcc2:
	./compile.sh --ata-tcc2

reunioes:
	./compile.sh --reunioes

watch:
	./compile.sh --watch

clean:
	./compile.sh --clean

wordcount:
	@command -v texcount >/dev/null 2>&1 && texcount -sum -inc monografia.tex || echo "texcount não instalado."

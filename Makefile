# Okhotsk ni Kiyu (ASCII, 1985) - las dos cintas, listado a listado
#
# Cada cara lleva un cargador en codigo maquina y un programa BASIC con sus rutinas, sus mensajes y sus dibujos; la ultima, dos programas.
# El orden: generar los nueve listados -> ensamblarlos y rehacer con ellos las cuatro imagenes .cas -> lo que eso no comprueba.
# Las cintas no se distribuyen: hacen falta okhotsk1.cas a okhotsk4.cas en la raiz. Sus sha1 estan en tools/cinta.py.

WORK   = work
W      = $(WORK)

all: listado verify sanity

listado:
	@mkdir -p $(W)
	@python3 -X utf8 tools/genera.py

# La prueba que decide si los listados son fiables: con ellos salen las cuatro cintas enteras.
verify:
	@mkdir -p $(W)
	@python3 tools/verifica.py

sanity:
	@python3 -X utf8 tools/comprueba.py

test:
	@python3 -m unittest tests.test_listado tests.test_web -v

.PHONY: all listado verify sanity test

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web

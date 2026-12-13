#!/bin/bash

if [ ! -s sitio/index.html ]; then
  echo "ERROR: sitio/index.html no existe o está vacío"
  exit 1
fi

if [ ! -s sitio/estilos.css ]; then
  echo "ERROR: sitio/estilos.css no existe o está vacío"
  exit 1
fi

if ! grep -qF 'href="estilos.css"' sitio/index.html; then
  echo 'ERROR: index.html no contiene href="estilos.css"'
  exit 1
fi

echo "Todas las comprobaciones son correctas"
exit 0

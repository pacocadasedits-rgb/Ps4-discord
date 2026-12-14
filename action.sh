#!/bin/bash
# Etapa 0: valida o pipeline construindo o sample hello_world do OpenOrbis.
set -eo pipefail

mkdir -p out

{
  echo "OO_PS4_TOOLCHAIN=$OO_PS4_TOOLCHAIN"
  echo "PATH=$PATH"
  ls -la "$OO_PS4_TOOLCHAIN" "$OO_PS4_TOOLCHAIN/bin/linux"
  command -v PkgTool.Core create-fself create-gp4 || true
} 2>&1 | tee out/layout.txt || true

cd hello_world
make 2>&1 | tee ../out/make.log

echo "--- arquivos apos o make"
find . -type f \( -name '*.gp4' -o -name 'eboot.bin' -o -name '*.sfo' \) | sort

GP4=$(find . -name '*.gp4' | head -n 1)
if [ -z "$GP4" ]; then
  echo "ERRO: nenhum .gp4 gerado pelo make"
  exit 1
fi
echo "usando gp4: $GP4"

PkgTool.Core pkg_build "$GP4" . 2>&1 | tee ../out/pkg.log

cp ./*.pkg ../out/
ls -la ../out

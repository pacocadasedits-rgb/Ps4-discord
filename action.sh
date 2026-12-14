#!/bin/bash
# Etapa 0: valida o pipeline construindo o sample hello_world do OpenOrbis.
set -eo pipefail

mkdir -p out

{
  echo "OO_PS4_TOOLCHAIN=$OO_PS4_TOOLCHAIN"
  ls -la "$OO_PS4_TOOLCHAIN"
  echo "--- hello_world"
  find hello_world -type f | sort
} 2>&1 | tee out/layout.txt || true

cd hello_world
make 2>&1 | tee ../out/make.log
PkgTool.Core pkg_build pkg/pkg.gp4 . 2>&1 | tee ../out/pkg.log

cp ./*.pkg ../out/
ls -la ../out

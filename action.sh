#!/bin/bash
set -eo pipefail
mkdir -p out
{
  echo "OO_PS4_TOOLCHAIN=$OO_PS4_TOOLCHAIN"
  echo "--- toolchain root"
  ls -la "$OO_PS4_TOOLCHAIN"
  echo "--- samples"
  ls -la "$OO_PS4_TOOLCHAIN/samples"
  echo "--- hello_world"
  find "$OO_PS4_TOOLCHAIN/samples/hello_world" -type f | sort
} > out/layout.txt 2>&1 || true
cp -r "$OO_PS4_TOOLCHAIN/samples/hello_world" build
cd build
make 2>&1 | tee ../out/make.log
PkgTool.Core pkg_build pkg/pkg.gp4 . 2>&1 | tee ../out/pkg.log
cp ./*.pkg ../out/
ls -la ../out

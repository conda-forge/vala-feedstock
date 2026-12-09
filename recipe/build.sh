#!/bin/bash

set -exuo pipefail

# Use the build-platform pkgconf for configure and valac's test invocations.
export PKG_CONFIG="$BUILD_PREFIX/bin/pkgconf"
VALAC=/no-valac ./configure --prefix="${PREFIX}" || (cat config.log; exit 1)
make -j${CPU_COUNT}
make install

if [[ "${target_platform}" == "linux-64" ]]; then
  # Run the upstream suite only on native Linux x86-64.
  make check
fi

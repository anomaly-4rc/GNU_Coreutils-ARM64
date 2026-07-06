#!/bin/bash
make distclean
export CLANG_DIR="$HOME/weebx-clang"
export PATH="$CLANG_DIR/bin:$PATH"
export TARGET="aarch64-linux-gnu"
export CC="$CLANG_DIR/bin/clang --target=$TARGET"
export CXX="$CLANG_DIR/bin/clang++ --target=$TARGET"

./configure \
    --host=$TARGET \
    --prefix=/data/local/tmp/gnu \
    --disable-nls \
    --enable-single-binary=symlinks \
    --enable-no-install-program=stdbuf \
    FORCE_UNSAFE_CONFIGURE=1


make LDFLAGS="-static" -j$(nproc)

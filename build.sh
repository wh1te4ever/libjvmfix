xcrun -sdk macosx clang++ \
    -arch arm64 \
    -dynamiclib \
    -w \
    -Wl,-w \
    -Weverything main.m \
    -o libjvmfix.dylib \
    -framework IOKit \
    -framework CoreFoundation \
    -framework Foundation \
    -lcompression -O0 \
    dobby/libdobby.a
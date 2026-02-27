
#include <stdio.h>
#include <unistd.h>
#include <stdlib.h>
#include <pthread.h>
#include "dobby.h"

// https://github.com/corretto/corretto-11/issues/385#issuecomment-2764571179
static uint64_t (*__ZN8CodeHeap8allocateEm_orig)(uint64_t a1, uint64_t a2);
static uint64_t __ZN8CodeHeap8allocateEm_hook(uint64_t a1, uint64_t a2) {
    pthread_jit_write_protect_np(0);
    
    return __ZN8CodeHeap8allocateEm_orig(a1, a2);
}

static uint64_t (*__ZN9Assembler6ld_st2E8RegisterRK7Addressiii_orig)(uint64_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
static uint64_t __ZN9Assembler6ld_st2E8RegisterRK7Addressiii_hook(uint64_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) {
    pthread_jit_write_protect_np(0);
    
    return __ZN9Assembler6ld_st2E8RegisterRK7Addressiii_orig(a1, a2, a3, a4, a5, a6);
}

__attribute__((constructor))
static void initialize(void) {
    DobbyHook(DobbySymbolResolver("libjvm.dylib", "__ZN8CodeHeap8allocateEm"), (void*)__ZN8CodeHeap8allocateEm_hook, (void**)&__ZN8CodeHeap8allocateEm_orig);
    DobbyHook(DobbySymbolResolver("libjvm.dylib", "__ZN9Assembler6ld_st2E8RegisterRK7Addressiii"), (void*)__ZN9Assembler6ld_st2E8RegisterRK7Addressiii_hook, (void**)&__ZN9Assembler6ld_st2E8RegisterRK7Addressiii_orig);
}

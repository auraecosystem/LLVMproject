// RUN: %clang_cc1 -triple x86_64-pc-windows-msvc -fsyntax-only -verify %s
// RUN: %clang_cc1 -triple nvptx64-nvidia-cuda -aux-triple x86_64-pc-windows-msvc -fcuda-is-device -fsyntax-only -verify %s
// RUN: %clang_cc1 -triple amdgpu11.00-amd-amdhsa -aux-triple x86_64-pc-windows-msvc -fcuda-is-device -fsyntax-only -verify %s

// expected-no-diagnostics

extern __attribute__((device)) char array[16];
__attribute__((device)) char array[16];
static_assert(alignof(decltype(array)) == 1);
static_assert(__builtin_is_aligned(array, 8));

__attribute__((device)) short scalar;
static_assert(alignof(decltype(scalar)) == 2);
static_assert(__builtin_is_aligned(&scalar, 4));

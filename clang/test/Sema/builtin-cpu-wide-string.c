// RUN: %clang_cc1 -fsyntax-only -triple x86_64-unknown-linux-gnu \
// RUN:   -Wno-error=incompatible-pointer-types -verify %s

int f(void) {
  (void)__builtin_cpu_supports(L"wide"); // expected-warning {{incompatible pointer types}} \
                                         // expected-error {{must be a narrow string literal}}
  return 0;
}

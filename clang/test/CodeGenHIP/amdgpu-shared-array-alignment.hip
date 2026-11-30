// NOTE: Do not autogenerate. Check array alignment and the address query.
// REQUIRES: amdgpu-registered-target
// RUN: %clang_cc1 -triple amdgpu11.00-amd-amdhsa -aux-triple x86_64-pc-windows-msvc \
// RUN:   -fcuda-is-device -emit-llvm -o - %s | FileCheck %s --check-prefixes=CHECK,MSVC
// RUN: %clang_cc1 -triple amdgpu11.00-amd-amdhsa -aux-triple x86_64-unknown-linux-gnu \
// RUN:   -fcuda-is-device -emit-llvm -o - %s | FileCheck %s --check-prefixes=CHECK,LINUX

// MSVC-DAG: @{{.*}}small = internal addrspace(3) global [7 x half] {{.*}}, align 8{{$}}
// LINUX-DAG: @{{.*}}small = internal addrspace(3) global [7 x half] {{.*}}, align 2{{$}}
// MSVC-DAG: @{{.*}}medium = internal addrspace(3) global [8 x half] {{.*}}, align 8{{$}}
// LINUX-DAG: @{{.*}}medium = internal addrspace(3) global [8 x half] {{.*}}, align 16{{$}}
// CHECK-DAG: @{{.*}}large = internal addrspace(3) global [32 x half] {{.*}}, align 16{{$}}
// CHECK-DAG: @{{.*}}explicit_align = internal addrspace(3) global [8 x half] {{.*}}, align 4{{$}}
// MSVC-DAG: @external = external {{.*}}addrspace(1) global [16 x i8], align 1{{$}}

__attribute__((device)) void use(_Float16 *);

extern "C" {
extern __attribute__((device)) char external[16];

__attribute__((device)) bool is_external_aligned() {
  // MSVC-LABEL: define {{.*}} @is_external_aligned(
  // MSVC: %[[BITS:.*]] = and i64 {{.*}}@external{{.*}}, 7
  // MSVC: %[[ALIGNED:.*]] = icmp eq i64 %[[BITS]], 0
  // MSVC: ret i1 %[[ALIGNED]]
  return __builtin_is_aligned(external, 8);
}
}

__attribute__((global)) void kernel() {
  __attribute__((shared)) _Float16 small[7];
  __attribute__((shared)) _Float16 medium[8];
  __attribute__((shared)) _Float16 large[32];
  __attribute__((shared, aligned(4))) _Float16 explicit_align[8];
  use(small);
  use(medium);
  use(large);
  use(explicit_align);
}

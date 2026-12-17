; QuectoC LLVM IR, semantic v2.0 foundation
@.fmt.int = private unnamed_addr constant [4 x i8] c"%d\0A\00"
@.fmt.str = private unnamed_addr constant [4 x i8] c"%s\0A\00"
declare i32 @printf(ptr, ...)

define i32 @main() {
entry:
  %v2 = alloca i32
  store i32 0, ptr %v2
  br label %do.body.1

do.body.1:
  %t1 = load i32, ptr %v2
  %t2 = add i32 %t1, 1
  store i32 %t2, ptr %v2
  br label %do.cond.1

do.cond.1:
  %t3 = load i32, ptr %v2
  %t4 = icmp slt i32 %t3, 0
  br i1 %t4, label %do.body.1, label %do.end.1

do.end.1:
  %t5 = load i32, ptr %v2
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t5)
  ret i32 0
}

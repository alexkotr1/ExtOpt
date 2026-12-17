; QuectoC LLVM IR, semantic v2.0 foundation
@.fmt.int = private unnamed_addr constant [4 x i8] c"%d\0A\00"
@.fmt.str = private unnamed_addr constant [4 x i8] c"%s\0A\00"
declare i32 @printf(ptr, ...)

define i32 @main() {
entry:
  %v2 = alloca i32
  %v6 = alloca i32
  %v9 = alloca i32
  store i32 6, ptr %v2
  store i32 1, ptr %v6
  store i32 2, ptr %v9
  %t1 = load i32, ptr %v2
  %t2 = icmp sge i32 %t1, 2
  br i1 %t2, label %if.then.1, label %if.else.1

if.then.1:
  br label %do.body.2

do.body.2:
  %t3 = load i32, ptr %v6
  %t4 = load i32, ptr %v9
  %t5 = mul i32 %t3, %t4
  store i32 %t5, ptr %v6
  %t6 = load i32, ptr %v9
  %t7 = add i32 %t6, 1
  store i32 %t7, ptr %v9
  br label %do.cond.2

do.cond.2:
  %t8 = load i32, ptr %v9
  %t9 = load i32, ptr %v2
  %t10 = icmp sle i32 %t8, %t9
  br i1 %t10, label %do.body.2, label %do.end.2

do.end.2:
  br label %if.end.1

if.else.1:
  br label %if.end.1

if.end.1:
  %t11 = load i32, ptr %v6
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t11)
  ret i32 0
}

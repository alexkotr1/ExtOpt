; ModuleID = 'build/factorial.raw.ll'
source_filename = "build/factorial.raw.ll"

@.fmt.int = private unnamed_addr constant [4 x i8] c"%d\0A\00"

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #0

; Function Attrs: nofree nounwind
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.int, i32 720)
  ret i32 0
}

attributes #0 = { nofree nounwind }

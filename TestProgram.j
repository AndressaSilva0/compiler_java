.class public TestProgram
.super java/lang/Object

.method public <init>()V
  aload_0
  invokespecial java/lang/Object/<init>()V
  return
.end method

.method public static main([Ljava/lang/String;)V
  .limit stack 100
  .limit locals 100

  ldc "Hello from generated code!"
  getstatic java/lang/System/out Ljava/io/PrintStream;
  swap
  invokevirtual java/io/PrintStream/println(Ljava/lang/Object;)V
  iconst_0
L0:
  ; load counter
  iconst_3
  ifeq L1
  ldc "Iteration"
  getstatic java/lang/System/out Ljava/io/PrintStream;
  swap
  invokevirtual java/io/PrintStream/println(Ljava/lang/Object;)V
  ; load counter
  iconst_1
  iadd
  goto L0
L1:
  return
.end method

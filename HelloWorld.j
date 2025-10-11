.class public HelloWorld
.super java/lang/Object

.method public <init>()V
  aload_0
  invokespecial java/lang/Object/<init>()V
  return
.end method

.method public static main([Ljava/lang/String;)V
  .limit stack 100
  .limit locals 100

  bipush 10
  ldc "Hello, World!"
  ; load x
  iconst_5
  ifeq L0
L0:
  iconst_0
L2:
  ; load counter
  iconst_3
  ifeq L3
  goto L2
L3:
  return
.end method

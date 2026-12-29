/* Two names the Microsoft compiler runtime would bring along. */
int _fltused = 0x9875;
/* Stack probe with the Win64 contract: rax holds the size, every register stays as it was, the caller moves rsp. */
__asm__(
".text\n.globl __chkstk\n.globl ___chkstk_ms\n.p2align 4\n"
"__chkstk:\n___chkstk_ms:\n"
"  pushq %rcx\n  pushq %rax\n  cmpq $0x1000, %rax\n  leaq 24(%rsp), %rcx\n  jb 2f\n"
"1:\n  subq $0x1000, %rcx\n  testq %rcx, (%rcx)\n  subq $0x1000, %rax\n  cmpq $0x1000, %rax\n  ja 1b\n"
"2:\n  subq %rax, %rcx\n  testq %rcx, (%rcx)\n  popq %rax\n  popq %rcx\n  retq\n");

	.file	"mwc.c"
	.text
.Ltext0:
	.file 0 "/home/amir/projects/C-programming/mywordcount" "mwc.c"
	.section	.rodata
.LC0:
	.string	"usage: %s file\n"
.LC1:
	.string	"r"
.LC2:
	.string	" %d %s\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB6:
	.file 1 "mwc.c"
	.loc 1 8 34
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$1104, %rsp
	movl	%edi, -1092(%rbp)
	movq	%rsi, -1104(%rbp)
	.loc 1 8 34
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	.loc 1 9 8
	cmpl	$2, -1092(%rbp)
	je	.L2
	.loc 1 10 9
	movq	-1104(%rbp), %rax
	movq	(%rax), %rdx
	movq	stderr(%rip), %rax
	leaq	.LC0(%rip), %rcx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	movl	$0, %eax
	call	fprintf@PLT
	.loc 1 11 16
	movl	$1, %eax
	jmp	.L11
.L2:
	.loc 1 13 17
	movq	-1104(%rbp), %rax
	movq	8(%rax), %rax
	movq	%rax, -1064(%rbp)
	.loc 1 16 10
	movb	$10, -1077(%rbp)
	.loc 1 18 9
	movl	$0, -1076(%rbp)
	.loc 1 21 12
	movq	-1064(%rbp), %rax
	leaq	.LC1(%rip), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	fopen@PLT
	movq	%rax, -1056(%rbp)
	.loc 1 23 8
	cmpq	$0, -1056(%rbp)
	jne	.L5
	.loc 1 24 14
	movq	-1064(%rbp), %rax
	movq	%rax, %rdi
	call	perror@PLT
	.loc 1 25 20
	movl	$1, %eax
	jmp	.L11
.L8:
	.loc 1 29 37
	movq	-1048(%rbp), %rax
	subq	$1, %rax
	.loc 1 29 22
	movzbl	-1040(%rbp,%rax), %eax
	movb	%al, -1077(%rbp)
.LBB2:
	.loc 1 30 24
	leaq	-1040(%rbp), %rax
	movq	%rax, -1072(%rbp)
	.loc 1 30 13
	jmp	.L6
.L7:
	.loc 1 31 25
	addl	$1, -1076(%rbp)
	.loc 1 30 83 discriminator 3
	addq	$1, -1072(%rbp)
.L6:
	.loc 1 30 69 discriminator 1
	leaq	-1040(%rbp), %rax
	movq	-1072(%rbp), %rdx
	subq	%rax, %rdx
	movq	%rdx, %rcx
	.loc 1 30 41 discriminator 1
	movq	-1048(%rbp), %rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movq	-1072(%rbp), %rax
	movl	$10, %esi
	movq	%rax, %rdi
	call	memchr@PLT
	movq	%rax, -1072(%rbp)
	.loc 1 30 36 discriminator 1
	cmpq	$0, -1072(%rbp)
	jne	.L7
.L5:
.LBE2:
	.loc 1 28 21
	movq	-1056(%rbp), %rdx
	leaq	-1040(%rbp), %rax
	movq	%rdx, %rcx
	movl	$1024, %edx
	movl	$1, %esi
	movq	%rax, %rdi
	call	fread@PLT
	movq	%rax, -1048(%rbp)
	.loc 1 28 12 discriminator 1
	cmpq	$0, -1048(%rbp)
	jne	.L8
	.loc 1 34 8
	cmpb	$10, -1077(%rbp)
	je	.L9
	.loc 1 35 13
	addl	$1, -1076(%rbp)
.L9:
	.loc 1 38 8
	movq	-1056(%rbp), %rax
	movq	%rax, %rdi
	call	ferror@PLT
	.loc 1 38 7 discriminator 1
	testl	%eax, %eax
	je	.L10
	.loc 1 39 9
	movq	-1064(%rbp), %rax
	movq	%rax, %rdi
	call	perror@PLT
	.loc 1 40 9
	movq	-1056(%rbp), %rax
	movq	%rax, %rdi
	call	fclose@PLT
	.loc 1 41 16
	movl	$1, %eax
	jmp	.L11
.L10:
	.loc 1 43 5
	movq	-1056(%rbp), %rax
	movq	%rax, %rdi
	call	fclose@PLT
	.loc 1 44 5
	movq	-1064(%rbp), %rdx
	movl	-1076(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	.loc 1 46 12
	movl	$0, %eax
.L11:
	.loc 1 49 1
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L12
	call	__stack_chk_fail@PLT
.L12:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	main, .-main
.Letext0:
	.file 2 "/usr/lib/gcc/x86_64-unknown-linux-gnu/14.2/include/stddef.h"
	.file 3 "/usr/include/bits/types.h"
	.file 4 "/usr/include/bits/types/struct_FILE.h"
	.file 5 "/usr/include/bits/types/FILE.h"
	.file 6 "/usr/include/stdio.h"
	.file 7 "/usr/include/string.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0x44a
	.value	0x5
	.byte	0x1
	.byte	0x8
	.long	.Ldebug_abbrev0
	.uleb128 0xf
	.long	.LASF63
	.byte	0x1d
	.long	.LASF0
	.long	.LASF1
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.long	.Ldebug_line0
	.uleb128 0x7
	.long	.LASF9
	.byte	0x2
	.byte	0xd6
	.byte	0x17
	.long	0x3a
	.uleb128 0x4
	.byte	0x8
	.byte	0x7
	.long	.LASF2
	.uleb128 0x4
	.byte	0x4
	.byte	0x7
	.long	.LASF3
	.uleb128 0x10
	.byte	0x8
	.uleb128 0x8
	.long	0x48
	.uleb128 0x4
	.byte	0x1
	.byte	0x8
	.long	.LASF4
	.uleb128 0x4
	.byte	0x2
	.byte	0x7
	.long	.LASF5
	.uleb128 0x4
	.byte	0x1
	.byte	0x6
	.long	.LASF6
	.uleb128 0x4
	.byte	0x2
	.byte	0x5
	.long	.LASF7
	.uleb128 0x11
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x4
	.byte	0x8
	.byte	0x5
	.long	.LASF8
	.uleb128 0x7
	.long	.LASF10
	.byte	0x3
	.byte	0x98
	.byte	0x19
	.long	0x72
	.uleb128 0x7
	.long	.LASF11
	.byte	0x3
	.byte	0x99
	.byte	0x1b
	.long	0x72
	.uleb128 0x3
	.long	0x96
	.uleb128 0x4
	.byte	0x1
	.byte	0x6
	.long	.LASF12
	.uleb128 0x12
	.long	0x96
	.uleb128 0x13
	.long	.LASF64
	.byte	0xd8
	.byte	0x4
	.byte	0x32
	.byte	0x8
	.long	0x21b
	.uleb128 0x1
	.long	.LASF13
	.byte	0x34
	.byte	0x7
	.long	0x6b
	.byte	0
	.uleb128 0x1
	.long	.LASF14
	.byte	0x37
	.byte	0x9
	.long	0x91
	.byte	0x8
	.uleb128 0x1
	.long	.LASF15
	.byte	0x38
	.byte	0x9
	.long	0x91
	.byte	0x10
	.uleb128 0x1
	.long	.LASF16
	.byte	0x39
	.byte	0x9
	.long	0x91
	.byte	0x18
	.uleb128 0x1
	.long	.LASF17
	.byte	0x3a
	.byte	0x9
	.long	0x91
	.byte	0x20
	.uleb128 0x1
	.long	.LASF18
	.byte	0x3b
	.byte	0x9
	.long	0x91
	.byte	0x28
	.uleb128 0x1
	.long	.LASF19
	.byte	0x3c
	.byte	0x9
	.long	0x91
	.byte	0x30
	.uleb128 0x1
	.long	.LASF20
	.byte	0x3d
	.byte	0x9
	.long	0x91
	.byte	0x38
	.uleb128 0x1
	.long	.LASF21
	.byte	0x3e
	.byte	0x9
	.long	0x91
	.byte	0x40
	.uleb128 0x1
	.long	.LASF22
	.byte	0x41
	.byte	0x9
	.long	0x91
	.byte	0x48
	.uleb128 0x1
	.long	.LASF23
	.byte	0x42
	.byte	0x9
	.long	0x91
	.byte	0x50
	.uleb128 0x1
	.long	.LASF24
	.byte	0x43
	.byte	0x9
	.long	0x91
	.byte	0x58
	.uleb128 0x1
	.long	.LASF25
	.byte	0x45
	.byte	0x16
	.long	0x234
	.byte	0x60
	.uleb128 0x1
	.long	.LASF26
	.byte	0x47
	.byte	0x14
	.long	0x239
	.byte	0x68
	.uleb128 0x1
	.long	.LASF27
	.byte	0x49
	.byte	0x7
	.long	0x6b
	.byte	0x70
	.uleb128 0x14
	.long	.LASF65
	.byte	0x4
	.byte	0x4a
	.byte	0x7
	.long	0x6b
	.byte	0x18
	.value	0x3a0
	.uleb128 0x1
	.long	.LASF28
	.byte	0x4c
	.byte	0x8
	.long	0x23e
	.byte	0x77
	.uleb128 0x1
	.long	.LASF29
	.byte	0x4d
	.byte	0xb
	.long	0x79
	.byte	0x78
	.uleb128 0x1
	.long	.LASF30
	.byte	0x50
	.byte	0x12
	.long	0x56
	.byte	0x80
	.uleb128 0x1
	.long	.LASF31
	.byte	0x51
	.byte	0xf
	.long	0x5d
	.byte	0x82
	.uleb128 0x1
	.long	.LASF32
	.byte	0x52
	.byte	0x8
	.long	0x23e
	.byte	0x83
	.uleb128 0x1
	.long	.LASF33
	.byte	0x54
	.byte	0xf
	.long	0x24e
	.byte	0x88
	.uleb128 0x1
	.long	.LASF34
	.byte	0x5c
	.byte	0xd
	.long	0x85
	.byte	0x90
	.uleb128 0x1
	.long	.LASF35
	.byte	0x5e
	.byte	0x17
	.long	0x258
	.byte	0x98
	.uleb128 0x1
	.long	.LASF36
	.byte	0x5f
	.byte	0x19
	.long	0x262
	.byte	0xa0
	.uleb128 0x1
	.long	.LASF37
	.byte	0x60
	.byte	0x14
	.long	0x239
	.byte	0xa8
	.uleb128 0x1
	.long	.LASF38
	.byte	0x61
	.byte	0x9
	.long	0x48
	.byte	0xb0
	.uleb128 0x1
	.long	.LASF39
	.byte	0x62
	.byte	0x15
	.long	0x267
	.byte	0xb8
	.uleb128 0x1
	.long	.LASF40
	.byte	0x63
	.byte	0x7
	.long	0x6b
	.byte	0xc0
	.uleb128 0x1
	.long	.LASF41
	.byte	0x65
	.byte	0x8
	.long	0x26c
	.byte	0xc4
	.byte	0
	.uleb128 0x7
	.long	.LASF42
	.byte	0x5
	.byte	0x7
	.byte	0x19
	.long	0xa2
	.uleb128 0x15
	.long	.LASF66
	.byte	0x4
	.byte	0x2c
	.byte	0xe
	.uleb128 0x9
	.long	.LASF43
	.uleb128 0x3
	.long	0x22f
	.uleb128 0x3
	.long	0xa2
	.uleb128 0xa
	.long	0x96
	.long	0x24e
	.uleb128 0xb
	.long	0x3a
	.byte	0
	.byte	0
	.uleb128 0x3
	.long	0x227
	.uleb128 0x9
	.long	.LASF44
	.uleb128 0x3
	.long	0x253
	.uleb128 0x9
	.long	.LASF45
	.uleb128 0x3
	.long	0x25d
	.uleb128 0x3
	.long	0x239
	.uleb128 0xa
	.long	0x96
	.long	0x27c
	.uleb128 0xb
	.long	0x3a
	.byte	0x13
	.byte	0
	.uleb128 0x3
	.long	0x9d
	.uleb128 0x8
	.long	0x27c
	.uleb128 0x3
	.long	0x21b
	.uleb128 0x8
	.long	0x286
	.uleb128 0x16
	.long	.LASF67
	.byte	0x6
	.byte	0x97
	.byte	0xe
	.long	0x286
	.uleb128 0x4
	.byte	0x8
	.byte	0x5
	.long	.LASF46
	.uleb128 0x4
	.byte	0x8
	.byte	0x7
	.long	.LASF47
	.uleb128 0x3
	.long	0x2af
	.uleb128 0x17
	.uleb128 0x6
	.long	.LASF48
	.value	0x16b
	.byte	0xc
	.long	0x6b
	.long	0x2c7
	.uleb128 0x2
	.long	0x27c
	.uleb128 0xc
	.byte	0
	.uleb128 0xd
	.long	.LASF49
	.byte	0x6
	.byte	0xb8
	.byte	0xc
	.long	0x6b
	.long	0x2dd
	.uleb128 0x2
	.long	0x286
	.byte	0
	.uleb128 0x6
	.long	.LASF50
	.value	0x356
	.byte	0xc
	.long	0x6b
	.long	0x2f3
	.uleb128 0x2
	.long	0x286
	.byte	0
	.uleb128 0x6
	.long	.LASF51
	.value	0x2d8
	.byte	0xf
	.long	0x2e
	.long	0x318
	.uleb128 0x2
	.long	0x4a
	.uleb128 0x2
	.long	0x2e
	.uleb128 0x2
	.long	0x2e
	.uleb128 0x2
	.long	0x28b
	.byte	0
	.uleb128 0xd
	.long	.LASF52
	.byte	0x7
	.byte	0x6b
	.byte	0xe
	.long	0x48
	.long	0x338
	.uleb128 0x2
	.long	0x2aa
	.uleb128 0x2
	.long	0x6b
	.uleb128 0x2
	.long	0x3a
	.byte	0
	.uleb128 0x18
	.long	.LASF68
	.byte	0x6
	.value	0x364
	.byte	0xd
	.long	0x34b
	.uleb128 0x2
	.long	0x27c
	.byte	0
	.uleb128 0x6
	.long	.LASF53
	.value	0x108
	.byte	0xe
	.long	0x286
	.long	0x366
	.uleb128 0x2
	.long	0x281
	.uleb128 0x2
	.long	0x281
	.byte	0
	.uleb128 0x6
	.long	.LASF54
	.value	0x165
	.byte	0xc
	.long	0x6b
	.long	0x382
	.uleb128 0x2
	.long	0x286
	.uleb128 0x2
	.long	0x27c
	.uleb128 0xc
	.byte	0
	.uleb128 0x19
	.long	.LASF69
	.byte	0x1
	.byte	0x8
	.byte	0x5
	.long	0x6b
	.quad	.LFB6
	.quad	.LFE6-.LFB6
	.uleb128 0x1
	.byte	0x9c
	.long	0x43b
	.uleb128 0xe
	.long	.LASF55
	.byte	0xe
	.long	0x6b
	.uleb128 0x3
	.byte	0x91
	.sleb128 -1108
	.uleb128 0xe
	.long	.LASF56
	.byte	0x1a
	.long	0x43b
	.uleb128 0x3
	.byte	0x91
	.sleb128 -1120
	.uleb128 0x5
	.long	.LASF57
	.byte	0xd
	.byte	0x11
	.long	0x27c
	.uleb128 0x3
	.byte	0x91
	.sleb128 -1080
	.uleb128 0x5
	.long	.LASF58
	.byte	0xe
	.byte	0xb
	.long	0x286
	.uleb128 0x3
	.byte	0x91
	.sleb128 -1072
	.uleb128 0x5
	.long	.LASF59
	.byte	0xf
	.byte	0xa
	.long	0x440
	.uleb128 0x3
	.byte	0x91
	.sleb128 -1056
	.uleb128 0x5
	.long	.LASF60
	.byte	0x10
	.byte	0xa
	.long	0x96
	.uleb128 0x3
	.byte	0x91
	.sleb128 -1093
	.uleb128 0x5
	.long	.LASF61
	.byte	0x11
	.byte	0xc
	.long	0x2e
	.uleb128 0x3
	.byte	0x91
	.sleb128 -1064
	.uleb128 0x5
	.long	.LASF62
	.byte	0x12
	.byte	0x9
	.long	0x6b
	.uleb128 0x3
	.byte	0x91
	.sleb128 -1092
	.uleb128 0x1a
	.quad	.LBB2
	.quad	.LBE2-.LBB2
	.uleb128 0x1b
	.string	"c"
	.byte	0x1
	.byte	0x1e
	.byte	0x18
	.long	0x91
	.uleb128 0x3
	.byte	0x91
	.sleb128 -1088
	.byte	0
	.byte	0
	.uleb128 0x3
	.long	0x91
	.uleb128 0x1c
	.long	0x96
	.uleb128 0x1d
	.long	0x3a
	.value	0x400
	.byte	0
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 6
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x37
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x13
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x1f
	.uleb128 0x1b
	.uleb128 0x1f
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0xd
	.uleb128 0xb
	.uleb128 0x6b
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0x26
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x18
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x19
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1a
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.byte	0
	.byte	0
	.uleb128 0x1b
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x1c
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1d
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0x5
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_aranges,"",@progbits
	.long	0x2c
	.value	0x2
	.long	.Ldebug_info0
	.byte	0x8
	.byte	0
	.value	0
	.value	0
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.quad	0
	.quad	0
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF48:
	.string	"printf"
.LASF10:
	.string	"__off_t"
.LASF14:
	.string	"_IO_read_ptr"
.LASF26:
	.string	"_chain"
.LASF9:
	.string	"size_t"
.LASF32:
	.string	"_shortbuf"
.LASF20:
	.string	"_IO_buf_base"
.LASF47:
	.string	"long long unsigned int"
.LASF35:
	.string	"_codecvt"
.LASF46:
	.string	"long long int"
.LASF6:
	.string	"signed char"
.LASF52:
	.string	"memchr"
.LASF27:
	.string	"_fileno"
.LASF15:
	.string	"_IO_read_end"
.LASF8:
	.string	"long int"
.LASF13:
	.string	"_flags"
.LASF21:
	.string	"_IO_buf_end"
.LASF30:
	.string	"_cur_column"
.LASF44:
	.string	"_IO_codecvt"
.LASF29:
	.string	"_old_offset"
.LASF34:
	.string	"_offset"
.LASF61:
	.string	"bytes"
.LASF62:
	.string	"line"
.LASF43:
	.string	"_IO_marker"
.LASF28:
	.string	"_short_backupbuf"
.LASF3:
	.string	"unsigned int"
.LASF38:
	.string	"_freeres_buf"
.LASF54:
	.string	"fprintf"
.LASF2:
	.string	"long unsigned int"
.LASF50:
	.string	"ferror"
.LASF18:
	.string	"_IO_write_ptr"
.LASF5:
	.string	"short unsigned int"
.LASF22:
	.string	"_IO_save_base"
.LASF33:
	.string	"_lock"
.LASF65:
	.string	"_flags2"
.LASF40:
	.string	"_mode"
.LASF68:
	.string	"perror"
.LASF57:
	.string	"filename"
.LASF19:
	.string	"_IO_write_end"
.LASF39:
	.string	"_prevchain"
.LASF66:
	.string	"_IO_lock_t"
.LASF64:
	.string	"_IO_FILE"
.LASF53:
	.string	"fopen"
.LASF25:
	.string	"_markers"
.LASF58:
	.string	"file"
.LASF4:
	.string	"unsigned char"
.LASF7:
	.string	"short int"
.LASF45:
	.string	"_IO_wide_data"
.LASF60:
	.string	"lastline"
.LASF31:
	.string	"_vtable_offset"
.LASF42:
	.string	"FILE"
.LASF51:
	.string	"fread"
.LASF12:
	.string	"char"
.LASF59:
	.string	"buffer"
.LASF49:
	.string	"fclose"
.LASF11:
	.string	"__off64_t"
.LASF16:
	.string	"_IO_read_base"
.LASF24:
	.string	"_IO_save_end"
.LASF41:
	.string	"_unused2"
.LASF67:
	.string	"stderr"
.LASF56:
	.string	"argv"
.LASF63:
	.string	"GNU C17 14.2.1 20250405 -mtune=generic -march=x86-64 -g"
.LASF23:
	.string	"_IO_backup_base"
.LASF55:
	.string	"argc"
.LASF37:
	.string	"_freeres_list"
.LASF36:
	.string	"_wide_data"
.LASF69:
	.string	"main"
.LASF17:
	.string	"_IO_write_base"
	.section	.debug_line_str,"MS",@progbits,1
.LASF1:
	.string	"/home/amir/projects/C-programming/mywordcount"
.LASF0:
	.string	"mwc.c"
	.ident	"GCC: (GNU) 14.2.1 20250405"
	.section	.note.GNU-stack,"",@progbits

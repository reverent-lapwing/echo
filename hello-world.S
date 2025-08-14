.mydata:
	.text
	.globl	main
	.type	main, @function
main:
	push	%rbp
	movq	%rsp, %rbp

	movq	8(%rsi), %rdi
	call	my_print
	
	cmpq	%rax, %rdx
	jne 	error
correct:
	movq	$0,  %rax
	jp  	cleanup
error:
	movq	$1,  %rax
cleanup:
	mov 	%rbp, %rsp
	pop 	%rbp
	ret

my_strlen:
	push	%rbp
	movq 	%rsp, %rbp	

	movb	$0, %sil
	movq	$0, %rax

loop:
	movb	(%rdi), %bl
	addq	$1, %rax
	addq	$1, %rdi
	cmpb	%bl, %sil
	
	jne 	loop	

	subq	$1, %rax
	
	movq 	%rbp, %rsp
	pop 	%rbp
	ret

my_print:
	push	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	$10, -16(%rbp)

;	movq	-8(%rbp), %rdi ; already right value in the register
	call	strlen
	movq	%rax, %rdx

	movq	-8(%rbp), %rsi
	movq	$1, %rdi
	call	write
	
	movq	$1, %rdi
	leaq	-16(%rbp), %rsi
	movq	$1, %rdx
	call	write

	movq	%rbp, %rsp
	pop 	%rbp
	ret	

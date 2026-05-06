.data
	e0: .asciiz"Insira o valor do salário atual:\nR$ "
	e1: .asciiz"Novo salário:\nR$ "
.text
main:
	li $v0, 4
	la $a0, e0
	syscall
	
	li $v0, 5
	syscall
	add $t0, $v0, $zero
	
	mulu $t1, $t0, 25
	divu $t1, $t1, 100
	add $t0, $t1, $t0
	
	li $v0, 4
	la $a0, e1
	syscall
	
	li $v0, 1
	add $a0, $t0, $zero
	syscall
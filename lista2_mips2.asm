.data
	e0: .asciiz"Insira o primeiro valor:\n"
	e1: .asciiz"Insira o segundo valor\n"
	e2: .asciiz"valores invertidos:\n"
	e3: .asciiz"\n"
.text
main:
	li $v0, 4
	la $a0, e0
	syscall
	
	li $v0, 5
	syscall
	add $t0, $v0, $zero
	
	li $v0, 4
	la $a0, e1
	syscall
	
	li $v0, 5
	syscall
	add $t1, $v0, $zero
	
	move $t2, $t0
	move $t0, $t1
	move $t1, $t2
	
	li $v0, 4
	la $a0, e2
	syscall
	
	li $v0, 1
	add $a0, $t0, $zero
	syscall
	
	li $v0, 4
	la $a0, e3
	syscall
	
	li $v0, 1
	add $a0, $t1, $zero
	syscall
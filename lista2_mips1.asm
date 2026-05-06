.data
	e0: .asciiz"Digite o valor:\nUS$ "
	e1: .asciiz"Valor convertido:\nR$ "
.text
main:
	li $v0, 4
	la $a0, e0
	syscall
	
	li $v0, 5
	syscall
	add $t0, $v0, $zero
	
	mulu $t0, $t0, 5
	
	li $v0, 4
	la $a0, e1
	syscall
	
	li $v0, 1
	add $a0, $t0, $zero
	syscall
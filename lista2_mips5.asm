.data
	e0: .asciiz"Levando em consideração a fórmula: Ax^2 + Bx + C\nInsira o valor de A:\n"
	e1: .asciiz"Insira o valor de B:\n"
	e2: .asciiz"Insira o valor de C:\n"
	d0: .asciiz"UMA RAÍZ REAL"
	d1: .asciiz"DUAS RAÍZES REAIS"
	d2: .asciiz"NÃO EXISTEM RAIZES REAIS"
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
	
	li $v0, 4
	la $a0, e2
	syscall
	
	li $v0, 5
	syscall
	add $t2, $v0, $zero
	
	mul $t1, $t1, $t1
	mul $t0, $t0, $t2
	mulu $t0, $t0, -4
	add $t0, $t1, $t0
	beq $t0, $zero, delta0
	bgt $t0, $zero, delta1
	blt $t0, $zero, delta2
	
delta0:
	li $v0, 4
	la $a0, d0
	j fim
	
delta1:
	li $v0, 4
	la $a0, d1
	j fim
	
delta2:
	li $v0, 4
	la $a0, d2
	j fim

fim:
	syscall
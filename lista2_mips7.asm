.data
	e0: .asciiz"Insira um valor de 100 à 999: "
	e1: .asciiz"Valor inválido!\n"
	e2: .asciiz"CENTENA = "
	e3: .asciiz"\nDEZENA = "
	e4: .asciiz"\nUNIDADE = "
.text
main0:
	li $v0, 4
	la $a0, e0
	syscall
	
	li $v0, 5
	syscall
	add $t0, $v0, $zero
	
	bgtu $t0, 999, invalid
	bltu $t0, 100, invalid
	j main1
	
invalid:
	li $v0, 4
	la $a0, e1
	syscall
	j main0
	
main1:
	remu $t1, $t0, 100
	sub $t1, $t0, $t1
	sub $t0, $t0, $t1
	divu $t1, $t1, 100
	
	remu $t2, $t0, 10
	sub $t2, $t0, $t2
	sub $t0, $t0, $t2
	divu $t2, $t2, 10
	
	li $v0, 4
	la $a0, e2
	syscall
	
	li $v0, 1
	add $a0, $t1, $zero
	syscall
	
	li $v0, 4
	la $a0, e3
	syscall
	
	li $v0, 1
	add $a0, $t2, $zero
	syscall
	
	li $v0, 4
	la $a0, e4
	syscall
	
	li $v0, 1
	add $a0, $t0, $zero
	syscall
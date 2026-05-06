.data
	e0: .asciiz"Insira o primeiro valor:\n"
	e1: .asciiz"Insira o segundo valor:\n"
	e2: .asciiz"Os dois valores são iguais."
	e3: .asciiz"Maior valor: "
	e4: .asciiz"\nMenor valor: "
.text
main0:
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
	
	beq $t0, $t1, main1
	bgt $t0, $t1, main2
	bgt $t1, $t0, main3
	
main1:
	li $v0, 4
	la $a0, e2
	j fim
	
main2:
	li $v0, 4
	la $a0, e3
	syscall
	
	li $v0, 1
	add $a0, $t0, $zero
	syscall
	
	li $v0, 4
	la $a0, e4
	syscall
	
	li $v0, 1
	add $a0, $t1, $zero
	j fim
	
main3:
	li $v0, 4
	la $a0, e3
	syscall
	
	li $v0, 1
	add $a0, $t1, $zero
	syscall
	
	li $v0, 4
	la $a0, e4
	syscall
	
	li $v0, 1
	add $a0, $t0, $zero
	j fim
	
fim:
	syscall
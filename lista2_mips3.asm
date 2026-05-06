.data
	e0: .asciiz"Insira o ano atual:\n"
	e1: .asciiz"Insira o mês atual:\n"
	e2: .asciiz"Insira o seu ano de nascimento:\n"
	e3: .asciiz"Insira o mês do seu nascimento:\n"
	e4: .asciiz"Ano inválido!\n"
	e5: .asciiz"Mês invalido!\n"
	e6: .asciiz"Idade em meses: "
.text
main0:
	li $v0, 4
	la $a0, e0
	syscall
	
	li $v0, 5
	syscall
	add $t0, $v0, $zero
	
main1:
	li $v0, 4
	la $a0, e1
	syscall
	
	li $v0, 5
	syscall
	add $t1, $v0, $zero
	
	bgtu $t1, 12, invalid1
	
main2:
	li $v0, 4
	la $a0, e2
	syscall
	
	li $v0, 5
	syscall
	add $t2, $v0, $zero
	
	bgt $t2, $t0, invalid2
	beq $t0, $t2, main3.1
	
main3.0:
	li $v0, 4
	la $a0, e3
	syscall
	
	li $v0, 5
	syscall
	add $t3, $v0, $zero
	
	bgtu $t3, 12, invalid3
	j fim
	
main3.1:
	li $v0, 4
	la $a0, e3
	syscall
	
	li $v0, 5
	syscall
	add $t3, $v0, $zero
	
	bgtu $t3, 12, invalid3
	bgt $3, $t1, invalid3
	j fim
	
invalid1:
	li $v0, 4
	la $a0, e5
	syscall
	j main1
	
invalid2:
	li $v0, 4
	la $a0, e4
	syscall
	j main2
	
invalid3:
	li $v0, 4
	la $a0, e5
	syscall
	beq $t0, $t2, main3.1
	j main3.0
	
fim:
	sub $t0, $t0, $t2
	mulu $t0, $t0, 12
	add $t0, $t0, $t1
	sub $t0, $t0, $t3
	
	li $v0, 4
	la $a0, e6
	syscall
	
	li $v0, 1
	add $a0, $t0, $zero
	syscall
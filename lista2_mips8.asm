.data
	e0: .asciiz"Insira o valor do produto (de R$1000 à R$9999):\nR$ "
	e1: .asciiz"Insira o valor de cada parcela (de R$100 à R$500):\nR$ "
	e2: .asciiz"Valor inválido!\n"
	e3: .asciiz"Qntd de parcelas a serem pagas: "
.text
main0:
	li $v0, 4
	la $a0, e0
	syscall
	
	li $v0, 5
	syscall
	add $t0, $v0, $zero
	
	bgtu $t0, 9999, invalid0
	bltu $t0, 1000, invalid0
	j main1
	
invalid0:
	li $v0, 4
	la $a0, e2
	syscall
	j main0
	
main1:
	li $v0, 4
	la $a0, e1
	syscall
	
	li $v0, 5
	syscall
	add $t1, $v0, $zero
	
	bgtu $t1, 500, invalid1
	bltu $t1, 100, invalid1
	j main2
	
invalid1:
	li $v0, 4
	la $a0, e2
	syscall
	j main1
	
main2:
	div $t2, $t0, $t1
	rem $t3, $t0, $t1
	bgt $t3, $zero, main3
	j main4
main3:
	addu $t2, $t2, 1
	j main4
	
main4:
	li $v0, 4
	la $a0, e3
	syscall
	
	li $v0, 1
	add $a0, $t2, $zero
	syscall
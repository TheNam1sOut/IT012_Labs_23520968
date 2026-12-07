# Ma nguon 4 -- thu tuc long nhau (co loi). Sinh vien: Duong Phuoc Nhat Nam. MSSV: 23520968
.data
m1: .asciiz "Dien nang: "
nl: .asciiz "\n"
.text
.globl main
main:
  	li   $a0, 1000
  	li   $a1, 1095
  	jal  report
  	li   $v0, 10
  	syscall
# report: in dien nang cua mot thang
report:
	addi $sp, $sp, -4
	sw $ra, 0($sp)	# Cat gia tri $ra cua main
	
  	jal  usage            # $v0 = dien nang
  	
  	lw $ra, 0($sp)	# Phuc hoi gia tri $ra cua main
  	addi $sp, $sp, 4
	
  	add  $t0, $v0, $zero
  	li   $v0, 4
  	la   $a0, m1
  	syscall
  	li   $v0, 1
  	add  $a0, $t0, $zero
  	syscall
  	li   $v0, 4
  	la   $a0, nl
  	syscall
  	jr   $ra
usage:
  	sub  $v0, $a1, $a0
  	jr   $ra

# Ma nguon 8 – dien nang tung thang. Sinh vien: Duong Phuoc Nhat Nam - 23520968
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
#reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
#         .word 2210, 2440, 2625, 2775, 2895, 2995
reading: .word 1160, 1353, 1511, 1639, 1747, 1850, 1968
         .word 2116, 2289, 2502, 2750, 3013, 3251
usage:   .space 48

.text
.globl main
main:
  	la   $s0, reading     # $s0 = dia chi nen reading
  	la   $s1, usage       # $s1 = dia chi nen usage
  	addi $s2, $zero, 0    # i = 0
  	addi $s3, $zero, 12   # n = 12 thang
  	add $s4, $0, $0	      # $s4 = tong dien nang
  	add $s5, $0, $0	      # $s5 = dien nang lon nhat
  	add $s6, $0, $0	      # $s6 = thang co dien nang lon nhat	      
Loop:
  	# >>> thoat neu i == n
  	beq $s2, $s3, Done
  	# >>> tinh dia chi reading[i]
  	sll $t1, $s2, 2 	# Tinh offset ($t1 = i * 4)
  	add $t1, $t1, $s0 	# $t1 = dia chi reading[i]
  	# >>> $t3 = reading[i], $t4 = reading[i+1]
  	lw $t3, 0($t1)		# $t3 = reading[i]
  	lw $t4, 4($t1)		# $t4 = reading[i+1]
  	# >>> $t5 = $t4 - $t3 (dien nang thang i+1)
  	sub $t5, $t4, $t3
  	# Tinh toan tong, tinh thang co dien nang lon nhat va dien nang tuong ung
  	add $s4, $s4, $t5	# Tinh tong dien nang
  	slt $t6, $s5, $t5	# So sanh dien nang thang lon nhat truoc do voi thang hien tai
  	beq $t6, $0, Result 	# Neu dien nang thang lon nhat truoc do lon hon thang hien tai, skip thao tac gan dien nang va thang moi
  	addi $s6, $s2, 1	# Gan thang lon nhat = i + 1
  	add $s5, $t5, $0 
  	# >>> tinh dia chi usage[i], luu $t5 vao usage[i]
Result:
  	sll $t1, $s2, 2 	# Tinh offset ($t1 = i * 4)
  	add $t1, $t1, $s1 	# $t1 = dia chi usage[i]
  	sw $t5, 0($t1)		# Luu $t5 vao usage[i]
  	# >>> in “Thang “, i+1, “: ", $t5, xuong dong
  	# In thang
  	li $v0, 4
  	la $a0, m1
  	syscall
  	# In i+1
  	li $v0, 1
  	addi $a0, $s2, 1
  	syscall
  	# In ": "
  	li $v0, 4
  	la $a0, m2
  	syscall
  	# In $t5
  	li $v0, 1
  	add $a0, $t5, $0
  	syscall
  	# In "\n"
  	li $v0, 4
  	la $a0, nl
  	syscall
 	# >>> i = i + 1, quay lai Loop
 	addi $s2, $s2, 1
 	j Loop
Done:
	# In tong
  	# In mt
  	li $v0, 4
  	la $a0, mt
  	syscall
  	# In $s4
  	li $v0, 1
  	add $a0, $s4, $0
  	syscall
  	# In "\n"
  	li $v0, 4
  	la $a0, nl
  	syscall
  	# In dien nang lon nhat + thang tuong ung
  	# In mm
  	li $v0, 4
  	la $a0, mm
  	syscall
  	# In $s6
  	li $v0, 1
  	add $a0, $s6, $0
  	syscall
  	# In lp
  	li $v0, 4
  	la $a0, lp
  	syscall
  	# In $s5
  	li $v0, 1
  	add $a0, $s5, $0
  	syscall
  	# In rp
  	li $v0, 4
  	la $a0, rp
  	syscall
  	# In "\n"
  	li $v0, 4
  	la $a0, nl
  	syscall
  	li   $v0, 10
  	syscall

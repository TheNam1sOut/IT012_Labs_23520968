# Ma nguon 5 -- bao cao ca nam (du lieu va main). Sinh vien: Duong Phuoc Nhat Nam. MSSV: 23520968
.data
#reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
#         .word 2210, 2440, 2625, 2775, 2895, 2995
reading: .word 920, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
m1:  .asciiz "Thang "
m2:  .asciiz ": "
m3:  .asciiz " kWh - bac "
mt:  .asciiz "Tong: "
nl:  .asciiz "\n"
.text
.globl main
main:
  	li   $s0, 111         # hai gia tri dung de kiem tra
  	li   $s2, 222
  	la   $a0, reading
  	li   $a1, 12
  	jal  year_report
  	add  $t0, $v0, $zero  # tong dien nang
  	li   $v0, 4
  	la   $a0, mt
  	syscall
  	li   $v0, 1
  	add  $a0, $t0, $zero
  	syscall
  	li   $v0, 4
  	la   $a0, nl
  	syscall
  	li   $v0, 10
  	syscall
  
# Ma nguon 6 -- cac thu tuc (dat sau Ma nguon 5)
# year_report: $a0 = dia chi reading, $a1 = so thang
#   in tung thang, tra ve $v0 = tong dien nang
year_report:
  # >>> mo dau: cap phat khung, cat $ra va cac $s su dung
  	addi $sp, $sp, -24
	sw $ra, 0($sp)
	sw $s1, 4($sp)
	sw $s3, 8($sp)
	sw $s2, 12($sp)
	sw $s0, 16($sp)
	
  # >>> chep tham so vao $s, khoi tao i va tong
	addi $s0, $a0, 0
	addi $s1, $a1, 0	# n = so thang
	addi $s2, $0, 0		# i
	addi $s3, $0, 0		# Tong
	
Loop:
  # >>> thoat neu i == n
	beq $s2, $s1, Done
  # >>> goi usage voi reading[i], reading[i+1]
  	sll  $t0, $s2, 2	# offset
  	add  $t0, $s0, $t0	# dia chi reading[i]
  	
  	lw   $a0, 0($t0)
  	lw   $a1, 4($t0)	# Nap tham so reading[i], reading[i+1]
  	jal usage
  # >>> giu dien nang cua thang, cong vao tong
  	add $s3, $s3, $v0	# Cong dien nang vao tong
  	sw  $v0, 20($sp)     	# Cat dien nang thang
  	add $a0, $0, $v0
  # >>> goi tier, roi goi print_line
  	jal tier
  	addi $a0, $s2, 1
  	lw   $a1, 20($sp)     # Lay lai dien nang thang
  	add $a2, $0, $v0
  	jal print_line
  # >>> i = i + 1, quay lai Loop
  	addi $s2, $s2, 1
  	j Loop
Done:
  # >>> dat tong vao $v0
  	add $v0, $0, $s3 
  # >>> ket thuc: khoi phuc thanh ghi, giai phong khung
  	lw $ra, 0($sp)
	lw $s1, 4($sp)
	lw $s3, 8($sp)
	lw $s2, 12($sp)
	lw $s0, 16($sp)
	addi $sp, $sp, 24
  	jr   $ra
usage:
 	sub  $v0, $a1, $a0
  	jr   $ra
tier:
  # >>> xac dinh bac theo Bang 2
  	slti $t0, $a0, 101	
  	bne  $t0, $zero, t1	# Tu 0 - 100 la bac 1 (neu be hon 100 - $t0 = 1 - nhay vao nhan t1)

  	slti $t0, $a0, 151
  	bne  $t0, $zero, t2	# Tu 101 - 150 la bac 2

  	slti $t0, $a0, 201
  	bne  $t0, $zero, t3	# Tu 151 - 200 la bac 3

  	li   $v0, 4		# Lon hon la bac 4
  	jr   $ra

t1:
  	li   $v0, 1
  	jr   $ra

t2:
  	li   $v0, 2
  	jr   $ra

t3:
  	li   $v0, 3
  	jr   $ra
# print_line (cho san): $a0 = thang, $a1 = dien nang, $a2 = bac
print_line:
  	add  $t0, $a0, $zero
  	li   $v0, 4
  	la   $a0, m1
  	syscall
  	li   $v0, 1
  	add  $a0, $t0, $zero
  	syscall
  	li   $v0, 4
  	la   $a0, m2
  	syscall
  	li   $v0, 1
  	add  $a0, $a1, $zero
  	syscall
  	li   $v0, 4
  	la   $a0, m3
  	syscall
  	li   $v0, 1
  	add  $a0, $a2, $zero
  	syscall
  	li   $v0, 4
  	la   $a0, nl
  	syscall
  	jr   $ra


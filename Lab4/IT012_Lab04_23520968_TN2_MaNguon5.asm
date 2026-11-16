# Ma nguon 5 – phan bac dien nang. Sinh vien: Duong Phuoc Nhat Nam - 23520968
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
nl:     .asciiz "\n"
 
.text
.globl main
main:
  	li  $v0, 4
  	la  $a0, prompt
  	syscall
  	li  $v0, 5            # doc kWh, ket qua o $v0
  	syscall
  	add $s0, $v0, $zero   # $s0 = dien nang (kWh)
  	# >>> xac dinh bac (1..4) theo Bang 6, dat vao $s1
  	slt $t0, $s0, $0      # Neu $s0 < 0 ($t0 = 1) thi skip luon
  	bne $t0, $0, Exit
  	
  	slti $t0, $s0, 101     # Neu $t0 = 0 thi tuc la $s0 da lon hon hoac bang 0
  			      # Tiep tuc kiem tra xem $s0 co o bac 1 khong bang cach xem $s0 co < 101 ($t0 = 1) khong
  	bne $t0, $0, Bac1
  	
  	slti $t0, $s0, 151     # Neu $t0 = 0 thi tuc la $s0 da lon hon hoac bang 101
  			      # Tiep tuc kiem tra xem $s0 co o bac 1 khong bang cach xem $s0 co < 151 ($t0 = 1) khong
  	bne $t0, $0, Bac2
  	
  	slti $t0, $s0, 201     # Neu $t0 = 0 thi tuc la $s0 da lon hon hoac bang 151
  			      # Tiep tuc kiem tra xem $s0 co o bac 1 khong bang cach xem $s0 co < 201 ($t0 = 1) khong
  	bne $t0, $0, Bac3
  	
  	j   Bac4	      # Neu $t0 = 0 thi tuc la $s0 da lon hon hoac bang 201, tuong ung voi bac 4
  	# >>> in “Bac: “, roi $s1, roi xuong dong
	# Gan bac vao $s1, tuy gia tri cua $s0
Bac1:
	addi $s1, $0, 1
	j    InBac
Bac2:
	addi $s1, $0, 2
	j    InBac
Bac3:
	addi $s1, $0, 3
	j    InBac
Bac4:
	addi $s1, $0, 4
	j    InBac
InBac:
	li  $v0, 4
  	la  $a0, msg 	      # In thong bao bac
  	syscall
  	
  	li  $v0, 1
  	add $a0, $0, $s1      # In bac duoc tinh toan
  	syscall
  	
  	li  $v0, 4
  	la  $a0, nl 	      # Xuong dong
  	syscall
Exit:
  	li  $v0, 10
  	syscall

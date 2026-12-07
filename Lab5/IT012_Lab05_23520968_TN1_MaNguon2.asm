# Ma nguon 2 -- thu tuc tier. Sinh vien: Duong Phuoc Nhat Nam. MSSV: 23520968
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall
  # >>> dat tham so va goi tier
  add $a0, $zero, $v0 	# Dat tham so dien nang o a0
  jal tier		# Goi tier
  # >>> in "Bac: " roi in ket qua cua tier
  add $t0, $zero, $v0	# Luu ket qua ham
  
  li   $v0, 4
  la   $a0, msg		# In "Bac: "	
  syscall
  
  add $a0, $zero, $t0	
  li $v0, 1		# In ket qua bac
  syscall
  
  li   $v0, 10
  syscall
# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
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

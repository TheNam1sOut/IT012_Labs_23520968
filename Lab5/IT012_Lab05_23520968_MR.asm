# Sinh vien: Duong Phuoc Nhat Nam. MSSV: 23520968
.data
usage_arr:
  .word 95, 110, 140, 165, 205, 240
  .word 255, 230, 185, 150, 120, 100

.text
.globl main
main:
  la   $a0, usage_arr
  li   $a1, 12
  jal  sum_rec

  addi $a0, $v0, 0
  li   $v0, 1
  syscall

  li   $v0, 10
  syscall

# sum_rec:
#   Tham so:
#     $a0 = dia chi phan tu dau
#     $a1 = so phan tu n >= 0
#   Tra ve: $v0 = tong n phan tu
#   Su dung: $t0, $a0, $a1
#   Moi loi goi n > 0 dung khung 8 byte
sum_rec:
  beq  $a1, $zero, RecBase

  addi $sp, $sp, -8
  sw   $ra, 4($sp)

  # Giu phan tu dau qua loi goi de quy
  lw   $t0, 0($a0)
  sw   $t0, 0($sp)

  # Tinh tong cac phan tu con lai
  addi $a0, $a0, 4
  addi $a1, $a1, -1
  jal  sum_rec

  lw   $t0, 0($sp)
  add  $v0, $t0, $v0

  lw   $ra, 4($sp)
  addi $sp, $sp, 8
  jr   $ra

RecBase:
  li   $v0, 0
  jr   $ra
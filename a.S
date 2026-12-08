/* 
  PCI XROMBAR sample firmware code
  32kb
  8086
*/
.code16
.section head,"ax"
.byte 0x55
.byte 0xAA
.section init_route,"ax"
  movw $0x114,%dx
  mov %cs:(2),%dx
  cmp $0x0114,%dx
  je initialize_l32
  lea initialize_h32,%ax
  add $32768,%ax
  jmp *%ax
.section codes,"ax"
initialize_l32:
    mov $0,%di
    mov $0,%si
    movw $0x13, %ax
    int $0x10

    movw $0xA000, %ax
    movw %ax, %es
    xorw %di, %di

    movw $64000, %cx
    movb $1, %al
0:
    stosb
    loop 0b
    lret
initialize_h32:
    mov $0,%di
    mov $0,%si
    movw $0x13, %ax
    int $0x10

    movw $0xA000, %ax
    movw %ax, %es
    xorw %di, %di

    movw $64000, %cx
    movb $1, %al

0:
    stosb
    lea 0b,%ax
    add $32768,%ax
    loop *%ax
    lret

#todo padding

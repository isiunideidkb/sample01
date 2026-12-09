/* 
  this is a unusable toy
  see 
  https://doc.coreboot.org/external_docs.html
  BIOS Boot Specification(1996)
  Plug and Play BIOS Specification(1994)
  UEFI Specification
  IA32 SDM
*/

/* 
  PCI XROMBAR sample firmware code for old bioses
  32kb
  8086
  JCC-series jmp the addr operand are encoded as RELATIVE
  do not use absolute jmp,if you really want absolute call, you should compare which 32kb space you're on.low 32kb or high 32kb?
  I don't how does the GAS encodes the operand,maybe "jmp*" for absolute "jmp symbol" for relative?(i guees)
see IA32 SDM
*/
.code16
.section head,"ax"
.byte 0x55
.byte 0xAA
.section codes,"ax"
initialize:
    mov $0,%di
    mov $0,%si
    movw $0x13, %ax 
    int $0x10 /* Here, BIOS may provides the interrupt call? */

    movw $0xA000, %ax
    movw %ax, %es
    xorw %di, %di

    movw $64000, %cx
    movb $1, %al
0:
    stosb
    loop 0b
    lret
#todo padding
.zero 32739
/* The above codes occupies 29 byte */

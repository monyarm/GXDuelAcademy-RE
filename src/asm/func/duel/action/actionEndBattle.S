.file "actionEndBattle.S"
.thumb
ActionEndBattle:
    ldr	r1, =UnkRam_02020C20
    movs	r0, #16
    ldrb	r2, [r1, #1]
    orr	r0, r2
    strb	r0, [r1, #1]
    movs	r2, #0
    movs	r0, #6
    strb	r0, [r1, #10]
    strb	r2, [r1, #11]
    ldr	r2, =Duelist
    ldr	r0, =0x00005630
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #10
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r1, =0x00005632
    add	r2, r2, r1
    ldr	r0, =0xFFFF807F
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =UnkRam_020214E0
    movs	r2, #145
    lsl	r2, r2, #4
    add	r1, r1, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

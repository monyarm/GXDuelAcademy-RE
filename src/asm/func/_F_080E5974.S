.file "_F_080E5974.S"
.thumb
F_080E5974:
    push	{r4, r5, r6, r7, lr}
    ldr	r7, =BaseMemoryAddr
    lsl	r5, r0, #3
    add	r5, r5, r0
    lsl	r5, r5, #2
    add	r5, r5, r7
    lsl	r4, r1, #3
    add	r4, r4, r1
    lsl	r4, r4, #2
    add	r4, r4, r7
    ldr	r2, =0x00004B08
    add	r4, r4, r2
    ldrb	r6, [r4, #0]
    lsl	r3, r6, #25
    add	r5, r5, r2
    lsr	r3, r3, #25
    movs	r2, #128
    neg	r2, r2
    ldrb	r6, [r5, #0]
    and	r2, r6
    orr	r2, r3
    strb	r2, [r5, #0]
    movs	r3, #240
    lsl	r3, r3, #3
    ldrh	r2, [r4, #0]
    and	r3, r2
    ldr	r2, =0xFFFFF87F
    ldrh	r6, [r5, #0]
    and	r2, r6
    orr	r2, r3
    strh	r2, [r5, #0]
    ldr	r4, [r4, #0]
    movs	r2, #254
    lsl	r2, r2, #10
    and	r4, r2
    ldr	r2, [r5, #0]
    ldr	r3, =0xFFFC07FF
    and	r2, r3
    orr	r2, r4
    str	r2, [r5, #0]
    movs	r2, #0
    mov	ip, r2
    movs	r2, #198
    ldr	r3, =UnkRam_02003858 - BaseMemoryAddr
    add	r4, r7, r3
    ldr	r5, =UnkRam_02003E88 - BaseMemoryAddr
    add	r3, r7, r5
    ldr	r6, =UnkRam_020044B8 - BaseMemoryAddr
    add	r5, r7, r6
    mul	r1, r2
    add	r6, r1, r5
    add	r7, r1, r3
    add	r1, r1, r4
    mul	r0, r2
    add	r5, r0, r5
    add	r3, r0, r3
    add	r2, r0, r4
.L_loop:
    ldrh	r0, [r1, #0]
    strh	r0, [r2, #0]
    ldrh	r0, [r7, #0]
    strh	r0, [r3, #0]
    ldrh	r0, [r6, #0]
    strh	r0, [r5, #0]
    add	r6, #2
    add	r7, #2
    add	r1, #2
    add	r5, #2
    add	r3, #2
    add	r2, #2
    movs	r0, #1
    add	ip, r0
    mov	r0, ip
    cmp	r0, #98
    ble	.L_loop
    bl	F_080E6EF8
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

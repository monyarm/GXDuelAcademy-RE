.file "_F_08028D9A.S"
.thumb
    ldr	r0, =0x02020630
    ldrh	r1, [r0, #2]
    lsr	r4, r1, #8
    lsl	r1, r1, #24
    lsr	r7, r1, #24
    movs	r1, #1
    sub	r4, r1, r4
    add	r3, r0, #0
    cmp	r7, #0
    beq	.L_skip
    ldr	r6, =0x00007FFF
    mov	r8, r6
    ldr	r0, =0x00002B08
    add	r1, r4, #0
    mul	r1, r0
    ldr	r0, =PlayerDuelData
    add	r0, #36
    add	r2, r1, r0
    lsl	r1, r4, #1
    add	r0, r3, #2
    add	r3, r1, r0
    ldr	r0, =0xFFFF8000
    mov	r9, r0
    add	r5, r7, #0
.L_loop:
    mov	r1, r8
    ldrh	r6, [r3, #0]
    and	r1, r6
    mov	r0, r9
    ldrh	r6, [r2, #0]
    and	r0, r6
    orr	r0, r1
    strh	r0, [r2, #0]
    add	r2, #80
    add	r3, #2
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop
.L_skip:
    ldr	r0, =0x00002B08
    add	r1, r4, #0
    mul	r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    movs	r0, #127
    and	r7, r0
    movs	r0, #128
    neg	r0, r0
    ldrb	r2, [r1, #27]
    and	r0, r2
    orr	r0, r7
    strb	r0, [r1, #27]
    ldr	r0, =0x0000F031
    bl	F_08026E2C
    ldr	r1, =0x02020630
    ldr	r3, =0x0000034E
    add	r2, r1, r3
    movs	r0, #4
    ldrb	r4, [r2, #0]
    orr	r0, r4
    strb	r0, [r2, #0]
    movs	r6, #211
    lsl	r6, r6, #2
    add	r1, r1, r6
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    b	F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.file "_F_08014AD4.S"
.thumb
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    bl	F_080152B0
.L_skip:
    movs	r5, #0
    ldr	r3, =0x00002B08
    ldr	r4, [sp, #56]
    add	r2, r4, #0
    mul	r2, r3
    ldr	r6, =PlayerDuelData
    add	r1, r2, r6
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_skip_2
    b	F_080152B0
.L_skip_2:
    ldr	r0, =card_stats
    mov	r9, r0
    add	r4, r6, #0
    mov	r8, r3
    add	r6, r1, #0
    ldr	r1, =0x00002924
    add	r0, r4, r1
    add	r3, r2, r0
.L_loop:
    ldrb	r2, [r3, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r9
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #17
    bne	.L_skip_3
    ldr	r0, [r7, #4]
    add	r0, #200
    str	r0, [r7, #4]
.L_skip_3:
    add	r3, #1
    add	r5, #1
    ldr	r0, [r6, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop
    b	F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

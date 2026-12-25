.file "moveFirstSpritesToBack.S"
.thumb
MoveFirstSpritesToBack:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    ldr	r1, =DuelFieldState
    ldrb	r2, [r1, #3]
    lsl	r0, r2, #29
    lsr	r0, r0, #30
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #0
    bge	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    cmp	r0, #2
    ble	.L_skip_4
    b	.L_skip_3
.L_skip_4:
    movs	r5, #0
    str	r5, [sp, #0]
    ldr	r1, =SysState
    movs	r6, #222
    lsl	r6, r6, #1
    add	r0, r1, r6
    ldr	r0, [r0, #0]
    movs	r2, #128
    lsl	r2, r2, #3
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    sub	r0, #1
    add	r7, r1, #0
    cmp	r5, r0
    blt	.L_skip_5
    b	.L_skip_3
.L_skip_5:
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r5, #0
    str	r5, [sp, #0]
    ldr	r0, =SysState
    movs	r6, #222
    lsl	r6, r6, #1
    add	r1, r0, r6
    ldr	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #3
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    sub	r0, #2
    cmp	r5, r0
    blt	.L_skip_7
    b	.L_skip_3
.L_skip_7:
    add	r7, r1, #0
    movs	r5, #24
    str	r5, [sp, #4]
    movs	r6, #16
    str	r6, [sp, #8]
    movs	r0, #8
    mov	ip, r0
.L_loop:
    ldr	r0, [r7, #0]
    ldr	r1, [sp, #0]
    lsl	r1, r1, #3
    mov	r8, r1
    add	r2, r0, r1
    ldr	r3, [r2, #0]
    ldr	r4, [r2, #4]
    mov	r5, ip
    add	r1, r0, r5
    ldr	r5, [r1, #0]
    ldr	r6, [r1, #4]
    str	r5, [sp, #12]
    str	r6, [sp, #16]
    ldrh	r6, [r2, #6]
    mov	r9, r6
    ldrh	r1, [r1, #6]
    mov	sl, r1
    ldr	r1, [sp, #8]
    add	r0, r0, r1
    ldr	r1, [r0, #4]
    ldr	r0, [r0, #0]
    str	r0, [r2, #0]
    str	r1, [r2, #4]
    ldr	r0, [r7, #0]
    mov	r5, ip
    add	r2, r0, r5
    ldr	r6, [sp, #4]
    add	r0, r0, r6
    ldr	r1, [r0, #4]
    ldr	r0, [r0, #0]
    str	r0, [r2, #0]
    str	r1, [r2, #4]
    ldr	r0, [r7, #0]
    ldr	r1, [sp, #8]
    add	r0, r0, r1
    str	r3, [r0, #0]
    str	r4, [r0, #4]
    ldr	r0, [r7, #0]
    add	r0, r0, r6
    ldr	r5, [sp, #12]
    ldr	r6, [sp, #16]
    str	r5, [r0, #0]
    str	r6, [r0, #4]
    ldr	r0, [r7, #0]
    add	r1, r0, r1
    add	r0, r8
    ldrh	r0, [r0, #6]
    strh	r0, [r1, #6]
    ldr	r0, [r7, #0]
    ldr	r6, [sp, #4]
    add	r1, r0, r6
    add	r0, ip
    ldrh	r0, [r0, #6]
    strh	r0, [r1, #6]
    ldr	r0, [r7, #0]
    add	r0, r8
    mov	r1, r9
    strh	r1, [r0, #6]
    ldr	r0, [r7, #0]
    add	r0, ip
    mov	r2, sl
    strh	r2, [r0, #6]
    add	r6, #16
    str	r6, [sp, #4]
    ldr	r5, [sp, #8]
    add	r5, #16
    str	r5, [sp, #8]
    movs	r6, #16
    add	ip, r6
    ldr	r0, [sp, #0]
    add	r0, #2
    str	r0, [sp, #0]
    ldr	r0, [r7, #0]
    movs	r1, #128
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    sub	r0, #2
    ldr	r2, [sp, #0]
    cmp	r2, r0
    blt	.L_loop
    b	.L_skip_3
    .ltorg
.L_skip_6:
    movs	r5, #222
    lsl	r5, r5, #1
    add	r6, r7, r5
    ldr	r0, [r6, #0]
    ldr	r1, [sp, #0]
    lsl	r1, r1, #3
    mov	r8, r1
    add	r2, r0, r1
    ldr	r4, [r2, #0]
    ldr	r5, [r2, #4]
    ldrh	r1, [r2, #6]
    mov	sl, r1
    ldr	r1, [sp, #0]
    add	r1, #1
    mov	r9, r1
    lsl	r3, r1, #3
    add	r0, r0, r3
    ldr	r1, [r0, #4]
    ldr	r0, [r0, #0]
    str	r0, [r2, #0]
    str	r1, [r2, #4]
    ldr	r0, [r6, #0]
    add	r0, r0, r3
    str	r4, [r0, #0]
    str	r5, [r0, #4]
    ldr	r0, [r6, #0]
    add	r3, r0, r3
    add	r0, r8
    ldrh	r0, [r0, #6]
    strh	r0, [r3, #6]
    ldr	r0, [r6, #0]
    add	r0, r8
    mov	r2, sl
    strh	r2, [r0, #6]
    mov	r5, r9
    str	r5, [sp, #0]
    ldr	r0, [r6, #0]
    movs	r6, #128
    lsl	r6, r6, #3
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    sub	r0, #1
    cmp	r5, r0
    blt	.L_skip_6
.L_skip_3:
    ldr	r0, =0x0000DFFF
    ldr	r1, =DuelFieldState
    ldrh	r1, [r1, #4]
    and	r0, r1
    ldr	r2, =DuelFieldState
    strh	r0, [r2, #4]
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg

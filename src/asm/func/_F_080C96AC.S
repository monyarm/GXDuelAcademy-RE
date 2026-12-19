.file "_F_080C96AC.S"
.thumb
F_080C96AC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r9, r1
    movs	r5, #0
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    mov	sl, r1
.L_loop_2:
    movs	r1, #8
    movs	r0, #5
    sub	r0, r0, r5
    lsl	r0, r0, #3
    cmp	r9, r0
    ble	.L_skip
    mov	r2, r9
    sub	r1, r2, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #18
    movs	r3, #128
    lsl	r3, r3, #12
    add	r0, r0, r3
    lsr	r1, r0, #16
.L_skip:
    movs	r6, #0
    lsl	r0, r5, #2
    add	r2, r5, #1
    mov	r8, r2
    mov	r3, sl
    add	r7, r3, r0
    lsl	r4, r1, #16
.L_loop:
    add	r0, r7, r6
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r3, #0
    lsr	r2, r4, #16
    cmp	r2, #239
    bhi	.L_skip_2
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, =0x00005E44
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    cmp	r0, #0
    bne	.L_skip_3
    movs	r3, #2
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    lsl	r0, r1, #30
    cmp	r0, #0
    bge	.L_skip_4
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r3, #3
    cmp	r0, #74
    bne	.L_skip_4
    movs	r3, #1
.L_skip_4:
    lsl	r0, r5, #1
    add	r0, r0, r5
    add	r0, #5
    lsl	r0, r0, #19
    orr	r0, r2
    movs	r2, #1
    and	r2, r3
    lsl	r2, r2, #3
    lsr	r1, r3, #1
    lsl	r1, r1, #7
    add	r2, r2, r1
    add	r2, #1
    ldr	r3, =0xFFFF8800
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r1, =0x000040C0
    bl	AddOamEntry
    movs	r0, #224
    lsl	r0, r0, #14
    add	r4, r4, r0
    add	r6, #1
    cmp	r6, #3
    ble	.L_loop
.L_skip_2:
    mov	r5, r8
    cmp	r5, #4
    ble	.L_loop_2
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg

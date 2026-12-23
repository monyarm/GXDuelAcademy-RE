.file "_F_080AAFC8.S"
.thumb
F_080AAFC8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    mov	r7, sp
    mov	r8, r0
    mov	r1, sp
    add	r0, r1, #0
    str	r0, [r7, #0]
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    add	r0, #1
    lsl	r1, r0, #1
    add	r0, r1, #0
    add	r0, #3
    lsr	r0, r0, #2
    lsl	r0, r0, #2
    mov	r2, sp
    sub	r2, r2, r0
    mov	sp, r2
    mov	r3, sp
    str	r3, [r7, #8]
    mov	r0, r8
    bl	FastClearMemory
    movs	r5, #0
    ldr	r6, =SaveData
    mov	r9, r6
.L_loop_4:
    ldr	r0, =card_total_number
    ldrh	r1, [r0, #0]
    add	r1, #1
    lsl	r1, r1, #1
    ldr	r0, [r7, #8]
    bl	FastClearMemory
    lsl	r1, r5, #3
    add	r0, r1, r5
    lsl	r2, r0, #2
    ldr	r3, =SaveData
    add	r0, r2, r3
    ldr	r6, =0x00004B08
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    movs	r3, #0
    mov	ip, r1
    add	r1, r5, #1
    str	r1, [r7, #4]
    cmp	r0, #0
    beq	.L_skip
    add	r2, r9
    mov	sl, r2
    movs	r0, #198
    mul	r0, r5
    ldr	r2, =SaveData + SaveData_main_decks
    add	r4, r0, r2
.L_loop:
    ldrh	r6, [r4, #0]
    lsl	r1, r6, #1
    ldr	r2, [r7, #8]
    add	r0, r2, r1
    ldrh	r2, [r0, #0]
    add	r2, #1
    strh	r2, [r0, #0]
    add	r1, r8
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    ldrh	r6, [r1, #0]
    cmp	r6, r0
    bcs	.L_skip_2
    strh	r2, [r1, #0]
.L_skip_2:
    add	r4, #2
    add	r3, #1
    ldr	r0, =0x00004B08
    add	r0, sl
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    cmp	r3, r0
    blt	.L_loop
.L_skip:
    movs	r3, #0
    mov	r1, ip
    add	r0, r1, r5
    lsl	r1, r0, #2
    ldr	r2, =SaveData
    add	r0, r1, r2
    ldr	r6, =0x00004B08
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #28
    mov	sl, r2
    cmp	r3, r0
    bge	.L_skip_3
    add	r1, r9
    str	r1, [r7, #12]
    movs	r0, #198
    mul	r0, r5
    ldr	r6, =SaveData + SaveData_side_decks
    add	r4, r0, r6
.L_loop_2:
    ldrh	r0, [r4, #0]
    lsl	r1, r0, #1
    ldr	r2, [r7, #8]
    add	r0, r2, r1
    ldrh	r2, [r0, #0]
    add	r2, #1
    strh	r2, [r0, #0]
    add	r1, r8
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    ldrh	r6, [r1, #0]
    cmp	r6, r0
    bcs	.L_skip_4
    strh	r2, [r1, #0]
.L_skip_4:
    add	r4, #2
    add	r3, #1
    ldr	r1, [r7, #12]
    ldr	r2, =0x00004B08
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #28
    cmp	r3, r0
    blt	.L_loop_2
.L_skip_3:
    movs	r3, #0
    mov	r6, ip
    add	r0, r6, r5
    lsl	r1, r0, #2
    mov	r2, sl
    add	r0, r1, r2
    ldr	r6, =0x00004B08
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #25
    cmp	r3, r0
    bge	.L_skip_5
    mov	r0, r9
    add	r6, r1, r0
    movs	r0, #198
    mul	r0, r5
    ldr	r1, =SaveData + SaveData_fusion_decks
    add	r4, r0, r1
.L_loop_3:
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #1
    ldr	r5, [r7, #8]
    add	r0, r5, r1
    ldrh	r2, [r0, #0]
    add	r2, #1
    strh	r2, [r0, #0]
    add	r1, r8
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    ldrh	r5, [r1, #0]
    cmp	r5, r0
    bcs	.L_skip_6
    strh	r2, [r1, #0]
.L_skip_6:
    add	r4, #2
    add	r3, #1
    ldr	r1, =0x00004B08
    add	r0, r6, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #25
    cmp	r3, r0
    blt	.L_loop_3
.L_skip_5:
    ldr	r5, [r7, #4]
    cmp	r5, #7
    bgt	.L_skip_7
    b	.L_loop_4
.L_skip_7:
    ldr	r2, [r7, #0]
    mov	sp, r2
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

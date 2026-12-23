.file "_F_0800169C.S"
.thumb
F_0800169C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r5, r2, #0
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    ldr	r0, =SysState
    movs	r1, #230
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	r8, r0
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldrh	r3, [r0, #4]
    cmp	r4, r3
    bcc	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    movs	r0, #172
    mul	r0, r4
    add	r0, #12
    mov	r1, r8
    add	r7, r1, r0
    ldr	r1, =dialog_sprite_layouts_table
    ldrh	r3, [r7, #0]
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldrh	r3, [r7, #4]
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	r9, r0
    add	r1, r7, #0
    add	r1, #170
    movs	r0, #1
    mov	sl, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    strh	r2, [r7, #2]
    ldrh	r1, [r7, #0]
    ldrh	r3, [r7, #4]
    str	r5, [sp, #0]
    add	r0, r4, #0
    bl	LoadLayerFace
    add	r6, r7, #0
    add	r6, #16
    add	r5, r7, #0
    add	r5, #164
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #16
    add	r0, r6, #0
    mov	r1, r9
    movs	r3, #1
    bl	ObjAnimeInit
    add	r1, r7, #0
    add	r1, #34
    movs	r4, #128
    ldrb	r0, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    add	r1, #1
    mov	r0, sl
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    add	r0, r6, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r6, #40
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #16
    add	r0, r6, #0
    mov	r1, r9
    movs	r3, #1
    bl	ObjAnimeInit
    add	r0, r7, #0
    add	r0, #74
    ldrb	r1, [r0, #0]
    orr	r4, r1
    strb	r4, [r0, #0]
    add	r1, r7, #0
    add	r1, #75
    mov	r0, sl
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldrh	r3, [r7, #14]
    cmp	r3, #6
    bne	.L_skip_4
    movs	r0, #2
    mov	r1, r8
    ldrh	r1, [r1, #6]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
.L_skip_4:
    ldrh	r1, [r7, #14]
    add	r0, r6, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldrh	r1, [r7, #14]
    add	r0, r6, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
.L_skip_6:
    add	r4, r7, #0
    add	r4, #36
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #16
    add	r0, r4, #0
    mov	r1, r9
    movs	r3, #1
    bl	ObjAnimeInit
    add	r1, r7, #0
    add	r1, #54
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    ldrh	r1, [r7, #12]
    add	r0, r4, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    bl	F_08001D7C
    strh	r0, [r7, #10]
.L_skip_2:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary

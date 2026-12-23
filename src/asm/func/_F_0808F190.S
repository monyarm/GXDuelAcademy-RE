.file "_F_0808F190.S"
.thumb
F_0808F190:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    ldr	r4, =Duelist
    movs	r3, #127
    and	r3, r5
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r6, r0, #17
    sub	r3, #100
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    cmp	r3, #26
    bhi	.L_skip
    ldr	r1, =token_records_lookup
    lsr	r0, r0, #13
    sub	r0, #16
    add	r0, r0, r1
    ldrh	r7, [r0, #12]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =card_stats
    lsl	r0, r6, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #23
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r7, r0, #1
.L_skip_2:
    movs	r2, #127
    and	r2, r5
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip_3
    ldr	r3, =token_records_lookup
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #13
    sub	r0, #16
    add	r0, r0, r3
    ldrh	r4, [r0, #14]
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r1, =card_stats
    lsl	r0, r6, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =CardStats_def_MASK
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r4, r0, #1
.L_skip_4:
    movs	r0, #14
    movs	r1, #2
    bl	InitTextCanvas8bpp
    add	r0, r6, #0
    bl	HasVariableAtkDef
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    add	r0, r6, #0
    bl	F_080DD924
    movs	r1, #1
    neg	r1, r1
    cmp	r0, r1
    beq	.L_skip_6
    add	r0, r6, #0
    bl	F_080DD924
    bl	F_08002CB0
    b	.L_skip_6
    .ltorg
.L_skip_5:
    add	r0, r7, #0
    add	r1, r4, #0
    bl	F_08002B88
.L_skip_6:
    ldr	r1, =0x00000C0C
    movs	r0, #0
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r1, =0x00000F0F
.L_skip_7:
    ldr	r0, =OBJ_VRAM + 0x7840
    bl	CopyTextToObj
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

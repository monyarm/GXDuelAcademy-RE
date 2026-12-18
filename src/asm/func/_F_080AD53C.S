.file "_F_080AD53C.S"
.thumb
F_080AD53C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #32
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r4, =VRAM + 0x8040
    movs	r1, #15
    and	r0, r1
    lsl	r1, r0, #4
    orr	r1, r0
    lsl	r2, r1, #8
    orr	r2, r1
    movs	r0, #15
.L_loop:
    strh	r2, [r4, #0]
    add	r4, #2
    sub	r0, #1
    cmp	r0, #0
    bge	.L_loop
    movs	r0, #0
    movs	r1, #0
.L_loop_2:
    cmp	r0, #13
    bgt	.L_skip
    strh	r2, [r4, #0]
    b	.L_skip_2
    .ltorg
.L_skip:
    strh	r1, [r4, #0]
.L_skip_2:
    add	r4, #2
    add	r0, #1
    cmp	r0, #15
    ble	.L_loop_2
    mov	r0, sp
    movs	r1, #32
    bl	FastClearMemory
    movs	r0, #0
    movs	r1, #7
    mov	r9, r1
    movs	r1, #1
    mov	ip, r1
    movs	r1, #11
    mov	r8, r1
.L_loop_4:
    movs	r3, #0
    add	r7, r0, #1
    mov	r1, r9
    sub	r6, r1, r0
    lsl	r5, r0, #2
.L_loop_3:
    cmp	r3, r6
    bge	.L_skip_3
    lsr	r0, r3, #31
    add	r0, r3, r0
    asr	r0, r0, #1
    add	r0, r5, r0
    mov	r1, sp
    add	r2, r1, r0
    add	r1, r3, #0
    mov	r0, ip
    and	r1, r0
    lsl	r1, r1, #2
    mov	r0, r8
    lsl	r0, r1
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_3:
    add	r3, #1
    cmp	r3, #7
    ble	.L_loop_3
    add	r0, r7, #0
    cmp	r0, #7
    ble	.L_loop_4
    add	r0, r4, #0
    mov	r1, sp
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	sp, #32
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    ldr	r0, [r2, #0]
    lsl	r0, r0, #21
    lsr	r4, r0, #21
    add	r0, r4, #0
    bl	F_080C07CC
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    movs	r3, #11
    ldr	r1, =CardListData
    ldr	r0, =0x0000E189
    add	r1, r1, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #8
    bne	.L_skip_4
    cmp	r2, #0
    beq	.L_skip_4
    add	r0, r2, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
.L_skip_4:
    lsl	r0, r3, #24
    lsr	r5, r0, #24
    movs	r1, #128
    lsl	r1, r1, #6
    add	r0, r1, #0
    orr	r5, r0
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_5
    ldr	r1, =BaseMemoryAddr
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =card_name_offsets_jp
    lsl	r2, r4, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldr	r0, =card_name_offsets - 0x4
    lsl	r2, r4, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_6:
    add	r3, r1, r0
    add	r4, r2, #0
    add	r0, r7, #0
    add	r1, r6, #0
    add	r2, r5, #0
    bl	F_080E03B8
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_7
    ldr	r1, =BaseMemoryAddr
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, =card_name_offsets_jp
    add	r0, r4, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_8
    .ltorg
.L_skip_7:
    ldr	r0, =card_name_offsets - 0x4
    add	r0, r4, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_8:
    add	r3, r1, r0
    add	r0, r7, #0
    add	r1, r6, #0
    movs	r2, #10
    bl	F_080E03B8
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

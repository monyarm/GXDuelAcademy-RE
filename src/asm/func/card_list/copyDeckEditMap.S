.file "copyDeckEditMap.S"
.thumb
CopyDeckEditMap:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #8
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r2, =CardListScreen
    ldr	r1, =bg_deck_edit_maps
    lsl	r0, r6, #2
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    movs	r0, #0
    movs	r1, #136
    lsl	r1, r1, #4
    add	r1, r1, r2
    mov	r8, r1
    movs	r7, #128
    lsl	r7, r7, #5
    add	r5, r7, #0
.L_loop_2:
    add	r4, r0, #1
    movs	r1, #29
.L_loop:
    ldrh	r7, [r3, #0]
    add	r0, r5, r7
    strh	r0, [r2, #0]
    add	r3, #2
    add	r2, #2
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    add	r2, #4
    add	r0, r4, #0
    cmp	r0, #19
    ble	.L_loop_2
    mov	r0, r8
    movs	r1, #128
    bl	FastClearMemory
    ldr	r3, =scene_card_list_filters_types
    ldr	r1, =0x00000F8C
    add	r1, r8
    movs	r0, #240
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #96
    bne	.L_skip
    cmp	r6, #4
    bgt	.L_skip
    cmp	r6, #2
    blt	.L_skip
    ldr	r3, =scene_card_list_filters
.L_skip:
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_unk_180C_0
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    movs	r1, #128
    lsl	r1, r1, #4
    add	r0, r2, r1
    movs	r1, #78
    str	r1, [sp, #0]
    str	r3, [sp, #4]
    movs	r1, #2
    movs	r2, #64
    movs	r3, #5
    bl	CardPileBackgroundLoad
.L_skip_2:
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_skip_3:
    add	sp, #8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

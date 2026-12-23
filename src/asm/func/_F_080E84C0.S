.file "_F_080E84C0.S"
.thumb
F_080E84C0:
    push	{r4, r5, r6, lr}
    ldr	r4, =REG_BG3HOFS
    ldr	r5, =ScreenWork
    ldrh	r3, [r5, #6]
    lsl	r2, r3, #23
    lsr	r1, r2, #23
    add	r1, #1
    ldr	r6, =0x000001FF
    add	r0, r6, #0
    and	r1, r0
    ldr	r0, =~ScreenWork_unk_6_0_MASK
    and	r0, r3
    orr	r0, r1
    strh	r0, [r5, #6]
    lsr	r2, r2, #24
    strh	r2, [r4, #0]
    ldr	r0, =SysState
    movs	r1, #249
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #18
    lsr	r0, r0, #24
    add	r6, r5, #0
    cmp	r0, #4
    beq	.L_skip
    cmp	r0, #4
    bgt	.L_skip_2
    cmp	r0, #3
    beq	.L_skip_3
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #5
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    b	.L_case_5
.L_skip_3:
    ldrh	r0, [r5, #8]
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    add	r4, r5, #0
    add	r4, #28
    movs	r1, #192
    lsl	r1, r1, #15
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    b	.L_skip_8
.L_skip:
    ldrh	r0, [r5, #8]
    cmp	r0, #0
    beq	.L_skip_9
    bl	DrawTitleMenu
.L_skip_9:
    ldrh	r0, [r5, #10]
    cmp	r0, #6
    bls	.L_skip_10
    b	.L_case_5
.L_skip_10:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case:
    ldr	r4, =ScreenWork + 0x1C
    movs	r1, #192
    lsl	r1, r1, #15
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r5, r4, #0
    add	r5, #20
    sub	r4, #28
    ldrh	r2, [r4, #12]
    lsr	r0, r2, #2
    movs	r1, #128
    sub	r1, r1, r0
    lsl	r1, r1, #16
    movs	r0, #48
    orr	r1, r0
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    ldr	r1, =REG_BG3VOFS
    ldrh	r4, [r4, #12]
    lsr	r0, r4, #3
    movs	r3, #164
    lsl	r3, r3, #1
    add	r0, r0, r3
    strh	r0, [r1, #0]
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r4, =ScreenWork + 0x1C
    movs	r1, #192
    lsl	r1, r1, #15
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, =0x00500030
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
.L_skip_8:
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    b	.L_case_5
    .ltorg
.L_case_3:
    ldr	r5, =ScreenWork
    ldrh	r6, [r5, #12]
    cmp	r6, #7
    bhi	.L_skip_11
    add	r4, r5, #0
    add	r4, #28
    lsl	r1, r6, #19
    movs	r0, #192
    lsl	r0, r0, #15
    add	r1, r1, r0
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
.L_skip_11:
    ldrh	r1, [r5, #12]
    cmp	r1, #13
    bhi	.L_skip_12
    add	r4, r5, #0
    add	r4, #48
    lsl	r1, r1, #19
    movs	r2, #160
    lsl	r2, r2, #15
    add	r1, r1, r2
    movs	r0, #48
    orr	r1, r0
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
.L_skip_12:
    ldr	r2, =REG_BG3VOFS
    ldrh	r3, [r5, #12]
    lsl	r1, r3, #3
    movs	r6, #164
    lsl	r6, r6, #1
    add	r0, r6, #0
    sub	r0, r0, r1
    strh	r0, [r2, #0]
    ldrh	r1, [r5, #12]
    ldrh	r0, [r5, #12]
    cmp	r0, #24
    bhi	.L_skip_13
    b	.L_case_5
.L_skip_13:
    add	r0, r5, #0
    add	r0, #68
    lsl	r1, r1, #19
    movs	r2, #248
    lsl	r2, r2, #16
    add	r1, r1, r2
    movs	r2, #88
    orr	r1, r2
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r0, =ScreenWork + 0x44
    movs	r1, #88
.L_skip_14:
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldr	r1, =REG_BG3VOFS
    ldr	r2, =ScreenWork
    ldrh	r3, [r2, #12]
    lsl	r0, r3, #1
    add	r0, #96
    strh	r0, [r1, #0]
    sub	r1, #4
    ldrh	r0, [r2, #12]
    sub	r0, #1
    lsl	r0, r0, #1
    strh	r0, [r1, #0]
    b	.L_case_5
    .ltorg
.L_case_7:
    ldr	r0, =ScreenWork
    ldrh	r0, [r0, #8]
    cmp	r0, #0
    bne	.L_skip_7
    movs	r5, #0
    movs	r6, #0
.L_loop:
    ldr	r4, =ScreenWork + 0x1C
    add	r4, r6, r4
    add	r0, r4, #0
    ldr	r1, =ui_title_menu_buttons_layout
    movs	r2, #128
    lsl	r2, r2, #18
    movs	r3, #1
    bl	ObjAnimeInit
    lsl	r1, r5, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    movs	r0, #1
    ldrb	r1, [r4, #19]
    orr	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r4, #19]
    add	r6, #20
    add	r5, #1
    cmp	r5, #2
    ble	.L_loop
    b	.L_case_5
    .ltorg
.L_skip_7:
    bl	DrawTitleMenu
    b	.L_case_5
.L_skip_5:
    ldrh	r2, [r5, #14]
    cmp	r2, #0
    beq	.L_skip_15
    ldrh	r0, [r5, #18]
    add	r1, r0, #1
    strh	r1, [r5, #18]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #12
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #11
    bne	.L_case_5
    ldrb	r1, [r5, #16]
    lsr	r0, r1, #2
    add	r0, #1
    lsl	r0, r0, #2
    movs	r4, #3
    movs	r3, #3
    add	r2, r3, #0
    and	r2, r1
    orr	r2, r0
    strb	r2, [r5, #16]
    lsl	r0, r2, #24
    lsr	r0, r0, #26
    cmp	r0, #16
    bls	.L_skip_16
    add	r0, r2, #0
    and	r0, r3
    add	r0, #1
    and	r0, r4
    movs	r3, #0
    strb	r0, [r5, #16]
    cmp	r0, #2
    bls	.L_skip_17
    strb	r3, [r5, #16]
    ldrb	r0, [r5, #20]
    lsl	r1, r0, #30
    lsr	r1, r1, #30
    add	r1, #1
    and	r1, r4
    movs	r2, #4
    neg	r2, r2
    and	r2, r0
    orr	r2, r1
    strb	r2, [r5, #20]
.L_skip_17:
    strh	r3, [r5, #14]
.L_skip_16:
    movs	r0, #160
    lsl	r0, r0, #19
    ldrb	r3, [r6, #16]
    lsl	r2, r3, #30
    lsr	r2, r2, #30
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r2, r1, #4
    add	r1, r1, r2
    lsl	r1, r1, #6
    lsr	r3, r3, #2
    lsl	r2, r3, #1
    add	r2, r2, r3
    lsl	r2, r2, #6
    ldr	r3, =bg_title_scenery_palettes
    add	r2, r2, r3
    add	r1, r1, r2
    movs	r2, #192
    bl	LoadDataInWordChuncks
    movs	r0, #0
    strh	r0, [r6, #18]
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldrh	r0, [r5, #18]
    add	r1, r0, #1
    strh	r1, [r5, #18]
    lsl	r0, r0, #16
    movs	r1, #150
    lsl	r1, r1, #18
    cmp	r0, r1
    bls	.L_case_5
    movs	r0, #1
    strh	r0, [r5, #14]
    strh	r2, [r5, #18]
.L_case_5:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0

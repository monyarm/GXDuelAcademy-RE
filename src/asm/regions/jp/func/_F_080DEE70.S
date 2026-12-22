.file "_F_080DEE70.S"
.thumb
.balign 4
F_080DEE70:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    ldr	r3, .L_data_1
    movs	r0, #255
    add	r1, r5, #0
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_data_2
    ldrh	r2, [r3, #8]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #8]
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #10
    ldr	r1, [r3, #8]
    ldr	r2, .L_data_3
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #8]
    movs	r2, #2
    neg	r2, r2
    ldrb	r6, [r3, #16]
    and	r2, r6
    movs	r0, #125
    neg	r0, r0
    ldrb	r1, [r3, #15]
    and	r0, r1
    movs	r1, #127
    and	r0, r1
    strb	r0, [r3, #15]
    movs	r0, #3
    neg	r0, r0
    and	r2, r0
    strb	r2, [r3, #16]
    ldrh	r2, [r3, #8]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    lsl	r1, r1, #3
    ldr	r6, .L_data_4
    add	r0, r6, #0
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_data_5
    ldrh	r2, [r3, #10]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #10]
    ldr	r1, [r3, #8]
    lsl	r1, r1, #14
    lsr	r1, r1, #24
    lsl	r1, r1, #19
    lsr	r2, r1, #16
    movs	r0, #15
    and	r2, r0
    lsl	r2, r2, #4
    ldrb	r6, [r3, #11]
    and	r0, r6
    orr	r0, r2
    strb	r0, [r3, #11]
    lsr	r1, r1, #20
    movs	r0, #63
    and	r1, r0
    sub	r0, #127
    ldrb	r2, [r3, #12]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #12]
    ldr	r0, [r3, #0]
    cmp	r0, #0
    beq	.L_loc_3
    add	r6, r0, #0
    cmp	r4, #0
    ble	.L_loc_3
    lsl	r5, r5, #6
.L_loc_2:
    add	r0, r6, #0
    add	r1, r5, #0
    bl	FastClearMemory
    add	r6, r6, r5
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loc_2
.L_loc_3:
    ldr	r2, .L_data_1
    ldr	r1, .L_data_6
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    neg	r0, r0
    lsr	r0, r0, #31
    movs	r1, #2
    neg	r1, r1
    ldrb	r3, [r2, #8]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r2, #8]
    ldr	r3, .L_data_7
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000
.L_data_1:
    .word TextState
.L_data_2:
    .word 0xFFFFFC03
.L_data_3:
    .word 0xFFFC03FF
.L_data_4:
    .word TextState_unk_8_0_MASK
.L_data_5:
    .word 0xFFFFF003
.L_data_6:
    .word SaveData
.L_data_7:
    .word font_desc_glyphs

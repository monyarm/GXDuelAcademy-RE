.file "selectTargetNinjitsuArtOfTransformation.S"
.thumb
.balign 4
SelectTargetNinjitsuArtOfTransformation:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #256
    add	r6, r0, #0
    ldr	r0, .L_data_1
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_loc_2
    movs	r0, #224
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loc_3
    ldr	r1, .L_data_2
    mov	r8, r1
    ldr	r0, .L_data_3
    add	r0, r8
    ldrb	r7, [r0, #0]
    add	r0, r6, #0
    add	r1, r7, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_loc_3
    movs	r4, #127
    add	r1, r7, #0
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r7, #7
    ldr	r5, .L_data_4
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r8
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #28
    lsr	r1, r1, #28
    add	r0, r6, #0
    bl	F_08051650
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r1, r2, #24
    and	r4, r1
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    lsr	r2, r2, #31
    mul	r2, r5
    add	r1, r1, r2
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    lsr	r2, r2, #17
    add	r1, r7, #0
    bl	F_080184EC
    movs	r0, #1
    b	.L_loc_4
.L_data_1:
    .word EffectContext
.L_data_2:
    .word Duelist
.L_data_3:
    .word 0x00005668
.L_data_4:
    .word DUELIST_SIZE
.L_loc_2:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
    ldr	r1, .L_data_5
    ldr	r0, .L_data_6
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, .L_data_7
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
.L_loc_3:
    movs	r0, #0
.L_loc_4:
    add	sp, #256
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.L_data_5:
    .word str_select_5_s_7_to_offer
.L_data_6:
    .word 0x00002F4A
.L_data_7:
    .word 0xFFFC03FF

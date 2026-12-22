.file "_F_080293DC.S"
.thumb
.balign 4
F_080293DC:
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .word UnkRam_02020630
.L_loc_2:
    push	{lr}
    ldr	r0, .L_data_1
    ldr	r1, .L_data_2
    bl	FastClearMemory
    ldr	r0, .L_data_3
    ldr	r1, .L_data_4
    movs	r2, #0
    bl	F_080DC3C4
    ldr	r1, .L_data_5
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    pop	{r0}
    bx	r0
.L_data_1:
    .word UnkRam_02020630
.L_data_2:
    .word 0x000005E4
.L_data_3:
    .word UnkRam_02020C90
.L_data_4:
    .word DispatchDuelCommands + 0x1
.L_data_5:
    .word SysState

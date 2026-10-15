.file "_F_08054C00.S"
.thumb
    push	{r4, r5, lr}
    sub	sp, #192
    add	r4, r0, #0
    ldr	r1, =EffectContext
    movs	r2, #248
    lsl	r2, r2, #3
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    add	r5, r1, #0
    cmp	r0, #5
    bls	.L_skip
    b	.L_skip_5
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
    ldr	r0, =str_select_monster_to_destroy
    bl	AskQuestion
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r3
    b	.L_skip_4
    .ltorg
.L_case_2:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r5, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC03FF
    and	r1, r2
    str	r1, [r0, #0]
.L_loop:
    movs	r0, #0
    b	.L_skip_6
    .ltorg
.L_skip_2:
    ldr	r0, =0x00E000E0
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loop
    movs	r0, #3
    bl	F_080E6D88
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r1, =str_select_6_d_7_monsters_to_remove_from_the
    ldr	r2, =0x000007C2
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #22
    lsr	r2, r2, #24
    mov	r0, sp
    bl	F_080E1FF0
    mov	r0, sp
    bl	AskQuestion
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r2, =0x00001490
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r3
    b	.L_skip_4
    .ltorg
.L_case_5:
    ldr	r2, =0x000007C2
    add	r3, r5, r2
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    sub	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
.L_skip_3:
    movs	r0, #248
    lsl	r0, r0, #3
    add	r3, r5, r0
    ldr	r2, [r3, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_loop
    .ltorg
.L_case_6:
    ldr	r1, =0x000007C2
    add	r0, r5, r1
    ldrh	r2, [r0, #0]
    movs	r0, #255
    lsl	r0, r0, #2
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_5
    add	r4, sp, #64
    ldr	r1, =str_there_are_6_d_7_remaining
    lsl	r2, r2, #22
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	F_080E1FF0
    add	r0, r4, #0
    bl	AskQuestion
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r5, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #4
.L_skip_4:
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #1
.L_skip_6:
    add	sp, #192
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    .hword 0xB530
    .hword 0x1C04
    .hword 0x480E
    .hword 0x21F8
    .hword 0x00C9
    .hword 0x1845
    .hword 0x682A
    .hword 0x0390
    .hword 0x0E00
    .hword 0x2800
    .hword 0xD11A
    .hword 0x480B
    .hword 0xF7B4
    .hword 0xFCB8
    .hword 0x2010
    .hword 0x4240
    .hword 0x7A21
    .hword 0x4008
    .hword 0x7220
    .hword 0x682A
    .hword 0x0391
    .hword 0x0E09
    .hword 0x3101
    .hword 0x20FF
    .hword 0x4001
    .hword 0x0289
    .hword 0x4804
    .hword 0x4010
    .hword 0x4308
    .hword 0x6028
    .hword 0xE019
    .hword 0x0000
    .hword 0xFD00
    .hword 0x0201
    .hword 0x98E0
    .hword 0x0946
    .hword 0x03FF
    .hword 0xFFFC
    .hword 0x4906
    .hword 0x20A4
    .hword 0x0040
    .hword 0x1809
    .hword 0x2002
    .hword 0x8809
    .hword 0x4008
    .hword 0x2800
    .hword 0xD106
    .hword 0x20E0
    .hword 0x0300
    .hword 0xF7B4
    .hword 0xF93B
    .hword 0xE004
    .hword 0x0040
    .hword 0x0300
    .hword 0x4803
    .hword 0x4002
    .hword 0x602A
    .hword 0x2000
    .hword 0xBC30
    .hword 0xBC02
    .hword 0x4708
    .hword 0x0000
    .hword 0x03FF
    .hword 0xFFFC

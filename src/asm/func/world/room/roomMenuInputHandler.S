.file "roomMenuInputHandler.S"
.thumb
RoomMenuInputHandler:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    ldr	r3, =room_menu_options
    ldr	r0, =UnkRam_03002EC0
    movs	r1, #36
    ldrsh	r2, [r0, r1]
    ldr	r1, =RoomState
    movs	r4, #164
    lsl	r4, r4, #1
    add	r1, r1, r4
    ldrh	r4, [r1, #0]
    lsl	r0, r4, #2
    add	r0, r0, r4
    sub	r0, #1
    add	r2, r2, r0
    add	r2, r2, r3
    ldrb	r0, [r2, #0]
    sub	r0, #1
    cmp	r0, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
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
.L_case:
    ldr	r0, =SysState
    movs	r1, #249
    lsl	r1, r1, #1
    add	r2, r0, r1
    ldr	r0, =0xFFFFC03F
    ldrh	r3, [r2, #0]
    and	r0, r3
    movs	r4, #144
    lsl	r4, r4, #2
    add	r1, r4, #0
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    .hword 0x4805
    movs	r1, #249
    lsl	r1, r1, #1
    add	r2, r0, r1
    ldr	r0, =0xFFFFC03F
    ldrh	r3, [r2, #0]
    and	r0, r3
    movs	r4, #160
    lsl	r4, r4, #2
    add	r1, r4, #0
    b	.L_skip_3
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_case_2:
    .hword 0x204F
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_4
    ldr	r1, =SaveData
    ldr	r2, =UnkRam_0200384D - SaveData
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #30
    add	r4, r0, #1
    movs	r5, #0
    cmp	r4, #2
    bhi	.L_skip_5
    add	r2, r1, #0
    ldr	r6, =UnkRam_03001966
    movs	r7, #91
.L_loop:
    ldr	r3, =0x00003844
    add	r0, r2, r3
    ldr	r0, [r0, #0]
    add	r1, r4, #0
    str	r2, [sp, #0]
    bl	F_080E6670
    ldr	r2, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_6
    lsl	r0, r0, #3
    add	r0, r0, r2
    ldr	r1, =0x00004F08
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #28
    lsr	r0, r1, #28
    cmp	r0, #3
    bne	.L_skip_7
    movs	r0, #90
    strh	r0, [r6, #0]
    cmp	r5, #2
    bcs	.L_skip_6
    movs	r5, #2
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    lsr	r0, r1, #28
    cmp	r0, #1
    beq	.L_skip_8
    lsr	r0, r1, #28
    cmp	r0, #2
    bne	.L_skip_6
.L_skip_8:
    strh	r7, [r6, #0]
    cmp	r5, #1
    bcs	.L_skip_6
    movs	r5, #1
.L_skip_6:
    add	r4, #1
    cmp	r4, #2
    bls	.L_loop
.L_skip_5:
    cmp	r5, #0
    beq	.L_skip_4
    bl	F_0809E254
    ldr	r0, =SysState
    movs	r3, #249
    lsl	r3, r3, #1
    add	r2, r0, r3
    ldr	r0, =0xFFFFC03F
    ldrh	r4, [r2, #0]
    and	r0, r4
    movs	r1, #192
    b	.L_skip_3
    .ltorg
.L_skip_4:
    .hword 0xF047
    .ifdef REGION_JP
    .hword 0xFD34, 0x4915
    .else
    .hword 0xFD76, 0x4915   @ ldc2l	9, cr4, [r6, #-42]!	@ 0xffffffd6	@ <UNPREDICTABLE>
    .endif
    ldr	r0, =0x0000384D
    add	r2, r1, r0
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #26
    lsr	r0, r0, #30
    cmp	r0, #1
    bhi	.L_skip_9
    add	r5, r1, #0
    ldr	r0, =0x0000613C
    add	r4, r5, r0
    add	r6, r2, #0
.L_loop_2:
    bl	F_080E67A4
    ldr	r2, =0x00004CE8
    add	r1, r5, r2
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_10
    movs	r0, #1
    ldrb	r3, [r4, #0]
    orr	r0, r3
    strb	r0, [r4, #0]
    movs	r0, #22
    movs	r1, #1
    bl	F_080E6CAC
.L_skip_10:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #26
    lsr	r0, r0, #30
    cmp	r0, #1
    bls	.L_loop_2
.L_skip_9:
    ldr	r0, =SysState
    movs	r3, #249
    lsl	r3, r3, #1
    add	r2, r0, r3
    ldr	r0, =0xFFFFC03F
    ldrh	r4, [r2, #0]
    and	r0, r4
    movs	r3, #192
    lsl	r3, r3, #2
    b	.L_skip_11
    .hword 0x0000
    lsl	r0, r0, #8
    .ltorg
.L_case_4:
    .hword 0x4804
    movs	r4, #249
    lsl	r4, r4, #1
    add	r2, r0, r4
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #176
    lsl	r3, r3, #2
    b	.L_skip_11
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_case_5:
    .hword 0x4808
    movs	r4, #249
    lsl	r4, r4, #1
    add	r2, r0, r4
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #176
    lsl	r3, r3, #3
.L_skip_11:
    add	r1, r3, #0
.L_skip_3:
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_2:
    movs	r0, #1
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg

.file "_F_080C3CF4.S"
.thumb
F_080C3CF4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r7, #0
    movs	r6, #0
    movs	r0, #129
    lsl	r0, r0, #7
    mov	sl, r0
    ldr	r1, =UnkRam_02019D50
    mov	r9, r1
    movs	r2, #120
    mov	r8, r2
.L_loop:
    movs	r5, #232
    lsl	r5, r5, #14
    mov	r0, r8
    orr	r5, r0
    lsl	r4, r6, #2
    mov	r1, r9
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #29
    lsr	r2, r2, #23
    add	r2, r4, r2
    movs	r0, #160
    lsl	r0, r0, #3
    add	r2, r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r5, #0
    mov	r1, sl
    bl	AddOamEntry
    mov	r1, r9
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #29
    lsr	r0, r0, #23
    add	r4, r4, r0
    movs	r2, #162
    lsl	r2, r2, #3
    add	r4, r4, r2
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    add	r0, r5, #0
    mov	r1, sl
    add	r2, r4, #0
    bl	AddOamEntry
    movs	r0, #32
    add	r8, r0
    add	r6, #1
    cmp	r6, #3
    ble	.L_loop
    ldr	r1, =UnkRam_02019D50
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #29
    lsr	r0, r0, #29
    add	r2, r1, #0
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
    movs	r1, #253
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #4
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r4, =UnkRam_02019D50
    movs	r0, #24
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =0x0056008E
    movs	r1, #128
    lsl	r1, r1, #8
    ldr	r2, =0x0000270C
    movs	r3, #128
    lsl	r3, r3, #5
    bl	AddFlippedOamEntry
.L_skip_4:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #27
    lsr	r0, r0, #30
    cmp	r0, #2
    bhi	.L_skip_3
    ldr	r0, =0x005600D2
    movs	r1, #128
    lsl	r1, r1, #8
    ldr	r2, =0x0000270C
    bl	AddOamEntry
.L_skip_3:
    movs	r6, #0
    ldr	r1, =UnkRam_02019D50
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #27
    lsr	r0, r0, #30
    cmp	r6, r0
    bgt	.L_skip_5
    add	r5, r1, #0
    movs	r4, #162
.L_loop_2:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #30
    movs	r1, #3
    sub	r1, r1, r0
    lsl	r0, r1, #3
    add	r0, r0, r1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r0, r0, r4
    movs	r1, #156
    lsl	r1, r1, #15
    orr	r0, r1
    ldr	r1, =0x0000270D
    add	r2, r6, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #128
    lsl	r1, r1, #8
    bl	AddOamEntry
    add	r4, #9
    add	r6, #1
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #27
    lsr	r0, r0, #30
    cmp	r6, r0
    ble	.L_loop_2
.L_skip_5:
    ldr	r4, =UnkRam_02019D54
    ldr	r1, =0x004E00A8
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    movs	r6, #0
    sub	r1, r4, #4
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #27
    lsr	r0, r0, #30
    cmp	r6, r0
    ble	.L_skip_6
    b	.L_return
.L_skip_6:
    add	r5, r4, #0
    add	r4, r1, #0
.L_loop_3:
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r6, #1
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #30
    cmp	r6, r0
    ble	.L_loop_3
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #26
    lsr	r7, r0, #31
    movs	r0, #1
    add	r2, r0, #0
    bic	r2, r7
    add	r7, r2, #0
    movs	r6, #0
    lsl	r0, r7, #3
    sub	r0, r0, r7
    lsl	r0, r0, #2
    sub	r0, r0, r7
    add	r5, r0, #0
    add	r5, #133
    lsl	r4, r7, #4
.L_loop_4:
    movs	r0, #172
    lsl	r0, r0, #15
    orr	r0, r5
    movs	r1, #200
    lsl	r1, r1, #3
    add	r2, r4, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r5, #32
    add	r4, #4
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_4
    movs	r0, #1
    add	r2, r0, #0
    bic	r2, r7
    add	r7, r2, #0
    movs	r6, #0
    lsl	r0, r7, #3
    sub	r0, r0, r7
    lsl	r0, r0, #2
    sub	r0, r0, r7
    add	r5, r0, #0
    add	r5, #133
    lsl	r4, r7, #4
.L_loop_5:
    movs	r0, #172
    lsl	r0, r0, #15
    orr	r0, r5
    movs	r1, #164
    lsl	r1, r1, #4
    add	r2, r4, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r5, #32
    add	r4, #4
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_5
    b	.L_return
.L_case_3:
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #25
    lsr	r7, r0, #31
    b	.L_skip_2
.L_case_4:
    ldrb	r2, [r2, #0]
    lsr	r7, r2, #7
    b	.L_skip_2
.L_case_5:
    ldrb	r2, [r2, #1]
    lsl	r0, r2, #31
    lsr	r7, r0, #31
    movs	r0, #1
    add	r2, r0, #0
    bic	r2, r7
    add	r7, r2, #0
    movs	r6, #0
    movs	r0, #52
    mul	r0, r7
    add	r5, r0, #0
    add	r5, #121
    lsl	r4, r7, #4
.L_loop_6:
    movs	r0, #172
    lsl	r0, r0, #15
    orr	r0, r5
    movs	r1, #208
    lsl	r1, r1, #3
    add	r2, r4, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r5, #32
    add	r4, #4
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_6
    movs	r0, #1
    add	r2, r0, #0
    bic	r2, r7
    add	r7, r2, #0
    movs	r6, #0
    movs	r0, #52
    mul	r0, r7
    add	r5, r0, #0
    add	r5, #121
    lsl	r4, r7, #4
.L_loop_7:
    movs	r0, #172
    lsl	r0, r0, #15
    orr	r0, r5
    movs	r1, #168
    lsl	r1, r1, #4
    add	r2, r4, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r5, #32
    add	r4, #4
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_7
    b	.L_return
.L_skip_2:
    movs	r0, #1
    add	r2, r0, #0
    bic	r2, r7
    add	r7, r2, #0
    movs	r6, #0
    movs	r0, #52
    mul	r0, r7
    add	r5, r0, #0
    add	r5, #121
    lsl	r4, r7, #4
.L_loop_8:
    movs	r0, #172
    lsl	r0, r0, #15
    orr	r0, r5
    movs	r1, #216
    lsl	r1, r1, #3
    add	r2, r4, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r5, #32
    add	r4, #4
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_8
    movs	r0, #1
    add	r2, r0, #0
    bic	r2, r7
    add	r7, r2, #0
    movs	r6, #0
    movs	r0, #52
    mul	r0, r7
    add	r5, r0, #0
    add	r5, #121
    lsl	r4, r7, #4
.L_loop_9:
    movs	r0, #172
    lsl	r0, r0, #15
    orr	r0, r5
    movs	r1, #172
    lsl	r1, r1, #4
    add	r2, r4, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r5, #32
    add	r4, #4
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_9
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0

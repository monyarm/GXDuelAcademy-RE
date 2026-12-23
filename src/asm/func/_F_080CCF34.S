.file "_F_080CCF34.S"
.thumb
F_080CCF34:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    ldr	r5, =SaveData + SaveData_packs + 0xC0
    add	r3, r5, #0
    add	r3, #36
    movs	r0, #143
    lsl	r0, r0, #2
    add	r4, r5, r0
    movs	r2, #0
    ldr	r1, =0xFFFFB338
    add	r6, r5, r1
    movs	r1, #0
.L_loop:
    add	r0, r5, r2
    strb	r1, [r0, #0]
    add	r2, #1
    cmp	r2, #31
    bls	.L_loop
    add	r2, r5, #0
    add	r2, #32
    movs	r0, #4
    neg	r0, r0
    ldrb	r7, [r2, #0]
    and	r0, r7
    movs	r1, #61
    neg	r1, r1
    and	r0, r1
    movs	r1, #48
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r2, #1
    movs	r0, #15
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #113
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, [r5, #32]
    ldr	r1, =0xFC007FFF
    and	r0, r1
    str	r0, [r5, #32]
    movs	r2, #0
    movs	r5, #2
    neg	r5, r5
    mov	r9, r5
    movs	r7, #3
    neg	r7, r7
    mov	r8, r7
    movs	r0, #5
    neg	r0, r0
    mov	sl, r0
    ldr	r1, =0xFFFFFE07
    mov	ip, r1
    ldr	r7, =0x0000FFFF
    add	r5, r7, #0
    movs	r1, #0
.L_loop_2:
    mov	r0, r9
    ldrb	r7, [r3, #0]
    and	r0, r7
    mov	r7, r8
    and	r0, r7
    mov	r7, sl
    and	r0, r7
    strb	r0, [r3, #0]
    mov	r0, ip
    ldrh	r7, [r3, #0]
    and	r0, r7
    strh	r0, [r3, #0]
    ldrh	r0, [r3, #2]
    orr	r0, r5
    strh	r0, [r3, #2]
    strh	r1, [r3, #4]
    strh	r1, [r3, #6]
    strh	r1, [r3, #8]
    strh	r1, [r3, #10]
    add	r3, #12
    add	r2, #1
    cmp	r2, #35
    bls	.L_loop_2
    movs	r2, #0
    ldr	r0, =SaveData
    ldr	r7, =SaveData_unk_4E9C
    add	r1, r0, r7
    movs	r7, #3
.L_loop_3:
    movs	r0, #0
    strb	r0, [r1, #0]
    add	r1, #4
    add	r2, #1
    cmp	r2, #25
    bls	.L_loop_3
    movs	r2, #0
    ldr	r0, =0x0000017F
    mov	sl, r0
    movs	r1, #125
    neg	r1, r1
    mov	r9, r1
    ldr	r3, =0xFFFFF07F
    mov	ip, r3
    movs	r5, #113
    neg	r5, r5
    mov	r8, r5
    add	r5, #111
.L_loop_4:
    movs	r3, #0
    strh	r3, [r4, #0]
    movs	r0, #3
    ldrb	r7, [r4, #2]
    orr	r0, r7
    mov	r1, r9
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r4, #2]
    mov	r0, ip
    ldrh	r7, [r4, #2]
    and	r0, r7
    movs	r7, #208
    lsl	r7, r7, #4
    add	r1, r7, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    mov	r0, r8
    ldrb	r1, [r4, #3]
    and	r0, r1
    movs	r1, #127
    and	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r7, [r4, #4]
    and	r0, r7
    strb	r0, [r4, #4]
    movs	r0, #15
    ldrh	r1, [r4, #4]
    and	r0, r1
    strh	r0, [r4, #4]
    add	r0, r5, #0
    ldrb	r7, [r4, #6]
    and	r0, r7
    strb	r0, [r4, #6]
    movs	r0, #1
    ldrh	r1, [r4, #6]
    and	r0, r1
    strh	r0, [r4, #6]
    add	r4, #8
    add	r2, #1
    cmp	r2, sl
    bls	.L_loop_4
    ldr	r2, =0x00005B04
    add	r0, r6, r2
    strh	r3, [r0, #0]
    ldr	r5, =0x00005B06
    add	r0, r6, r5
    strh	r3, [r0, #0]
    ldr	r7, =0x00004F04
    add	r1, r6, r7
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #0]
    movs	r2, #0
    movs	r1, #0
    ldr	r3, =0x00005B08
    add	r0, r6, r3
.L_loop_5:
    strh	r1, [r0, #0]
    add	r0, #2
    add	r2, #1
    cmp	r2, #11
    bls	.L_loop_5
    movs	r2, #0
    ldr	r0, =SaveData
    movs	r5, #2
    neg	r5, r5
    movs	r4, #3
    neg	r4, r4
    movs	r3, #5
    neg	r3, r3
    ldr	r7, =SaveData_unk_5B20
    add	r1, r0, r7
.L_loop_6:
    add	r0, r5, #0
    ldrb	r7, [r1, #0]
    and	r0, r7
    and	r0, r4
    and	r0, r3
    strb	r0, [r1, #0]
    add	r1, #4
    add	r2, #1
    cmp	r2, #200
    bls	.L_loop_6
    movs	r2, #0
    movs	r0, #2
    neg	r0, r0
    mov	r8, r0
    movs	r5, #3
    neg	r5, r5
    movs	r4, #5
    neg	r4, r4
    ldr	r0, =SaveData
    movs	r3, #7
    ldr	r7, =SaveData_card_counts
    add	r1, r0, r7
.L_loop_7:
    mov	r0, r8
    ldrb	r7, [r1, #0]
    and	r0, r7
    and	r0, r5
    and	r0, r4
    strb	r0, [r1, #0]
    add	r0, r3, #0
    ldrh	r7, [r1, #0]
    and	r0, r7
    strh	r0, [r1, #0]
    add	r1, #4
    add	r2, #1
    cmp	r2, #39
    bls	.L_loop_7
    ldr	r0, =0x00006164
    add	r1, r6, r0
    movs	r4, #7
    add	r0, r4, #0
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r3, =0x00006168
    add	r2, r6, r3
    add	r0, r4, #0
    ldrh	r5, [r2, #0]
    and	r0, r5
    movs	r1, #80
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r7, =0x00006170
    add	r1, r6, r7
    add	r0, r4, #0
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    add	r3, #12
    add	r2, r6, r3
    add	r0, r4, #0
    ldrh	r5, [r2, #0]
    and	r0, r5
    movs	r1, #88
    orr	r0, r1
    strh	r0, [r2, #0]
    add	r7, #16
    add	r2, r6, r7
    add	r0, r4, #0
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strh	r0, [r2, #0]
    add	r3, #4
    add	r2, r6, r3
    add	r0, r4, #0
    ldrh	r5, [r2, #0]
    and	r0, r5
    strh	r0, [r2, #0]
    movs	r3, #1
    ldrb	r0, [r2, #0]
    orr	r0, r3
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
    sub	r7, #4
    add	r2, r6, r7
    add	r0, r4, #0
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r5, #180
    lsl	r5, r5, #2
    add	r1, r5, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldrb	r0, [r2, #0]
    orr	r0, r3
    movs	r5, #2
    orr	r0, r5
    strb	r0, [r2, #0]
    sub	r7, #52
    add	r1, r6, r7
    ldrh	r0, [r1, #0]
    and	r4, r0
    movs	r0, #120
    orr	r4, r0
    strh	r4, [r1, #0]
    ldrb	r2, [r1, #0]
    orr	r3, r2
    orr	r3, r5
    strb	r3, [r1, #0]
    bl	F_080CE838
    ldr	r1, =0xFFFF0000
    ldr	r0, [sp, #0]
    and	r0, r1
    movs	r1, #73
    orr	r0, r1
    ldr	r1, =0xFFFCFFFF
    and	r0, r1
    ldr	r1, =0xFF83FFFF
    and	r0, r1
    ldr	r1, =0xF07FFFFF
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #18
    orr	r0, r1
    movs	r1, #224
    lsl	r1, r1, #23
    orr	r0, r1
    str	r0, [sp, #0]
    movs	r1, #16
    neg	r1, r1
    ldr	r0, [sp, #4]
    and	r0, r1
    movs	r1, #4
    orr	r0, r1
    ldr	r1, =0xFFFF000F
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #9
    orr	r0, r1
    ldr	r1, =0x0001FFFF
    and	r0, r1
    str	r0, [sp, #4]
    mov	r0, sp
    bl	F_080E63BC
    bl	UpdateHeadChecksum
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg

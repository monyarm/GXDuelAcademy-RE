.file "drawScaledTileOn8bpp.S"
.thumb
DrawScaledTileOn8bpp:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #312
    str	r0, [sp, #256]
    str	r3, [sp, #260]
    ldr	r0, [sp, #344]
    ldr	r3, [sp, #348]
    ldr	r4, [sp, #352]
    lsl	r1, r1, #16
    lsl	r2, r2, #16
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #264]
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    str	r3, [sp, #268]
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    str	r4, [sp, #272]
    ldr	r7, [sp, #256]
    lsr	r0, r1, #19
    str	r0, [sp, #276]
    lsr	r3, r2, #19
    str	r3, [sp, #280]
    movs	r0, #7
    lsr	r1, r1, #16
    mov	r9, r1
    and	r1, r0
    mov	r9, r1
    lsr	r2, r2, #16
    mov	sl, r2
    and	r2, r0
    mov	sl, r2
    movs	r1, #128
    lsl	r1, r1, #1
    mov	r0, sp
    bl	FastClearMemory
    movs	r5, #0
    ldr	r0, [sp, #280]
    ldr	r1, [sp, #264]
    add	r3, r0, #0
    mul	r3, r1
    str	r3, [sp, #292]
    movs	r2, #0
    str	r2, [sp, #300]
.L_loop_2:
    ldr	r0, [sp, #300]
    movs	r1, #100
    bl	__divsi3
    add	r0, sl
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    movs	r6, #0
    lsl	r3, r5, #3
    str	r3, [sp, #308]
    movs	r4, #0
.L_loop:
    add	r0, r4, #0
    movs	r1, #100
    bl	__divsi3
    add	r0, r9
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    ldr	r2, [sp, #308]
    ldr	r3, [sp, #260]
    add	r0, r2, r3
    add	r0, r0, r6
    ldrb	r2, [r0, #0]
    cmp	r2, #0
    beq	.L_skip
    mov	r3, r8
    lsl	r0, r3, #4
    add	r0, r0, r1
    mov	r3, sp
    add	r1, r3, r0
    ldr	r3, [sp, #268]
    lsl	r0, r3, #4
    add	r0, r0, r2
    strb	r0, [r1, #0]
.L_skip:
    ldr	r0, [sp, #272]
    add	r4, r4, r0
    add	r6, #1
    cmp	r6, #7
    ble	.L_loop
    ldr	r1, [sp, #300]
    add	r1, r1, r0
    str	r1, [sp, #300]
    add	r5, #1
    cmp	r5, #7
    ble	.L_loop_2
    ldr	r2, [sp, #292]
    ldr	r3, [sp, #276]
    add	r0, r2, r3
    lsl	r0, r0, #6
    add	r7, r7, r0
    movs	r0, #0
    mov	r9, r0
    ldr	r0, [sp, #280]
    add	r0, #1
    ldr	r1, [sp, #264]
    mul	r0, r1
    add	r0, r0, r3
    lsl	r0, r0, #6
    str	r0, [sp, #288]
.L_loop_5:
    movs	r0, #1
    mov	r1, r9
    and	r1, r0
    mov	r2, r9
    lsl	r0, r2, #15
    lsr	r0, r0, #16
    str	r0, [sp, #284]
    movs	r5, #0
    add	r2, #1
    str	r2, [sp, #296]
    lsl	r1, r1, #2
    mov	sl, r1
.L_loop_4:
    ldr	r3, [sp, #284]
    lsl	r0, r3, #3
    add	r0, r0, r5
    lsl	r0, r0, #16
    movs	r6, #0
    add	r5, #1
    mov	r8, r5
    lsr	r0, r0, #12
    mov	ip, r0
    mov	r0, sl
    lsl	r5, r0, #16
.L_loop_3:
    lsr	r0, r5, #16
    ldrh	r4, [r7, #0]
    add	r2, r4, #0
    lsl	r0, r0, #1
    add	r0, ip
    mov	r3, sp
    add	r1, r3, r0
    ldrb	r3, [r1, #0]
    add	r0, #1
    add	r0, sp
    ldrb	r1, [r0, #0]
    cmp	r3, #0
    bne	.L_skip_2
    lsl	r0, r4, #24
    lsr	r3, r0, #24
.L_skip_2:
    cmp	r1, #0
    bne	.L_skip_3
    lsr	r1, r2, #8
.L_skip_3:
    lsl	r0, r1, #8
    orr	r3, r0
    strh	r3, [r7, #0]
    add	r7, #2
    movs	r0, #128
    lsl	r0, r0, #9
    add	r5, r5, r0
    add	r6, #1
    cmp	r6, #3
    ble	.L_loop_3
    mov	r5, r8
    cmp	r5, #7
    ble	.L_loop_4
    mov	r1, r9
    cmp	r1, #1
    bne	.L_skip_4
    ldr	r2, [sp, #256]
    ldr	r3, [sp, #288]
    add	r7, r2, r3
.L_skip_4:
    ldr	r0, [sp, #296]
    mov	r9, r0
    cmp	r0, #3
    ble	.L_loop_5
    add	sp, #312
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary

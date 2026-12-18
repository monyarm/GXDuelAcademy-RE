.file "conditionForcefulSentry.S"
.thumb
ConditionForcefulSentry:
@ name: low confidence, shared by #4848; #5546; The Forceful Sentry
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    neg	r0, r1
    orr	r0, r1
    lsr	r0, r0, #31
    bx	lr
    .ltorg

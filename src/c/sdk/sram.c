// compiler: agbcc
// flags: -O1
// rodata: separate
#include "global.h"

/* The AGB library's SRAM access. Reads run from RAM: ReadSram and VerifySram copy their loop to the stack. The copy
   ends where the next function starts, so the order of the functions in this file matters.
   The compiler leaves the addresses of these four functions in .rodata, although nothing reads them there. */

#define SLOW_SRAM()          REG_WAITCNT = (REG_WAITCNT & 0xFFFC) | WAITCNT_SRAM_8
#define THUMB_FUNCTION(code) ((u32)(code) + 1)

void ReadSramLoop(const u8 *src, u8 *dst, u32 size) {
    while (size-- != 0) *dst++ = *src++;
}

void ReadSram(const u8 *src, u8 *dst, u32 size) {
    void (*loop)(const u8 *src, u8 *dst, u32 size);
    u16 code[0x40];
    const u16 *from;
    u16 *to;
    u16 left;

    SLOW_SRAM();
    from = (const u16 *)ReadSramLoop;
    from = (const u16 *)((u32)from & ~1); /* without the Thumb bit */
    to = code;
    for (left = ((u32)ReadSram - (u32)ReadSramLoop) / 2; left != 0; left--) *to++ = *from++;
    loop = (void *)THUMB_FUNCTION(code);
    loop(src, dst, size);
}

void WriteSram(const u8 *src, u8 *dst, u32 size) {
    SLOW_SRAM();
    while (size-- != 0) *dst++ = *src++;
}

/* the first differing place in SRAM, 0 if there is none */
u32 VerifySramLoop(const u8 *src, const u8 *dst, u32 size) {
    while (size-- != 0) {
        if (*dst++ != *src++) return (u32)(dst - 1);
    }
    return 0;
}

u32 VerifySram(const u8 *src, const u8 *dst, u32 size) {
    u32 (*loop)(const u8 *src, const u8 *dst, u32 size);
    u16 code[0x60];
    const u16 *from;
    u16 *to;
    u16 left;

    SLOW_SRAM();
    from = (const u16 *)VerifySramLoop;
    from = (const u16 *)((u32)from & ~1); /* without the Thumb bit */
    to = code;
    for (left = ((u32)VerifySram - (u32)VerifySramLoop) / 2; left != 0; left--) *to++ = *from++;
    loop = (void *)THUMB_FUNCTION(code);
    return loop(src, dst, size);
}

/* up to three tries */
u32 WriteSramEx(const u8 *src, u8 *dst, u32 size) {
    u8 i;
    u32 result;

    for (i = 0; i < 3; i++) {
        WriteSram(src, dst, size);
        result = VerifySram(src, dst, size);
        if (result == 0) break;
    }
    return result;
}

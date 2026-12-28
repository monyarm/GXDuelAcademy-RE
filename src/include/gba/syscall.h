#ifndef SYSCALL_H
#define SYSCALL_H

/* The game's BIOS call stubs (src/asm/func/<name>.S, SDK AgbSyscall wrappers; they
   stay asm).  Names follow the SDK/GBATEK BIOS function they call; the two that do
   more than one call are named for what they do.  Thumb `swi n` takes the BIOS
   number in its low 8 bits. */

/* swi 0x0C: copy/fill in 32-byte blocks; ctrl bits 0-20 word count (rounded up to 8),
   bit 24 fill (src fixed). */
void CpuFastSet(const void *src, void *dst, u32 ctrl);

/* swi 0x0B: ctrl bits 0-20 unit count, bit 24 fill, bit 26 32-bit units (else 16-bit). */
void CpuSet(const void *src, void *dst, u32 ctrl);
/* CpuSet/CpuFastSet ctrl words */
#define CPU_SET_COUNT(count) ((count) & 0x1FFFFF)
#define CPU_SET_FILL         (1 << 24)
#define CPU_SET_32BIT        (1 << 26)

/* swi 0x06: num / den (the BIOS also leaves num % den in r1 and |quotient| in r3). */
s32 Div(s32 num, s32 den);

/* swi 0x06, returning the remainder (r1).  Its inner labels F_080F2206/F_080F2208 are
   branched to by ScaleSampleRate. */
s32 Mod(s32 num, s32 den);

/* swi 0x0D (GetBiosChecksum), then (checksum - 0xBAAE187F) & 1: 0 on a GBA BIOS
   (0xBAAE187F), 1 on a DS/3DS in GBA mode (0xBAAE1880, GBATEK). */
u16 IsRunningOnDs(void);

/* IME = 0, the byte at 0x03007FFA = 0 (restart from ROM), sp = 0x03007F00, then
   swi 0x01 (RegisterRamReset(flags)) and swi 0x00 (SoftReset).  Does not return; the
   game passes 0xFF (reset everything). */
void ResetAndRestart(u32 flags);

/* swi 0x08: integer square root. */
u16 Sqrt(u32 x);

#endif

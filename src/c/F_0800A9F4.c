#include "global.h"
#include "structs/DuelState.h"

typedef struct {
    u8 unk0;
    u8 b0 : 4;
    u8 flag : 1;
    u8 b1 : 3;
    u8 unk2;
    u8 unk3;
    u16 mode;
    u16 unk6;
    u32 val;
    u8 unkC;
    u8 unkD;
    u8 phase;
    u8 unkF;
} DuelState_t;

extern DuelState_t DuelState_ asm("DuelState");
extern u8 LifePoints[];
extern u32 UnkRam_020214E0;

s32 F_0808D060(u32);
s32 F_08099C20(void);
s32 F_0808FA20(u16, u16);
s32 F_0808EF0C(u32, s32, s32);

void F_0800ABEC(void);

void F_0800AA1C(void);

void F_0800A9F4(void) {
    u16 lo;
    u16 hi;
    lo = (u16)DuelState_.val;
    hi = (u16)(DuelState_.val >> 16);
    if (lo == 0xFF || F_0808FA20(lo, hi) != 0) {
        DuelState_.flag = 0;
    }
}

void F_0800AE68(void);

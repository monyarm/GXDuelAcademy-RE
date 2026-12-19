#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u32 rom_game_code;

extern u8 UnkRam_0202B530;

extern u8 UnkRam_0202B560;

extern u8 ScreenWork_[] asm("ScreenWork");

extern u8 BaseMemoryAddr[];

struct SS
{
    u8 pad[0x1D4];
    s32 f1D4;
};

extern struct SS SysState_ asm("SysState");

struct SB
{
    u8 pad[2];
    u8 lo:4;
    u8 hi:4;
};

s32 F_0800457C(s32, s32, s32, s32, s32);

s32 F_080046C4(s32, s32, s32);

s32 FastClearMemory(u8 *, s32);

void F_080AA43C(void);

s32 F_080E2634(s32);

void F_080A8530(void);

extern u8 rom_game_code__u8[] asm("rom_game_code");

s32 F_080A88AC(void) {
    u8 *p;
    int new_var2;
    u16 *new_var;
    FastClearMemory(ScreenWork_, 0x54);
    p = ScreenWork_;
    if (((*((u16 *)(rom_game_code__u8 + 2))) >> 8) == 0x4A) {
        new_var2 = 0xFFFFF87F;
        new_var = (u16 *)p;
        *new_var &= new_var2;
        ((struct SB *)p)->lo = 1;
    } else {
        ((struct SB *)p)->lo = 0;
    }
    F_080AA43C();
    return 1;
}

void F_080A8164(u8 *arg0);

s32 F_080A88FC(void);

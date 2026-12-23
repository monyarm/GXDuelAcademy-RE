#include "global.h"
#include "structs/CardListScreen.h"

extern struct
{
    u8 unk_0_0:1;
    u8 unk_0_1:1;
} UnkRam_02019DA8;

s32 RunSmallDeckBox(void);
u16 F_080C05E0(void);
void F_080B3884(void);
void F_080B002C(void);
void DrawTrunkSprites(void);

u32 F_080C09B0(void) {
    u32 done = 0;

    if (UnkRam_02019DA8.unk_0_1) {
        if (RunSmallDeckBox()) UnkRam_02019DA8.unk_0_1 = 0;
    } else {
        done = F_080C05E0();
        if (done != 0) {
            CardListScreen.unk_1818_0 = 0;
            REG_DISPCNT &= ~DISPCNT_BG0 & 0xFFFF;
        }
    }
    if (!UnkRam_02019DA8.unk_0_0) {
        F_080B3884();
        F_080B002C();
        DrawTrunkSprites();
    }
    return done;
}

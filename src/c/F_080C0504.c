#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

extern struct
{
    u8 unk_0[4];
    u16 unk_4_0:4;
    u16 unk_4_4:8;
} UnkRam_02019DA8;

s32 F_080B6A58(void);
void F_080B6BC8(void);
void F_080B6C14(void);
u16 F_080C03D4(void);

/* the box over the trunk while R is held: up and down scroll its 12 rows */
void F_080C0504(void) {
    switch (UnkRam_02019DA8.unk_4_4) {
        case 0:
            if (F_080B6A58()) UnkRam_02019DA8.unk_4_4 = 2;
            break;
        case 2: {
            u16 top = CardListScreen.unk_18E8;

            if (SysState.keys_pressed & KEY_UP && top != 0) F_080B6BC8();
            if (SysState.keys_pressed & KEY_DOWN && top + 12 < CardListScreen.unk_18E6) F_080B6C14();
            if (!(SysState.keys_held & KEY_R)) UnkRam_02019DA8.unk_4_4 = 4;
            break;
        }
        case 4:
            if (F_080C03D4()) UnkRam_02019DA8.unk_4_4 = 0;
            break;
    }
}

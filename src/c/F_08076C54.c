#include "global.h"
#include "game/duel.h"
void F_08076660(void);
u32 F_0807685C(u32, u32, u32 kind);
u32 F_08076A7C(u32, u32, u32 kind);
void JustReturnsToo(void);
extern struct
{
    u16 unk_0;
    u16 unk_2;
} UnkRam_0201A550;

/* the first location found for one of three kinds, LOCATION_NONE for none */
u32 F_08076C54(void) {
    s32 i = 0;

    F_08076660();
    for (;; i++) {
        u32 found, kind;
        s32 ok = 1;

        switch (i) {
            case 0:
                kind = 1;
                break;
            case 1:
                kind = 2;
                break;
            case 2:
                kind = 3;
                break;
            default:
                return LOCATION_NONE;
        }
        found = F_0807685C(1, 1, kind);
        if ((u16)found == LOCATION_NONE) ok = 0;
        if (UnkRam_0201A550.unk_2 > found >> 16) found = F_08076A7C(1, 1, kind);
        kind = (u16)found;
        if (kind == LOCATION_NONE) {
            ok = 0;
            JustReturnsToo();
        }
        if (ok) return kind;
    }
}

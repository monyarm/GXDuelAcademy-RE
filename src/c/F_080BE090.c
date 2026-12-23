#include "global.h"
#include "structs/SaveData.h"
u16 GetFlag(u32 flag);
u32 GetOwnedShareOfPack(u32 pack); /* how much of a pack the player has, in tenths of a percent */

/* 1 while a pack (its place in the shop) is not for sale yet */
s32 F_080BE090(u16 pack) {
    switch (pack) {
        case 22:
        case 23:
        case 24:
        case 25:
            if (SaveData.rank <= 7u) return 1;
            break;
        case 26:
            if (GetFlag(63)) return 1;
            if (GetFlag(64)) return 1;
            break;
        case 27:
            if (GetFlag(63) && GetFlag(64)) return 1;
            break;
        case 28:
            if ((u16)GetOwnedShareOfPack(15) >= 900) return 1;
            break;
        case 29:
            if ((u16)GetOwnedShareOfPack(18) >= 900) return 1;
            break;
        case 30:
            if ((u16)GetOwnedShareOfPack(19) >= 900) return 1;
            break;
        case 31:
            if ((u16)GetOwnedShareOfPack(20) >= 900) return 1;
            break;
        case 32:
            if ((u16)GetOwnedShareOfPack(21) >= 900) return 1;
            break;
    }
    return 0;
}

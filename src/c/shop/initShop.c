#include "global.h"
#include "packs.h"
#include "game/bg.h"
#include "game/screen.h"
#include "structs/SaveData.h"
#include "structs/ShopState.h"

u16 F_080BE2F4(u16 pack);
s32 F_080BDD4C(u32 pack);
void ShopHBlankHandler(void);
void PlayMusic(u32 song);

/* opens the shop: whose day it is, and the packs on sale */
void InitShop(void) {
    u16 count = 0;
    s32 pack;

    FastClearMemory(&ShopState, 228);
    ShopState.sadie = SaveData.week_day % 7 == 6 ? 1 : 0;
    switch (ShopState.sadie) {
        case 0:
            break;
        case 1:
            PlayMusic(3);
            break;
    }
    for (pack = 0; pack < PACK_COUNT; pack++) {
        if (!F_080BE2F4(pack)) continue;
        switch (ShopState.sadie) {
            case 0:
                if (F_080BDD4C(pack) == 3) continue;
                break;
            case 1:
                if (pack == PACK_DOROTHYS_GIFT) continue;
                if (pack >= PACK_POWER_DESTRUCTIONS && pack <= PACK_TRAP_SPECIAL_2) continue;
                break;
        }
        if (pack > 31) ShopState.packs_on_sale_2 |= 1 << (pack - 32);
        else ShopState.packs_on_sale |= 1 << pack;
        count++;
    }
    if (count == 1) ShopState.single_pack = 1;
    REG_IME = 0;
    REG_IE &= ~IE_HBLANK;
    IrqHandlerTable[1] = (u32)ShopHBlankHandler;
    REG_IME = 1;
}

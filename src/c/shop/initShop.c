#include "global.h"
#include "game/calendar.h"
#include "audio_ids.h"
#include "packs.h"
#include "game/bg.h"
#include "game/screen.h"
#include "structs/PackHeader.h"
#include "structs/SaveData.h"
#include "structs/ShopState.h"

u16 IsPackInStock(u16 pack);
s32 GetPackKind(u32 pack);
void ShopHBlankHandler(void);
void PlayMusic(enum Music song);

/* whose day it is, and the packs on sale */
void InitShop(void) {
    u16 count = 0;
    s32 pack;

    FastClearMemory(&ShopState, 228);
    ShopState.sadie = WEEKDAY(SaveData.today) == SATURDAY ? 1 : 0;
    switch (ShopState.sadie) {
        case 0:
            break;
        case 1:
            PlayMusic(MUSIC_SHOP);
            break;
    }
    for (pack = 0; pack < PACK_COUNT; pack++) {
        if (!IsPackInStock(pack)) continue;
        switch (ShopState.sadie) {
            case 0:
                if (GetPackKind(pack) == PACK_KIND_THEME) continue;
                break;
            case 1:
                if (pack == PACK_DOROTHYS_GIFT) continue;
                if (pack >= PACK_POWER_DESTRUCTIONS && pack <= PACK_TRAP_SPECIAL_2) continue;
                break;
        }
        if (pack > 31) ShopState.packs_on_sale_2 |= MASK_BIT(pack - 32);
        else ShopState.packs_on_sale |= MASK_BIT(pack);
        count++;
    }
    if (count == 1) ShopState.single_pack = 1;
    REG_IME = 0;
    REG_IE &= ~IE_HBLANK;
    IrqHandlerTable[IRQ_HBLANK] = (u32)ShopHBlankHandler;
    REG_IME = 1;
}

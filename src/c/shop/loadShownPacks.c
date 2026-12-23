#include "global.h"
#include "structs/ShopState.h"

void ShowPackName(u16 pack);
void RenderCardPackLayoutType2(u16 pack, u16 place);
u16 NextOpenPack(u16 pack, u16 back);

/* loads the shown pack, and the ones before and after it on the wheel of four */
void LoadShownPacks(void) {
    u16 pack;

    ShowPackName(ShopState.pack);
    RenderCardPackLayoutType2(ShopState.pack, ShopState.pack_place);
    pack = NextOpenPack(ShopState.pack, 1);
    if (pack == ShopState.pack) return;
    RenderCardPackLayoutType2(pack, (ShopState.pack_place + 3) % 4);
    pack = NextOpenPack(ShopState.pack, 0);
    RenderCardPackLayoutType2(pack, (ShopState.pack_place + 1) % 4);
}

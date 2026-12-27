#include "global.h"
#include "structs/TextState.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

void DialogFormatSetup(u32, u32, u32);
void DialogSetTextAlignment(u32 alignment);
void AnimateShopkeeper(u16, u32);

void ShopDialogueShow(const char *text, u16 a1, u16 a2) {
    DialogFormatSetup(0, 0xC00, 0x81E);
    SysState.dialogue->text = text;
    DialogSetTextAlignment(0);
    if (a2 == 0 && SysState.dialogue != NULL) SysState.dialogue->unused_198_4 = 1;
    AnimateShopkeeper(a1, 0);
    ShopState.speaking = 1;
}

#include "global.h"
#include "structs/ShopState.h"

void F_080D9908(void);
void F_080D9920(void);
void CardPileBackgroundLoad(void *map, u32, u32, u32, u32, const void *scene);
extern const u8 scene_text_background[];

/* 1 at the end */
s32 MoveShopTextBoxIn(void) {
    switch (ShopState.text_box_step) {
        case 0:
            F_080D9908();
            REG_IME = 0;
            REG_IE |= IE_HBLANK;
            REG_IME = 1;
            CardPileBackgroundLoad(BG_MAP(3), 3, 0x180, 1, 0xB0, scene_text_background);
            F_080D9920();
            ShopState.text_box_offset = 0;
            ShopState.text_box_moving = 1;
            ShopState.text_box_step++;
            break;
        case 1:
            if (ShopState.text_box_offset <= 59u) {
                ShopState.text_box_offset += 4;
            } else {
                F_080D9908();
                ShopState.text_box_step++;
            }
            break;
        case 2:
            REG_IME = 0;
            REG_IE &= ~IE_HBLANK;
            REG_IME = 1;
            REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG2) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
            REG_BG3VOFS = 0;
            ShopState.text_box_offset = 0;
            ShopState.turn_direction = SHOP_TURN_IDLE;
            ShopState.text_box_step = 0;
            ShopState.text_box_moving = 0;
            return 1;
    }
    return 0;
}

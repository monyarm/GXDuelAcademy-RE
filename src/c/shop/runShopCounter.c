#include "global.h"
#include "structs/ShopState.h"
#include "game/clamp.h"
#include "game/save.h"
#include "game/shop_lines.h"
#include "structs/SaveData.h"

s32 RunShopTalk(void);
s32 MoveShopTextBoxIn(void);
s32 ShopYesNoKeys(void);
s32 MoveShopTextBoxOut(void);
s32 RunShopMenu(void);
s32 AskBuyPack(void);
s32 RunSoldOutMenu(void);
s32 ChoosePacks(void);
s32 StartShopSubstep(u16 substep);
void ShopService(void);
void DrawShopAnswers(u16 menu);
void AnimateShopkeeper(u32 expression, u32 a);
void DrawShopStepSprites(void);
void DrawShopLabelBoxes(void);
void LoadShownPacks(void);

/* where the window over the shop ends while it closes from the right */
static inline u16 LeftEdge(u32 width, u32 offset) {
    u16 left;
    if (width < offset) return 0;
    left = width - ShopState.text_box_offset;
    if (left > 240) left = 240;
    return left;
}

static inline void StartSubstep(u32 substep) {
    ShopState.substep = substep;
    ShopState.next_substep = 0;
}
/* 1 when the shop is left */
s32 RunShopCounter(void) {
    AnimateShopkeeper(ShopState.expression, 0);
    DrawShopStepSprites();
    switch (ShopState.substep) {
        case SHOP_WIPE_IN:
            ShopState.text_box_offset += (SAVE_ANIMATION_SPEED + 1) * 4;
            if (ShopState.text_box_offset > 255) {
                REG_DISPCNT &= ~DISPCNT_WIN0;
                ShopState.text_box_offset = 0;
                ShopState.text_box_step = 0;
                ShopState.substep = SHOP_NEXT_TALK;
                ShopState.next_substep = SHOP_GREET;
                REG_BG1HOFS = 0;
            } else {
                REG_WIN0H = (u8)LeftEdge(256, ShopState.text_box_offset);
                REG_BG1HOFS = ShopState.text_box_offset;
            }
            break;
        case SHOP_NEXT_TALK:
            if (MoveShopTextBoxIn()) {
                if (StartShopSubstep(ShopState.next_substep)) {
                    ShopState.substep = SHOP_TALK;
                } else {
                    ShopState.substep = ShopState.next_substep;
                    ShopState.next_substep = 0;
                }
            }
            break;
        case SHOP_GREET:
            if (RunShopTalk()) {
                ShopService();
                ShopState.substep = SHOP_TALK;
            }
            break;
        case SHOP_TALK:
            if (RunShopTalk()) {
                ShopState.yes_no_choice = 0;
                DrawShopAnswers(ShopState.next_substep);
                ShopState.substep = ShopState.next_substep;
                ShopState.next_substep = 0;
            }
            break;
        case SHOP_MENU:
            if (RunShopMenu()) {
                ShopState.substep = SHOP_HIDE_TEXT;
                ShopState.next_substep = 0;
            }
            break;
        case SHOP_ASK_LEAVE:
            switch (ShopYesNoKeys()) {
                case SHOP_WIPE_IN:
                    SayAndWait(str_dorothy_come_again, 20, 1);
                    ShopState.text_box_step = 0;
                    ShopState.substep = SHOP_SAY_GOODBYE;
                    break;
                case SHOP_NEXT_TALK:
                    ShopService();
                    ShopState.substep = SHOP_TALK;
                    break;
            }
            break;
        case SHOP_SHOW_PACKS:
            if (MoveShopTextBoxOut()) {
                DrawShopLabelBoxes();
                LoadShownPacks();
                AnimateShopkeeper(0, 0);
                switch (ShopState.slide) {
                    case SHOP_NEXT_TALK:
                    case SHOP_GREET:
                        ShopState.slide_position = 144;
                        ShopState.slide = SHOP_WINDOW_SHOWN;
                        break;
                    default:
                        ShopState.slide_position = 24;
                        ShopState.slide = SHOP_WINDOW_HIDDEN;
                        break;
                }
                ShopState.substep = SHOP_CHOOSE_PACKS;
            }
            break;
        case SHOP_CHOOSE_PACKS:
            ChoosePacks();
            break;
        case SHOP_ASK_STOP_BUYING:
            switch (ShopYesNoKeys()) {
                case SHOP_WIPE_IN:
                    ShopService();
                    ShopState.substep = SHOP_TALK;
                    break;
                case SHOP_NEXT_TALK:
                    ShopState.yes_no_choice = 0;
                    ShopState.text_box_step = 0;
                    ShopState.substep = SHOP_SHOW_PACKS;
                    break;
            }
            break;
        case SHOP_PACK_DETAILS:
            if (RunShopTalk()) {
                ShopState.turn_direction = 2;
                ShopState.substep = SHOP_SHOW_PACKS;
            }
            break;
        case SHOP_ASK_BUY:
            if (AskBuyPack()) {
                ShopState.substep = SHOP_HIDE_TEXT;
                ShopState.next_substep = 0;
            }
            break;
        case SHOP_ASK_ANYTHING_ELSE:
            ShopState.text_box_step = 0;
            switch (ShopYesNoKeys()) {
                case SHOP_WIPE_IN:
                    ShopService();
                    ShopState.substep = SHOP_TALK;
                    break;
                case SHOP_NEXT_TALK:
                    SayAndWait(str_dorothy_thank_you, REGION_JP ? 16 : 12, 1);
                    ShopState.substep = SHOP_SAY_GOODBYE;
                    break;
            }
            break;
        case SHOP_SOLD_OUT_MENU:
            if (RunSoldOutMenu()) {
                if (ShopState.next_step == SHOP_STEP_PASSWORD_MACHINE) {
                    ShopState.substep = SHOP_HIDE_TEXT;
                    ShopState.next_substep = 0;
                } else {
                    SayAndWait(str_dorothy_come_again, 20, 1);
                    ShopState.text_box_step = 0;
                    ShopState.substep = SHOP_SAY_GOODBYE;
                }
            }
            break;
        case SHOP_SAY_GOODBYE:
            if (RunShopTalk()) {
                ShopState.substep = SHOP_HIDE_TEXT;
                ShopState.next_substep = 0;
            }
            break;
        case SHOP_HIDE_TEXT:
            if (MoveShopTextBoxOut()) {
                if (ShopState.next_substep == SHOP_WIPE_IN) {
                    ShopState.points_shown = 0;
                    REG_DISPCNT &= ~DISPCNT_BG2;
                    return 1;
                }
                StartSubstep(ShopState.next_substep);
            }
            break;
    }
    return 0;
}

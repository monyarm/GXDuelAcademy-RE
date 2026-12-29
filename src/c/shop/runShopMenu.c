#include "global.h"
#include "audio_ids.h"
#include "packs.h"
#include "strings/text_pool.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

#define SADIE_TEXT (REGION_JP ? 24 : 34)

void DrawYesNoAnswers(u16 choice);
void PlaySfx(enum Sound id);
void ShopDialogueShow(const char *text, u32 expression, u32 waits);
void CallsFastClearMemory(void *dst, u32 size);
void CalculatePackNamesWidth(void);
u16 NextOpenPack(u32 pack, u32 back);

/* "Select a pack" starts with an empty basket; 1 for "Use password machine" */
s32 RunShopMenu(void) {
    if (SysState.keys_pressed & KEY_UP) {
        if (ShopState.yes_no_choice != 0) PlaySfx(SOUND_CURSOR);
        ShopState.yes_no_choice = 0;
        DrawYesNoAnswers(0);
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        if (ShopState.yes_no_choice != 1) PlaySfx(SOUND_CURSOR);
        ShopState.yes_no_choice = 1;
        DrawYesNoAnswers(1);
    }
    if (SysState.keys_pressed & KEY_B) {
        const char *text;

        if (ShopState.sadie) text = str_dorothy_leaving_without_buying + SADIE_TEXT;
        else text = str_dorothy_leaving_without_buying;
        ShopDialogueShow(text, 2, 0);
        ShopState.text_box_step = 0;
        ShopState.yes_no_choice = 0;
        ShopState.substep = SHOP_TALK;
        ShopState.next_substep = SHOP_ASK_LEAVE;
        PlaySfx(SOUND_CANCEL);
    } else if (SysState.keys_pressed & KEY_A) {
        if (ShopState.yes_no_choice == 1) {
            ShopState.next_step = SHOP_STEP_PASSWORD_MACHINE;
            PlaySfx(SOUND_CONFIRM);
            return 1;
        }
        CallsFastClearMemory(&ShopState, 104);
        CalculatePackNamesWidth();
        ShopState.pack = NextOpenPack(PACK_COUNT - 1, 0);
        ShopState.text_box_step = 0;
        ShopState.substep = SHOP_SHOW_PACKS;
        ShopState.next_step = 0;
        PlaySfx(SOUND_CONFIRM);
    }
    return 0;
}

#include "global.h"
#include "audio_ids.h"
#include "packs.h"
#include "strings/text_pool.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

#ifdef REGION_JP
#define SADIE_TEXT 24
#else
#define SADIE_TEXT 34
#endif

void F_080D7190(u16 choice);
void PlaySfx(u32 id);
void ShopDialogueShow(const char *text, u32 expression, u32 a2);
void CallsFastClearMemory(void *dst, u32 size);
void F_080D981C(void);
u16 NextOpenPack(u32 pack, u32 back);

/* asks whether to empty the basket; returns 1 when the packs are to be paid */
s32 AskEmptyBasket(void) {
    if (SysState.keys_pressed & KEY_UP) {
        if (ShopState.yes_no_choice != 0) PlaySfx(SOUND_CURSOR);
        ShopState.yes_no_choice = 0;
        F_080D7190(0);
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        if (ShopState.yes_no_choice != 1) PlaySfx(SOUND_CURSOR);
        ShopState.yes_no_choice = 1;
        F_080D7190(1);
    }
    if (SysState.keys_pressed & KEY_B) {
        const char *text;

        if (ShopState.sadie) text = str_dorothy_leaving_without_buying + SADIE_TEXT;
        else text = str_dorothy_leaving_without_buying;
        ShopDialogueShow(text, 2, 0);
        ShopState.text_box_step = 0;
        ShopState.yes_no_choice = 0;
        ShopState.substep = 3;
        ShopState.next_substep = 5;
        PlaySfx(SOUND_CANCEL);
    } else if (SysState.keys_pressed & KEY_A) {
        if (ShopState.yes_no_choice == 1) {
            ShopState.next_step = 8;
            PlaySfx(SOUND_CONFIRM);
            return 1;
        }
        CallsFastClearMemory(&ShopState, 104);
        F_080D981C();
        ShopState.pack = NextOpenPack(PACK_COUNT - 1, 0);
        ShopState.text_box_step = 0;
        ShopState.substep = 6;
        ShopState.next_step = 0;
        PlaySfx(SOUND_CONFIRM);
    }
    return 0;
}

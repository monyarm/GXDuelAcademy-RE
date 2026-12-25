#include "global.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

extern const u8 ui_card_list_check_icon[], ui_card_list_check_icon_pal[];
extern const u8 ui_card_list_big_digits[], ui_card_list_big_digits_pal[];
extern const u8 ui_card_list_count_gems[], ui_card_list_count_gems_pal[];
extern const u8 ui_card_list_frame_parts[], ui_card_list_frame_parts_pal[];
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
void BgResetOffsets(void);
void LoadCardListScreen(void);
void RenderDuelFieldBackground(void);
void LoadCardInfoSprites(void);

void LoadDuelCardList(void) {
    SysState.vblank_callback = NULL;
    BgResetOffsets();
    FastClearMemory(CardListScreen.bg_maps[1], sizeof(CardListScreen.bg_maps[1]));
    LoadCardListScreen();
    RenderDuelFieldBackground();
    LoadDataInWordChuncks((u8 *)&PLTT + 0x1E0, ui_card_list_check_icon_pal, 32);
    LoadDataInWordChuncks((u8 *)&VRAM + 0xDB00, ui_card_list_check_icon, 4 * 32);
    LoadDataInWordChuncks((u8 *)&PLTT + 0x1E0, ui_card_list_big_digits_pal, 32);
    LoadDataInWordChuncks((u8 *)&VRAM + 0xDCC0, ui_card_list_big_digits, 20 * 32);
    LoadDataInWordChuncks((u8 *)&PLTT + 0x1A0, ui_card_list_count_gems_pal, 32);
    LoadDataInWordChuncks((u8 *)&VRAM + 0xDB80, ui_card_list_count_gems, 2 * 32);
    LoadDataInWordChuncks((u8 *)&PLTT + 0x1C0, ui_card_list_frame_parts_pal, 32);
    LoadDataInWordChuncks((u8 *)&VRAM + 0xDBC0, ui_card_list_frame_parts, 8 * 32);
    LoadCardInfoSprites();
    CardListParams.marks_changed = 1;
    REG_BG1CNT = 0x309;
    REG_DISPCNT |= DISPCNT_BG1;
}

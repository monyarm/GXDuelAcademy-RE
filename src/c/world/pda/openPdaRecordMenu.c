#include "global.h"
#include "structs/MapMenu.h"
#include "structs/ObjAnime.h"
#include "game/gfx.h"
#include "game/objanime.h"

extern struct
{
    u8 row:3;
    u8 unk_1[3];
    struct ObjAnime cursor;
} UnkRam_02019D50;

extern const u8 scene_pda_call_dialog_element_2[];
extern const u16 ui_pda_green_panel_pal[];
extern const u8 ui_pda_green_panel[];
extern const u16 ui_pda_red_arrows_pal[];
extern const u8 ui_pda_red_arrows[];
extern const u16 ui_duel_number_glyphs_pal_normal[];
extern const u8 *const sprites_field_cards_b_tiles_table[];
extern const void *const sprites_field_cards_b_layouts_table[];
void CardPileBackgroundLoad(void *map, u32, u32, u32, u32, const void *scene);
void FastClearMemory(void *dst, u32 size);
void F_080C388C(void);
void F_080C395C(void);
void F_080C40B4(void);

/* loads the PDA's menu of records; 1 once it is shown */
s32 OpenPdaRecordMenu(u16 *step) {
    switch (*step) {
        case 0:
            FastClearMemory(&UnkRam_02019D50, sizeof(UnkRam_02019D50));
            F_080C388C();
            REG_DISPCNT &= ~DISPCNT_BG1;
            FastClearMemory((u8 *)&VRAM + 0x1000, 0x800);
            CardPileBackgroundLoad((u8 *)&VRAM + 0x1000, 1, 207, 10, 2, scene_pda_call_dialog_element_2);
            LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x80, ui_pda_green_panel_pal, 32);
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x200, ui_pda_green_panel, 12, 8);
            LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x40, ui_pda_red_arrows_pal, 32);
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x6180, ui_pda_red_arrows, 5, 2);
            LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x60, ui_duel_number_glyphs_pal_normal, 32);
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x800, sprites_field_cards_b_tiles_table[22], 16, 4);
            ObjAnimeInit(&UnkRam_02019D50.cursor, sprites_field_cards_b_layouts_table[22],
                         OBJ_TILE_PALETTE(64, 3), 1);
            ObjAnimeSetAnim(&UnkRam_02019D50.cursor, 0, 1);
            (*step)++;
            break;
        case 1:
            F_080C395C();
            F_080C40B4();
            *step = 0;
            return 1;
    }
    return 0;
}

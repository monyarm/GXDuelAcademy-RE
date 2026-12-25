#include "global.h"
#include "game/cutin.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "game/screen.h"
#include "structs/DuelFieldState.h"

extern const u8 *const cutin_palettes_table[];
extern const u8 *const *const cutin_tiles_table[];
extern const u8 *const *const cutin_layouts_table[];
extern const u8 fx_cutin_backdrop[], fx_cutin_backdrop_pal_blue[];
void CopyTilesToPaletteBank(void *dst, const void *tiles, u16 width, u16 height, u16 bank);
void AnnounceMoveHBlank(void);
s32 Random(void);

/* 1 when the cut-in is loaded; `text` is what the duelist announces */
s32 StartCutIn(u8 character, u8 picture, const char *text) {
    struct DuelFieldState *state = &DuelFieldState;

    switch (state->step) {
        case 0:
            state->frames = 0;
            state->scratch = 0;
            state->scratch_2 = 0;
            state->scratch_3 = 0;
            state->text_width = 0;
            state->show_step = 0;
            state->text_step = 0;
            state->text_wait = 0;
            REG_WIN0H = WINDOW_RANGE(0, 240);
            REG_WIN0V = WINDOW_RANGE(64, 64);
            REG_WININ = WINCNT_BG0 | WINCNT_OBJ;
            REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
            state->flags |= FIELD_TEXT_SLIDING;
            break;
        case 1:
            LoadCutInText(text);
            if (character > 8) {
                character = 0;
                picture = 0;
            }
            LoadDataInWordChuncks(OBJ_PALETTE(7), cutin_palettes_table[character], 256);
            CopyTilesToPaletteBank(OBJ_TILE_ADDRESS(0x200), cutin_tiles_table[character][picture], 16, 16, 7);
            ObjAnimeInit(GetFieldObject(0), cutin_layouts_table[character][picture],
                         OBJ_TILE_PALETTE(0x200, 7), 1);
            GetFieldObject(0)->tiles_2d = 1;
            GetFieldObject(0)->color_256 = 1;
            ObjAnimeSetAnim(GetFieldObject(0), 0, 0);
            if (picture == 0) {
                ObjAnimeInit(GetFieldObject(1), cutin_layouts_table[character][0], OBJ_TILE_PALETTE(0x200, 7),
                             1);
                GetFieldObject(1)->tiles_2d = 1;
                GetFieldObject(1)->color_256 = 1;
                ObjAnimeSetAnim(GetFieldObject(1), 3, 1);
            }
            LoadDataInWordChuncks(BG_PALETTE(10), fx_cutin_backdrop_pal_blue + Random() % 5 * 32, 32);
            LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 0xC0), fx_cutin_backdrop, 0x800);
            break;
        default:
            REG_IME = 0;
            REG_IE &= ~IE_HBLANK;
            IrqHandlerTable[1] = (u32)AnnounceMoveHBlank;
            REG_IME = 1;
            REG_IME = 0;
            REG_IE |= IE_HBLANK;
            REG_IME = 1;
            state->step = 0;
            return 1;
    }
    state->step++;
    return 0;
}

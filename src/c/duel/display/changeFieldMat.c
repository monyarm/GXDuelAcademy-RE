#include "global.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/FieldView.h"
#include "structs/SaveData.h"

extern const u8 sprites_field_shadow[];
extern const u8 *const *const duel_field_designs[];
extern const u8 *const duel_field_palettes[];
void F_080992FC(void);
s32 FadeOutWith(s32 speed, u32 effect);
s32 FadeInWith(s32 speed, u32 effect);

/* fades the mat of the field out and another one in; 1 at the end */
s32 ChangeFieldMat(u32 mat) {
    s32 tiles;

    switch (DuelFieldState.step) {
        case 0:
            ClearScreenFade();
            switch (DuelFieldState.layout) {
                case 0:
                    REG_WINOUT = WINCNT_BUILD(WINCNT_ALL, WINCNT_ALL | WINCNT_BLD);
                    REG_WININ = WINCNT_ALL;
                    REG_WIN0H = 0;
                    REG_WIN0V = 0;
                    break;
                case 1:
                    REG_WIN0H = WINDOW_RANGE(74, 190);
                    REG_WIN0V = WINDOW_RANGE(40, 96);
                    REG_WININ = WINCNT_ALL | WINCNT_BLD;
                    REG_WINOUT = WINCNT_ALL;
                    break;
                case 2:
                    REG_WIN0H = WINDOW_RANGE(57, 199);
                    switch (FieldView.view) {
                        case 1:
                            REG_WIN0V = WINDOW_RANGE(0, 71);
                            break;
                        case 2:
                            REG_WIN0V = WINDOW_RANGE(17, 103);
                            break;
                        case 3:
                            REG_WIN0V = WINDOW_RANGE(65, 136);
                            break;
                    }
                    REG_WININ = WINCNT_ALL | WINCNT_BLD;
                    REG_WINOUT = WINCNT_ALL;
                    break;
            }
            DuelFieldState.step++;
            break;
        case 1:
            if (DuelFieldState.layout == 0) {
                LoadTiles2D(OBJ_TILE_ADDRESS(0x200), sprites_field_shadow, 8, 8);
                F_080992FC();
                REG_DISPCNT |= DISPCNT_WINOBJ;
            }
            REG_DISPCNT |= DISPCNT_WIN0;
            DuelFieldState.step++;
            break;
        case 2:
            if (DuelFieldState.layout == 0) F_080992FC();
            if (FadeOutWith(SAVE_ANIMATION_SPEED + 1, 132)) {
                switch (DuelFieldState.layout) {
                    case 0:
                        tiles = 159;
                        break;
                    case 1:
                        tiles = 111;
                        break;
                    case 2:
                        tiles = 206;
                        break;
                }
                LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 2), duel_field_designs[mat][DuelFieldState.layout],
                                      tiles * 32);
                LoadDataInWordChuncks(BG_PALETTE(8), duel_field_palettes[mat], 32);
                DuelFieldState.mat = mat;
                DuelFieldState.step++;
            }
            break;
        case 3:
            if (DuelFieldState.layout == 0) F_080992FC();
            if (FadeInWith(SAVE_ANIMATION_SPEED + 1, 132)) {
                REG_DISPCNT &= ~(DISPCNT_WIN0 | DISPCNT_WINOBJ);
                DuelFieldState.step = 0;
                return 1;
            }
            break;
    }
    return 0;
}

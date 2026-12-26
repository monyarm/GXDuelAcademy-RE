#include "global.h"
#include "structs/DuelFieldState.h"
#include "characters.h"
#include "game/bg.h"
#include "game/cutin.h"
#include "game/screen.h"

/* the duelists who look to the left, in each of the two kinds of pictures */
#define TALKING_LEFT                                                                      \
    (MASK_BIT(CHARACTER_CHUMLEY) | MASK_BIT(CHARACTER_CHAZZ) | MASK_BIT(CHARACTER_ZANE) | \
     MASK_BIT(CHARACTER_CROWLER))
#define SHAKING_LEFT                                                                     \
    (MASK_BIT(CHARACTER_ALEXIS) | MASK_BIT(CHARACTER_CHAZZ) | MASK_BIT(CHARACTER_ZANE) | \
     MASK_BIT(CHARACTER_CROWLER))

void BgResetHorizontalOffsets(void);

/* 1 at the end */
s32 RunCutIn(u8 character, u8 picture) {
    switch (picture) {
        case 0:
            if (HAS_BIT(TALKING_LEFT, character)) CUTIN_BACKDROP_X += 8;
            else CUTIN_BACKDROP_X -= 8;
            break;
        case 1:
            if (HAS_BIT(SHAKING_LEFT, character)) CUTIN_BACKDROP_X += 8;
            else CUTIN_BACKDROP_X -= 8;
            break;
    }
    switch (DuelFieldState.step) {
        case 0: {
            u16 *cells;
            u16 tile;
            s32 row, column;

            REG_DISPCNT |= DISPCNT_WIN0;
            cells = BG_MAP_CELL(0, 0, 4);
            tile = 0xC0;
            for (row = 0; row < 8; row++) {
                for (column = 0; column < 32; column++) cells[column] = MAP_TILE(tile + column % 8, 10);
                cells += 32;
                tile += 8;
            }
            DuelFieldState.step++;
            return 0;
        }
        case 1:
            switch (picture) {
                case 0:
                    if (ShowTalkingCutIn(character)) DuelFieldState.step++;
                    break;
                case 1:
                    if (ShowShakingCutIn()) DuelFieldState.step++;
                    break;
            }
            return 0;
        case 2:
            FastClearMemory(BG_TILE_ADDRESS(0, 8), 0x200);
            REG_IME = 0;
            REG_IE &= ~IE_HBLANK;
            REG_IME = 1;
            REG_IME = 0;
            REG_IE &= ~IE_HBLANK;
            IrqHandlerTable[IRQ_HBLANK] = 0;
            REG_IME = 1;
            CUTIN_TEXT_SPRITES = 0;
            CUTIN_TEXT_SPOKEN = 0;
            DuelFieldState.step++;
            return 0;
        case 3:
            BgResetHorizontalOffsets();
            REG_DISPCNT &= ~DISPCNT_WIN0;
            DuelFieldState.show_step = 0;
            DuelFieldState.frames = 0;
            DuelFieldState.flags &= ~(FIELD_TEXT_SLIDING | FIELD_INFO_LOADED);
            DuelFieldState.step++;
            return 0;
        default:
            DuelFieldState.step = 0;
            return 1;
    }
}

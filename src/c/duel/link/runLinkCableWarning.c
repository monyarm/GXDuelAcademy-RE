#include "global.h"
#include "audio_ids.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"

void PlaySfx(enum Sound id);

s32 RunLinkCableWarning(void) {
    s32 x;

    switch (DuelFieldState.step) {
        case 0:
            if (SysState.keys_pressed & (KEY_A | KEY_B)) DuelFieldState.step++;
            break;
        case 1:
            InitTextCanvasWrap(28, 4, 1, 2);
            x = GetTextWidth(str_check_game_link_cable_connection);
            x = (224 - x) / 2;
            DrawText(x, 11, 0x2008, str_check_game_link_cable_connection);
            DrawText(x, 11, 7, str_check_game_link_cable_connection);
            CopyTextToBg(BG_TILE_ADDRESS(1, 74), 0);
            DuelFieldState.step++;
            break;
        case 2:
            if (SysState.keys_pressed & (KEY_A | KEY_B)) {
                PlaySfx(SOUND_CANCEL);
                DuelFieldState.step++;
            }
            break;
        default:
            goto done;
    }
    return 0;
done:
    return 1;
}

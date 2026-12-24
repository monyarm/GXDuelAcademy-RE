#include "global.h"
#include "game/text.h"
#include "strings/system_string.h"

void F_080D4C44(u16 a0) {
    s32 width;

    TextState.large = 1;
    InitTextCanvasClip(29, 2, 1, 12);
    width = GetTextWidth(str_there_are_no_cards);
    DrawText((168 - width) / 2 + 65, 3, TEXT_OUTLINE | 1, str_there_are_no_cards);
    DrawText((168 - width) / 2 + 65, 3, 15, str_there_are_no_cards);
    if (a0 == 1) {
        CopyTextToBg((u8 *)&VRAM + 0xE240, 0);
        PlaceSecondListNames();
    } else {
        CopyTextToBg((u8 *)&VRAM + 0xB6C0, 0);
        PlaceFirstListNames();
    }
}

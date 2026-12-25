#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "strings/debug_strings.h"

void F_080E7048(void) {
    InitTextCanvas(32, 2);
    TextState.ascii = 0;
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    TextState.ascii = 1;
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    F_080E087C(80, 1, 21, str_push_select_button);
    CopyTextToBg(BG_TILE_ADDRESS(1, 0xD0), 12);
}

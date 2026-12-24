#include "global.h"
#include "game/text.h"
#include "structs/DebugMenu.h"

extern const char *const debug_duelists_table[];

void DrawDebugDuelistName(void) {
    InitTextCanvas(16, 4);
    TextState.ascii = 0;
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DrawText(0, 0, TEXT_WHITE, debug_duelists_table[DebugMenu.duelist]);
    CopyTextToObj((u8 *)&OBJ_VRAM + 0x3000, 0);
}

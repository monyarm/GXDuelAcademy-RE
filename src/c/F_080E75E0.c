#include "global.h"
#include "game/text.h"

struct DebugMenu
{
    u16 unk_0;
    u16 duelist;
};
extern struct DebugMenu DebugMenu;
extern const char *const debug_duelists_table[];

void F_080E75E0(void) {
    InitTextCanvas(16, 4);
    TextState.ascii = 0;
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DrawText(0, 0, TEXT_WHITE, debug_duelists_table[DebugMenu.duelist]);
    CopyTextToObj((u8 *)&OBJ_VRAM + 0x3000, 0);
}

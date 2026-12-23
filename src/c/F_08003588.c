#include "global.h"
#include "structs/CardDetailScreen.h"
#include "structs/TextState.h"
#include "game/text.h"

/* draws the card's text, scrolled to its top */
void F_08003588(const void *text) {
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    InitTextCanvasWrap(16, 62, 1, 2);
    DrawText(2, 2, TEXT_WHITE, text);
    CardDetailScreen.text_height = TextState.bottom + 2;
    CardDetailScreen.text_scroll = 0;
    CopyTextToBg((u8 *)&OBJ_VRAM + 0x40, 8);
}

#include "global.h"
#include "game/text.h"
#include "game/textbox.h"
#include "structs/SysState.h"
#include "structs/TextState.h"

#define TILES_FOR(pixels) (((pixels) + 8) >> 3)

/* the size of a box around the text, no larger than the given one, as a TEXT_BOX_SIZE; the canvas stays set up for
   the text */
u32 MeasureTextBox(const void *text, s32 max_width, s32 max_height) {
    struct TextBox *box = SysState.text_box;

    if (box != NULL) {
        u32 large = TEXT_BOX_FONT(box);
        u32 gap = TextBoxLineGap(box);
        u32 size;
        s32 width, height;

        InitTextCanvasClip(max_width - 2, max_height - 2, 1, gap);
        TextState.wrap = 1;
        TextState.large = large;
        TextState.line_gap = gap;
        SELECT_FONT_GLYPHS();
        TextState.wrap_width--;
        size = MeasureText(0, 0, TEXT_BOX_TEXT_STYLE(large, 7), text);
        TextState.wrap_width++;
        width = TILES_FOR((u16)size);
        height = TILES_FOR((s32)HIGH_HALF(size));
        return TEXT_BOX_SIZE(width + 2, height + 2);
    }
}

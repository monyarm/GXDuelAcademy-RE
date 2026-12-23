#include "global.h"
#include "structs/TextBox.h"
#include "structs/TextState.h"
#include "game/textbox.h"
#include "structs/ScreenWork.h"

extern struct TextBox UnkRam_03001980;

/* a text in a box, in the font of this size (12: the large one) */
void F_0809DB58(const void *text, s32 size) {
    u32 flags = 0;

    if (size == 12) flags = TEXT_BOX_LARGE_FONT;
    InitTextBox(&UnkRam_03001980, &ScreenWork, 90, 8, flags | TEXT_BOX_ON_BG);
    SetTextBoxBg(1, 0);
    ShowTextBoxFitted(TEXT_BOX_SIZE(24, 8), 0, text);
}

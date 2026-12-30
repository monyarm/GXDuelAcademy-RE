#include "global.h"
#include "structs/TextState.h"
#include "structs/SysState.h"
#include "structs/Dialogue.h"

const char *GameUiStringById(u32);
void DrawDialogueWindow(void);

/* starts a dialog with text `id` of the text pool; position and size as SCREEN_POSITION */
void DialogFormatSetup(u16 id, u16 position, u16 size) {
    struct Dialogue *dialog = SysState.dialogue;
    u32 i;

    if (dialog != NULL) {
        dialog->text_id = id;
        dialog->position = position;
        dialog->size = size;
        dialog->step = DIALOGUE_STEP_OPEN;
        dialog->substep = 0;
        dialog->countdown = 0;
        dialog->flags = 0;
        dialog->format_stack_depth = 0;
        for (i = 0; i < 8; i++) dialog->format_stack[i] = 0;
        dialog->text_color = 1;
        dialog->line_length = 0;
        dialog->line = 0;
        dialog->row = 0;
        dialog->column = 0;
        dialog->speed = 16;
        dialog->new_page = 0;
        dialog->text_over = 0;
        dialog->ends_at_once = 0;
        dialog->resets_color = 0;
        dialog->text = GameUiStringById(id);
        DrawDialogueWindow();
    }
}

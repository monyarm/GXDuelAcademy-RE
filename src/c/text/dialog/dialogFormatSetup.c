#include "global.h"
#include "structs/TextState.h"
#include "structs/SysState.h"
#include "structs/Unk1C8.h"

const char *GameUiStringById(u32);
void F_080BD478(void);

/* starts a dialog with text `id` of the text pool; position and size as SCREEN_POSITION */
void DialogFormatSetup(u16 id, u16 position, u16 size) {
    struct Unk1C8 *dialog = SysState.unk_1C8;
    u32 i;

    if (dialog != NULL) {
        dialog->text_id = id;
        dialog->unk_10 = position;
        dialog->unk_12 = size;
        dialog->unk_14 = 0;
        dialog->unk_16 = 0;
        dialog->unk_18 = 0;
        dialog->unk_0 = 0;
        dialog->variable_count = 0;
        for (i = 0; i < 8; i++) dialog->variables[i] = 0;
        dialog->unk_144[0] = 1;
        dialog->unk_144[1] = 0;
        dialog->unk_144[2] = 0;
        dialog->unk_144[3] = 0;
        dialog->unk_144[4] = 0;
        dialog->unk_150 = 16;
        dialog->unk_198_1 = 0;
        dialog->unk_198_2 = 0;
        dialog->unk_198_4 = 0;
        dialog->unk_198_5 = 0;
        dialog->text = GameUiStringById(id);
        F_080BD478();
    }
}

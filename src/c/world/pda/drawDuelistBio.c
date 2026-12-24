#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/PdaRecordScreen.h"

extern const u32 table_17F322C[]; /* the character of each entry */
extern const char *const char_bio_table[];

const char *LoadDuelistFullName(u32 character);
const char *LoadDuelistShortName(u32 character);
void F_080C4BA4(void);

/* a duelist's name and bio, or only the placeholder of an unknown one */
void DrawDuelistBio(u16 duelist) {
    u16 character = table_17F322C[duelist];
    const char *name;

    TextState.large = 1;
    TextState.pixels_4bpp = 1;
    InitTextCanvasWrap(11, 13, 1, 2);
    if ((s32)PdaRecordScreen.known >> duelist & 1) {
        TextState.large = 0;
        DrawText(4, 20, 8, char_bio_table[duelist]);
#ifdef REGION_JP
        name = LoadDuelistFullName(character);
#else
        name = LoadDuelistShortName(character);
#endif
    } else {
        name = str_item;
    }
    DrawCenteredText(0, 44, 2, name, 8, 7);
    CopyTextToBg((u8 *)&VRAM + 0xA940, 0);
    TextState.pixels_4bpp = 0;
    F_080C4BA4();
}

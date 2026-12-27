#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/PdaDuelistsScreen.h"

extern const u32 pda_duelist_characters[]; /* the character of each entry */
extern const char *const char_bio_table[];

const char *LoadDuelistFullName(u32 character);
const char *LoadDuelistShortName(u32 character);
void FillDuelRecordTextMap(void);

/* a duelist's name and bio, or only the placeholder of an unknown one */
void DrawDuelistBio(u16 duelist) {
    u16 character = pda_duelist_characters[duelist];
    const char *name;

    TextState.large = 1;
    TextState.pixels_4bpp = 1;
    InitTextCanvasWrap(11, 13, 1, 2);
    if ((s32)HAS_BIT(PdaDuelistsScreen.known, duelist)) {
        TextState.large = 0;
        DrawText(4, 20, 8, char_bio_table[duelist]);
        name = REGION_JP ? LoadDuelistFullName(character) : LoadDuelistShortName(character);
    } else {
        name = str_item;
    }
    DrawCenteredText(0, 44, 2, name, 8, 7);
    CopyTextToBg(BG_TILE_ADDRESS(2, 0x14A), 0);
    TextState.pixels_4bpp = 0;
    FillDuelRecordTextMap();
}

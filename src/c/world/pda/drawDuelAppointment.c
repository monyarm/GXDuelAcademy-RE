#include "global.h"
#include "game/gfx.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/PdaDuelistsScreen.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"

extern const u32 pda_duelist_characters[];
extern const char *period_icons[];
const char *LoadDuelistShortName(u16 character);
const char *LoadDuelistFullName(u16 character);
void FormatDate(u32 day, char *out, u32 with_weekday);
void PdaFormatTime(u32 day, char *out, u32 with_weekday);
void FillDuelRecordTextMap(void);

/* the text of an appointed duel on the PDA: with whom, on what day and in what period */
void DrawDuelAppointment(u16 days, u16 period) {
    char text[0x200];
#if REGION_JP
    u16 character = pda_duelist_characters[PdaDuelistsScreen.duelist];
#endif
    const char *name;
    const char **icons;
    u16 icon;

#if !REGION_JP
    name = LoadDuelistShortName(pda_duelist_characters[PdaDuelistsScreen.duelist]);
#endif
    TextState.large = 1;
    TextState.pixels_4bpp = 1;
    InitTextCanvasWrap(11, 13, 1, 2);
#if REGION_JP
    name = LoadDuelistFullName(character);
#endif
    DrawCenteredText(0, 44, 2, name, 8, 7);
    if (IS_JAPANESE_ROM()) FormatDate(SaveData.today + days + 1, text, 1);
    else PdaFormatTime(SaveData.today + days + 1, text, 1);
    DrawText(44 - GetTextWidth(text) / 2, 28, 7, text);
    icons = period_icons;
    icon = period % 3;
    DrawText(44 - GetTextWidth(icons[icon]) / 2, 44, 7, icons[icon]);
    DrawText(4, 68, 8, str_request_duel_with);
    CopyTextToBg(BG_TILE_ADDRESS(2, 0x14A), 0);
    TextState.pixels_4bpp = 0;
    FillDuelRecordTextMap();
}

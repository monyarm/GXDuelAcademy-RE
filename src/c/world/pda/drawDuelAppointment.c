#include "global.h"
#include "game/gfx.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/PdaRecordScreen.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"

extern const u32 table_17F322C[];
extern const char *period_icons[];
const char *LoadDuelistShortName(u16 character);
const char *LoadDuelistFullName(u16 character);
void FormatDate(u32 day, char *out, u32 with_weekday);
void PdaFormatTime(u32 day, char *out, u32 with_weekday);
void F_080C4BA4(void);

/* the text of an appointed duel on the PDA: with whom, on what day and in what period */
void DrawDuelAppointment(u16 days, u16 period) {
    char text[0x200];
#ifdef REGION_JP
    u16 character = table_17F322C[PdaRecordScreen.duelist];
#endif
    const char *name;
    const char **icons;
    u16 icon;

#ifndef REGION_JP
    name = LoadDuelistShortName(table_17F322C[PdaRecordScreen.duelist]);
#endif
    TextState.large = 1;
    TextState.pixels_4bpp = 1;
    InitTextCanvasWrap(11, 13, 1, 2);
#ifdef REGION_JP
    name = LoadDuelistFullName(character);
#endif
    DrawCenteredText(0, 44, 2, name, 8, 7);
    if (IS_JAPANESE_ROM()) FormatDate(SaveData.week_day + days + 1, text, 1);
    else PdaFormatTime(SaveData.week_day + days + 1, text, 1);
    DrawText(44 - GetTextWidth(text) / 2, 28, 7, text);
    icons = period_icons;
    icon = period % 3;
    DrawText(44 - GetTextWidth(icons[icon]) / 2, 44, 7, icons[icon]);
    DrawText(4, 68, 8, str_request_duel_with);
    CopyTextToBg((u8 *)&VRAM + 0xA940, 0);
    TextState.pixels_4bpp = 0;
    F_080C4BA4();
}

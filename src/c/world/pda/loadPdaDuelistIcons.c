#include "global.h"
#include "characters.h"
#include "flags.h"
#include "sheets.h"
#include "structs/PdaDuelistsScreen.h"
#include "structs/SaveData.h"

extern const u8 ui_pda_duelist_icons_gray_pal[];
u16 GetFlag(enum Flag flag);
u16 GetPdaIconSlot(u32 character);
void LoadDuelistIcon(void *dst, u32 look, u16 icon);

/* the icons of the duelists: in colour with an open duel record, else gray, or that of nobody */
void LoadPdaDuelistIcons(void) {
    s32 i;

    PdaDuelistsScreen.open_records = 0;
    for (i = 0; i < PDA_DUELIST_COUNT; i++) {
        u16 character = pda_duelist_characters[i];
        s32 look = ICON_IN_COLOR;
        u16 icon;
        u16 x;
        s32 y;

        if (SaveData.characters[character].mail_unlocked && SaveData.characters[character].met) {
            PdaDuelistsScreen.open_records |= MASK_BIT(i);
            PdaDuelistsScreen.known |= MASK_BIT(i);
            icon = GetPdaIconSlot(character);
        } else if (SaveData.characters[character].met || SaveData.characters[character].mail_unlocked) {
            PdaDuelistsScreen.known |= MASK_BIT(i);
            icon = GetPdaIconSlot(character);
            look = ICON_GRAY;
        } else if (character == CHARACTER_CHAZZ && GetFlag(FLAG_CHAZZ_LEFT) == 1) {
            PdaDuelistsScreen.known |= MASK_BIT(i);
            icon = GetPdaIconSlot(character);
            look = ICON_GRAY;
        } else icon = GetPdaIconSlot(CHARACTER_EVERYONE);
        /* four icons of 8 by 4 tiles in a row, the second picture below the first */
        x = i % 4 * 8;
        y = i / 4 * 8;
        LoadDuelistIcon(OBJ_TILE_ADDRESS(x + (u16)y * 32 + 8), look, icon);
        LoadDuelistIcon(OBJ_TILE_ADDRESS(x + (u16)(y + 4) * 32 + 8), look + 1, icon);
    }
    LOAD_PALETTES(OBJ_PALETTE(2), ui_pda_duelist_icons_gray_pal, 9);
}

#include "global.h"
#include "structs/MapMenu.h"
#include "structs/MapIcon.h"

void CopyData(void *dst, const void *src, u32 size);
extern const u16 ui_pda_duelist_icons_pal[];

/* makes the sprites of the characters' icons on the map, hidden */
void CreateCharacterIcons(void) {
    struct MapIcon *icon = MapCharacterIcons;
    u32 i;

    for (i = 0; i < 7; icon++, i++) {
        icon->sprite = AllocateSprite(-192, i * 16 + 16, (i & 3) * 4 + (u16)((i >> 2) * 64 + 128));
        icon->sprite->unk_8_12 = 0;
        icon->sprite->tile = 128;
        icon->sprite->unk_14 &= 31;
        icon->sprite->unk_14 = (icon->sprite->unk_14 & 96) | (((7 - i) * 2 + 2) & 31);
        icon->sprite->flags |= 0x200;
        icon->sprite->flags |= 0x2000;
        icon->sprite->unk_4 = 16;
        icon->sprite->unk_6 = 0;
        icon->unk_6 = 0;
        icon->unk_4 = 0;
    }
    CopyData((void *)&OBJ_PLTT, ui_pda_duelist_icons_pal, 256);
}

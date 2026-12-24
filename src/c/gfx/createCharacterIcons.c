#include "global.h"
#include "structs/MapIcon.h"

void CopyData(void *dst, const void *src, u32 size);
extern const u16 ui_pda_duelist_icons_pal[];

/* hidden at first */
void CreateCharacterIcons(void) {
    struct MapIcon *icon = MapCharacterIcons;
    u32 i;

    for (i = 0; i < 7; icon++, i++) {
        icon->sprite = AllocateSprite(-192, i * 16 + 16, (i & 3) * 4 + (u16)((i >> 2) * 64 + 128));
        icon->sprite->palette = 0;
        icon->sprite->shape = 128; /* 32x32 */
        SET_SPRITE_PRIORITY(icon->sprite, 0);
        SET_SPRITE_ORDER(icon->sprite, ((7 - i) * 2 + 2) & 31);
        HIDE_SPRITE(icon->sprite);
        icon->sprite->flags |= SPRITE_8BPP;
        icon->sprite->origin_x = 16;
        icon->sprite->origin_y = 0;
        icon->unk_6 = 0;
        icon->unk_4 = 0;
    }
    CopyData((void *)&OBJ_PLTT, ui_pda_duelist_icons_pal, 256);
}

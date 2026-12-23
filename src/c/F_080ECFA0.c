#include "global.h"
#include "structs/TextState.h"
#include "structs/SaveData.h"
#include "structs/Unk1DC.h"
u32 F_080EB584(u32 character); /* its icon */
void F_080E3DA8(void *dst, const void *tiles, u16 width, u16 height, u16 color);
extern const u8 ui_pda_duelist_icons[];
struct MapIcon
{
    struct ObjWindowPiece *sprite;
    u32 unk_4;
};
extern struct MapIcon MapCharacterIcons[];

/* loads a character's icon for the map; without one the sprite is hidden, one not met yet shows the unknown icon */
void F_080ECFA0(u32 i, u32 character, u32 unused, u32 icon) {
    struct MapIcon *slot = &MapCharacterIcons[i];
    const u8 *tiles;

    if (character == 0) {
        slot->sprite->flags |= 0x200;
        return;
    }
    if (icon != 36) {
        if (SaveData.characters[character].met) icon = character;
        else icon = 36;
    }
    icon = F_080EB584(icon);
    tiles = icon * 256 + ui_pda_duelist_icons;
    F_080E3DA8((u8 *)&OBJ_VRAM + slot->sprite->unk_8_0 * 64, tiles, 8, 4, 232);
    slot->sprite->flags &= 0xFCFF;
}

#include "global.h"
#include "structs/CardListData.h"
#include "structs/MapMenu.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "structs/CardListScreen.h"

extern const u16 card_total_number;
void FastClearMemory(void *dst, u32 size);
void F_080AF4E8(u16 on, u16 width);

/* draws an entry's name at the top of the list; one that is too wide scrolls */
void DrawEntryName(struct CardListEntry *entry) {
    u32 card = entry->card;

    if (CardListScreen.unk_18D8_0) FastClearMemory(&CardListScreen.bg_maps[2][16], 128);
    TextState.large = 1;
    InitTextCanvasClip(64, 2, 1, 12);
    if (card <= card_total_number && card != 0) {
        const char *name = CardName(card);
        u16 width;

        CardListScreen.draw_entry(1, 2, entry);
        width = GetTextWidth(name);
        if (width > 189) F_080AF4E8(1, width / 8u + 6);
        else F_080AF4E8(0, 0);
    }
    CopyTextToBg((u8 *)&VRAM + 0x9840, 0);
}

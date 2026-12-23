#include "global.h"
#include "structs/PackOpening.h"
#include "structs/SaveData.h"
#include "game/save.h"
#include "game/gfx.h"
#include "game/text.h"

void ShadeRareCardName(void);

struct NamedCard
{
    u32 card:11;
    u32 unk_1_3:7;
    u32 shown:1;
    u32 rarity:2;
    u32 unk_2_5:11;
};

static inline s32 RevealedRarity(struct NamedCard *entry) {
    return entry->shown ? entry->rarity + 1 : 0;
}

/* the name of a card from a pack, coloured by its rarity */
void DrawPackCardName(u16 x, u16 y, struct NamedCard *entry) {
    u32 card = entry->card;
    s32 rarity = RevealedRarity(entry);
    u16 color = 15;

    if (x > 3) x += 64;
    switch (rarity) {
        case 1:
            color = 2;
            break;
        case 2:
            color = 9;
            break;
        case 3:
            color = 10;
            break;
        case 4:
            color = 6;
            break;
    }
    DrawText(x, y, TEXT_OUTLINE | 1, CardName(card));
    DrawText(x, y, color, CardName(card));
    switch (rarity) {
        case 3:
        case 4:
            ShadeRareCardName();
            break;
    }
}

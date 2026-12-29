#include "global.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void PlaySfx(enum Sound sound);
void DrawFirstListPictures(void);
void DrawFirstListName(u32 at, struct CardListEntry *entry);
void PlaceFirstListNames(void);
void DrawCardListCursor(void);

#define NAME_TILES           (BG_TILE_ADDRESS(2, 0))
#define ENTRY_NAME_TILES(at) (NAME_TILES + ((u16)((at) % 6u) * 58 + 322) * 32)

static inline s32 ShownEntries(void) {
    return CardListScreen.scroll[CardListData.active_list].as_pictures ? CARDS_IN_ROW(35, 45, 70, ) : 5;
}

/* the chosen card of a list that is put in order changes places with its neighbour; 0 at the end of the list */
s32 MoveChosenEntry(u16 down) {
    u8 tiles[58 * 32];
    struct CardListHalf *list = &CardListData.lists[0];
    s32 cursor = CardListScreen.scroll[0].cursor;
    s32 rows = ShownEntries();
    u16 top = CardListScreen.scroll[0].top;
    u16 at = top + cursor;
    s32 count = CardListData.lists[0].count;
    u16 to = at;
    s32 step = 0;
    u8 *from_tiles, *to_tiles;

    if (!down) {
        if (to == 0) {
            PlaySfx(SOUND_ERROR);
            return 0;
        }
    } else if (to >= count - 1) {
        PlaySfx(SOUND_ERROR);
        return 0;
    }
    PlaySfx(SOUND_CURSOR);
    if (down) {
        to++;
        if (cursor >= rows - 1) step = 1;
    } else {
        to--;
        if (cursor == 0) step = -1;
    }
    list->groups[CARD_GROUP_ALL][at] = list->groups[CARD_GROUP_ALL][to];
    list->groups[CARD_GROUP_ALL][to] = list->chosen;
    if (CardListScreen.scroll[CardListData.active_list].as_pictures) {
        top += step * CARDS_IN_ROW(7, 9, 14, );
        CardListScreen.scroll[0].top = top;
        CardListScreen.scroll[0].cursor = to - top;
        DrawFirstListPictures();
    } else {
        top += step;
        CardListScreen.scroll[0].top = top;
        CardListScreen.scroll[0].cursor = to - top;
        if (step != 0) {
            DrawFirstListName(to, &CardListData.lists[0].entries[list->groups[CARD_GROUP_ALL][at]]);
            from_tiles = (u8 *)&VRAM + 0x900 + cursor * 128;
            FastClearMemory(from_tiles, 128);
        }
        from_tiles = ENTRY_NAME_TILES(at);
        to_tiles = ENTRY_NAME_TILES(to);
        LoadDataInWordChuncks(tiles, from_tiles, sizeof(tiles));
        LoadDataInWordChuncks(from_tiles, to_tiles, sizeof(tiles));
        LoadDataInWordChuncks(to_tiles, tiles, sizeof(tiles));
        PlaceFirstListNames();
    }
    DrawCardListCursor();
    return 1;
}

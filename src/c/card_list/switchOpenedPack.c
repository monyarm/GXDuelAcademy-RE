#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/ShopState.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

void PlaySfx(enum Sound);
void RenderCardPackTiles(u32 pack);
void MapPackCardPicture(u32 place);
void HideOamEntriesInTileRange(u32 first, u32 last);
void ListOpenedCards(void);
void DrawSortIcon(void);
void DrawFirstListPictures(void);
void ShowFirstListNames(void);
void DrawPackListTitle(u32 pack);
void StartOpenedCardList(void);
void ShowOpenedCardAtCursor(void);
void SetCardMotion(CardMotion16);

#define ROWS_SHOWN 5

/* a key turns to the next pack that was bought; all of them together (PACK_COUNT) are one, too */
#define TURN_PACK(key, pack_at, card_motion, place, turn)            \
    if (SysState.keys_pressed & (key) && !PackOpening.single_pack) { \
        s32 i;                                                       \
        u16 pack = PackOpening.pack;                                 \
                                                                     \
        for (i = 0; i <= PACK_COUNT; i++) {                          \
            pack = (pack_at) % (PACK_COUNT + 1);                     \
            if (pack == PACK_COUNT) break;                           \
            if (ShopState.basket[pack]) break;                       \
        }                                                            \
        if (PackOpening.pack != pack) {                              \
            PackOpening.pack = pack;                                 \
            motion = card_motion;                                    \
            RenderCardPackTiles(PackOpening.pack);                   \
            MapPackCardPicture(place);                               \
            PackOpening.animation_state = turn;                      \
            PackOpening.animation_timer = 0;                         \
            changed = 1;                                             \
        }                                                            \
    }

/* left and right in the list of the opened cards: those of another pack; 1 if there is one */
s32 SwitchOpenedPack(void) {
    CardMotion16 motion = CARD_MOTION_HIDDEN;
    s32 changed = 0;
    u16 count;

    TURN_PACK(KEY_LEFT, PackOpening.pack - i + PACK_COUNT, CARD_MOTION_COVER, 0, PACK_LIST_TO_PREVIOUS)
    TURN_PACK(KEY_RIGHT, PackOpening.pack + i + 1, CARD_MOTION_UNCOVER, 2, PACK_LIST_TO_NEXT)
    if (changed) {
        HideOamEntriesInTileRange(0x2BB, 0x2BB);
        ListOpenedCards();
        DrawSortIcon();
        if (CardListScreen.scroll[0].as_pictures) DrawFirstListPictures();
        else ShowFirstListNames();
        DrawPackListTitle(PackOpening.pack);
        count = CardListData.lists[0].group_counts[CardListData.lists[0].group];
        PlaySfx(SOUND_CURSOR);
        if (count == 0) {
            StartOpenedCardList();
            return 1;
        }
        if (ACTIVE_SCROLL.top > count - ROWS_SHOWN) {
            if (count <= (u32)ROWS_SHOWN) {
                ACTIVE_SCROLL.top = 0;
                if (ACTIVE_SCROLL.cursor >= count) ACTIVE_SCROLL.cursor = count - 1;
            } else ACTIVE_SCROLL.top = count - ROWS_SHOWN;
        }
        ShowOpenedCardAtCursor();
        SetCardMotion(motion);
        PackOpening.mode = LIST_MODE_CARDS;
        return 1;
    }
    return 0;
}

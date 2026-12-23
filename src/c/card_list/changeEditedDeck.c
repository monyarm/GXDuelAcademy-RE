#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "game/card_list.h"

void F_080AC14C(u32);
void PlaySfx(u32 id);
void F_080AC288(void);
void F_080BB140(u32 list, u32 deck);
void F_080AB268(u32 list, u32 deck);
void F_080ABE58(void);
void F_080AE8F4(void);
void F_080B31B4(void);

/* changes the deck being edited; 1 once it is shown (or for a number that is no deck's) */
s32 ChangeEditedDeck(u16 deck) {
    if (deck > 7) return 1;
    switch (CardListScreen.unk_1902) {
        case 0:
            if (CardListScreen.deck != deck) {
                CardListQueue.unk_0_0 = 1;
                CardListScreen.deck = deck;
                F_080AC14C(0);
                CardListScreen.unk_1902++;
                PlaySfx(SOUND_CURSOR);
            }
            break;
        case 1:
            F_080AC288();
            if (CardListData.unk_E188_0) F_080BB140(1, deck);
            else F_080AB268(1, deck);
            F_080ABE58();
            if (CardListScreen.scroll[1].unk_0_5) F_080AE8F4();
            else F_080B31B4();
            CardListQueue.unk_0_0 = 0;
            CardListScreen.unk_1902 = 0;
            return 1;
    }
    return 0;
}

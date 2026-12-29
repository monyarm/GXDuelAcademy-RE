#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "game/card_list.h"

void DrawDeckCursor(u32);
void PlaySfx(enum Sound id);
void DrawDeckListTitles(void);
void FillListWithTutorialCards(u32 list, u32 deck);
void FillListWithEditedDeck(u32 list, u32 deck);
void CountListedCards(void);
void DrawSecondListPictures(void);
void ShowSecondListNames(void);

/* 1 once it is shown (or for a number that is no deck's) */
s32 ChangeEditedDeck(u16 deck) {
    if (deck > 7) return 1;
    switch (CardListScreen.box_frame) {
        case 0:
            if (CardListScreen.deck != deck) {
                CardListQueue.box_moving = 1;
                CardListScreen.deck = deck;
                DrawDeckCursor(0);
                CardListScreen.box_frame++;
                PlaySfx(SOUND_CURSOR);
            }
            break;
        case 1:
            DrawDeckListTitles();
            if (CardListData.tutorial) FillListWithTutorialCards(1, deck);
            else FillListWithEditedDeck(1, deck);
            CountListedCards();
            if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
            else ShowSecondListNames();
            CardListQueue.box_moving = 0;
            CardListScreen.box_frame = 0;
            return 1;
    }
    return 0;
}

#include "global.h"
#include "game/card.h"
#include "structs/CardDetailScreen.h"

void F_08002628(void);

/* sets up the screen that shows a card and its text */
void OpenCardDetailScreen(u16 card, u16 a, void *b, void *text_canvas) {
    F_08002628();
    CardDetailScreen.card = card;
    CardDetailScreen.atk = CARD_STATS_ATK(card_stats[card]) * 10;
    CardDetailScreen.def = CARD_STATS_DEF(card_stats[card]) * 10;
    CardDetailScreen.frames_left = a;
    CardDetailScreen.unk_24 = b;
    CardDetailScreen.text_canvas = text_canvas;
    CardDetailScreen.is_token = 0;
}

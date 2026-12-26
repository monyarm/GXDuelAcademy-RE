#include "global.h"
#include "game/card.h"
#include "structs/CardDetailScreen.h"

void ClearCardDetailScreen(void);

void OpenCardDetailScreen(u16 card, u16 frames_left, struct SpriteList *sprites, void *text_canvas) {
    ClearCardDetailScreen();
    CardDetailScreen.card = card;
    CardDetailScreen.atk = CARD_STATS_ATK(card_stats[card]) * 10;
    CardDetailScreen.def = CARD_STATS_DEF(card_stats[card]) * 10;
    CardDetailScreen.frames_left = frames_left;
    CardDetailScreen.sprites = sprites;
    CardDetailScreen.text_canvas = text_canvas;
    CardDetailScreen.is_token = 0;
}

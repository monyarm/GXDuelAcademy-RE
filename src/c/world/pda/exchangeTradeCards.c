#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "game/screen.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/CardTrade.h"
#include "structs/DuelField.h"
#include "structs/LinkQueue.h"
#include "structs/LinkState.h"
#include "structs/ObjAnime.h"
#include "structs/SysState.h"

void DrawTradeSprites(void);
void ShowTradeCard(u16 card);
void StartDuelLink(void);
u16 SendTradedCards(u16 card, u16 answered);
void TradeCards(u16 given, u16 received);
void LeaveLinkDuel(void);

/* frames to wait for the other player */
#define TRADE_TIMEOUT 480

/* tells the other player the card and waits for theirs; 1 when both cards have been traded, or the other player is gone */
s32 ExchangeTradeCards(void) {
    s32 slide;

    DrawTradeSprites();
    switch (CardTrade.substep) {
        case 0:
            ObjAnimeSetAnim(&CardTrade.signal, 3, 1);
            CardTrade.substep++;
            return 0;
        case 1:
            CardTrade.slide -= 8;
            slide = (s8)CardTrade.slide;
            if (slide < 0) slide = -slide;
            if (slide > 47) CardTrade.substep++;
            CardTrade.frames = 0;
            return 0;
        case 2:
            StartDuelLink();
            if (!LinkState.sio.multi.is_child && !(REG_SIOCNT & 8)) {
                CardTrade.frames++;
#if REGION_JP
                if (CardTrade.frames > TRADE_TIMEOUT) {
#else
                if (CardTrade.frames > TRADE_TIMEOUT || DUEL_FIELD->select.link_lost) {
#endif
                    CardTrade.failed = 1;
                    break;
                }
            } else {
                SysState.link_queue->offered_card = 0;
                SysState.link_queue->answered_card = 0;
                CardTrade.frames = 0;
                CardTrade.substep++;
                return 0;
            }
            return 0;
        case 3:
#if REGION_JP
            if (SysState.link_queue->connection_lost) {
            lost:
#else
            if (SysState.link_queue->connection_lost || DUEL_FIELD->select.link_lost) {
#endif
                CardTrade.failed = 1;
                break;
            }
            CardTrade.frames++;
            if (CardTrade.frames > TRADE_TIMEOUT) {
                CardTrade.failed = 1;
                break;
            }
            if (!LinkState.sio.multi.is_child && SysState.frame_count % 120 == 0) {
                StartDuelLink();
                SysState.link_queue->offered_card = 0;
                SysState.link_queue->answered_card = 0;
            } else {
                SendTradedCards(CardTrade.card, SysState.link_queue->offered_card);
                if (SysState.link_queue->answered_card == CardTrade.card) {
                    CardTrade.received_card = SysState.link_queue->offered_card;
                    CardTrade.substep++;
                }
            }
            return 0;
        case 4:
#if REGION_JP
            if (SysState.link_queue->connection_lost) goto lost;
#else
            if (SysState.link_queue->connection_lost || DUEL_FIELD->select.link_lost) {
                CardTrade.failed = 1;
                break;
            }
#endif
            SendTradedCards(CardTrade.card, SysState.link_queue->offered_card);
            TradeCards(CardTrade.card, CardTrade.received_card);
            CardTrade.substep++;
            return 0;
        case 5:
            SendTradedCards(CardTrade.card, SysState.link_queue->offered_card);
            if (CardTrade.failed) return 1;
            InitTextCanvas(15, 2);
            TextState.large = 0;
            SELECT_FONT_GLYPHS();
            DrawText(2, 3, 0x2008, str_traded_cards);
            DrawText(2, 3, 7, str_traded_cards);
            CopyTextToBg(BG_TILE_ADDRESS(1, 258), 0);
            ShowTradeCard(CardTrade.received_card);
            CardTrade.substep++;
            return 0;
        case 6:
            SendTradedCards(CardTrade.card, SysState.link_queue->offered_card);
            CardTrade.slide += 8;
            if ((s8)CardTrade.slide == 0) CardTrade.substep++;
            return 0;
    }
    LeaveLinkDuel();
    return 1;
}

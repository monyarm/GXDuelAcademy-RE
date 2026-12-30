#include "global.h"
#include "structs/ActionQueue.h"
#include "card_ids.h"
#include "game/action.h"
#include "structs/Duelist.h"

#define DUELIST Duelist[player]

/* starts or ends what a card does to a player besides its links, by the card's id */
void ActionCardEffect(void) {
    s32 player = ACTION_PLAYER();
    enum CardId card = ActionQueue.current.params[0];

    switch ((s32)card) {
        case CARD_WABOKU:
            DUELIST.waboku_active = ActionQueue.current.params[1];
            break;
        case CARD_ORD_5063:
            DUELIST.unused_2AEB_2 = ActionQueue.current.params[1];
            break;
        case CARD_ORD_5222:
            DUELIST.dark_necrofear_active = ActionQueue.current.params[1];
            break;
        case CARD_ORD_5267:
            DUELIST.destruction_punch_active = ActionQueue.current.params[1];
            break;
        case CARD_ORD_5312:
            DUELIST.unused_2AEC = ActionQueue.current.params[1];
            break;
        case CARD_HINO_KAGU_TSUCHI:
            DUELIST.hino_kagu_tsuchi_active = ActionQueue.current.params[1];
            break;
        case CARD_ORD_5404:
            DUELIST.drop_off_active = ActionQueue.current.params[1];
            break;
        case CARD_ORD_5433:
            DUELIST.unused_2AEE_2 = ActionQueue.current.params[1];
            break;
        case CARD_ORD_5535:
            DUELIST.hieroglyph_lithograph_active = ActionQueue.current.params[1];
            break;
        case CARD_METEORAIN:
            DUELIST.piercing_damage = ActionQueue.current.params[1];
            break;
        case CARD_FINAL_COUNTDOWN:
            DUELIST.countdown_active = ActionQueue.current.params[1];
            break;
        case CARD_MOKEY_MOKEY_SMACKDOWN:
            DUELIST.mokey_mokey_smackdown_active = ActionQueue.current.params[1];
            break;
        case CARD_THREATENING_ROAR:
            DUELIST.threatening_roar_active = ActionQueue.current.params[1];
            break;
        case CARD_ORD_6284:
            DUELIST.deck_devastation_virus_turns = ActionQueue.current.params[1];
            break;
        case CARD_WINGED_KURIBOH:
            DUELIST.winged_kuriboh_active = ActionQueue.current.params[1];
            break;
        case CARD_KAMINOTE_BLOW:
            DUELIST.kaminote_blow_active = ActionQueue.current.params[1];
            break;
        case CARD_POWER_BOND:
            DUELIST.power_bond_count = ActionQueue.current.params[1];
            break;
    }
    ActionQueue.running = 0;
}

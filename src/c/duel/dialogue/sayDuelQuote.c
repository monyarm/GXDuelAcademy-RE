#include "global.h"
#include "card_ids.h"
#include "duels.h"
#include "game/duel.h"
#include "structs/DuelProgress.h"
#include "structs/DuelQuote.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 PutOpponentCardOnDeckTop(enum CardId id);
s32 StringLength(const char *text);
void ReplaceMonsterOrSpellInTemplate(const char *template, const char *first, const char *second);

void SayDuelQuote(enum Character character, enum QuoteSituation situation, const char *card,
                  const char *other) {
    enum Action action = ACTION_DUELIST_SPEAKS;
    u16 bit = MASK_BIT(situation);
    u32 portrait;

    if (SysState.duel_linked) return;
    if (SysState.duel_kind != DUEL_KIND_CHARACTER) return;
    if (!DuelProgress.demo && (!SAVE_SHOW_CUT_INS || DuelState.shown_quotes & bit)) return;
    DuelState.shown_quotes |= bit;
    switch (situation) {
        case QUOTE_DRAW:
        case QUOTE_SUMMON:
        case QUOTE_SPECIAL_SUMMON:
        case QUOTE_FUSION_SUMMON:
        case QUOTE_SPELL:
        case QUOTE_EFFECT:
        case QUOTE_TRAP:
        case QUOTE_DIRECT_ATTACK:
        case QUOTE_WINNING_ATTACK:
        case QUOTE_ATTACK:
        case QUOTE_MONSTER_DESTROYED:
        case QUOTE_DEFEATED:
        case QUOTE_END_TURN:
            break;
        case QUOTE_DAMAGED:
            /* the best duelists draw what they need */
            switch (character) {
                case CHARACTER_JADEN:
                    if (!(u16)PutOpponentCardOnDeckTop(CARD_RAIGEKI) &&
                        !(u16)PutOpponentCardOnDeckTop(CARD_DARK_HOLE) &&
                        !(u16)PutOpponentCardOnDeckTop(CARD_MIRROR_FORCE) &&
                        !(u16)PutOpponentCardOnDeckTop(CARD_NEGATE_ATTACK))
                        PutOpponentCardOnDeckTop(CARD_POLYMERIZATION);
                    break;
                case CHARACTER_ZANE:
                    PutOpponentCardOnDeckTop(CARD_POWER_BOND);
                    PutOpponentCardOnDeckTop(CARD_CYBER_DRAGON);
                    break;
            }
            break;
        default:
            return;
    }
    if (StringLength(char_duel_quote_table[situation][SysState.duel_opponent].text) > 0) {
        portrait = char_duel_portraits[SysState.duel_opponent];
        if (SysState.duel_kind == DUEL_KIND_CHARACTER) {
            if (SysState.duel == CYBER_END_DUEL) portrait = CHARACTER_28;
        }
        ReplaceMonsterOrSpellInTemplate(char_duel_quote_table[situation][SysState.duel_opponent].text, card,
                                        other);
        if (char_duel_quote_table[situation][SysState.duel_opponent].has_cut_in) action = ACTION_SHOW_CUT_IN;
        QueueActionParams3(
            action, (u8)portrait | char_duel_quote_table[situation][SysState.duel_opponent].expression << 8,
            WORD_PARAMS(DuelState.message));
    }
}

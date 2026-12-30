#include "global.h"
#include "game/link_duel.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"

void PlayDuelMusic(void);
void QueueDuelCommand(u16 command, const void *data, u32 size);
s32 AskForDiscard(u32 player, u16 what, u16 unused, u16 by_opponent);
s32 AskForDiscardExcept(u32 player, u16 what, u16 unused, u16 by_opponent);
s32 DiscardRandomHandCards(u32 player, u16 unused, u16 count);
s32 AskForDelinquentDuoDiscard(u32 player);
s32 BanishRandomHandCards(u32 player, u16 unused, u16 count);
s32 CallCoinToss(u32 player);
s32 TossThreeCoins(u32 player);
s32 AskLevelStep(void);
s32 AskCardType(void);
s32 AskTypeStep(void);
s32 AskAttributeStep(void);
s32 ShowCardToPlayer(void);
s32 AskForMagicArmShieldTarget(void);
s32 AskAboutGilasaurus(void);
s32 AskForTribute(u32 player, u16 request, u16 card_location);
s32 AskForPainfulChoice(void);
s32 AskForMonsterToSummon(u32 player, u16 card, u16 source);
s32 AskForEffectOrder(u32 player);
s32 AskToAttackAgain(u32 player);
s32 AskForSpellCounters(u32 player);

/* carries out what a player is asked, a step a frame; 0 when nobody is asked. The player at the other GBA answers
   over the link, and gets this one's answers the same way */
s32 ProcessTargetSelectRequest(void) {
    u16 done;

    if (!DUEL_FIELD->select.asking) return 0;
    if (DUEL_FIELD->select.linked && DUEL_FIELD->select.request_player) {
        done = DuelEngine.target_request_answered;
    } else {
        switch (DUEL_FIELD->select.request) {
            case REQUEST_DISCARD:
                done = AskForDiscard(DUEL_FIELD->select.request_player, DUEL_FIELD->select.request_args[0],
                                     DUEL_FIELD->select.request_args[1] & 1,
                                     DUEL_FIELD->select.request_args[1] & 2);
                break;
            case REQUEST_DISCARD_EXCEPT:
                done = AskForDiscardExcept(
                    DUEL_FIELD->select.request_player, DUEL_FIELD->select.request_args[0],
                    DUEL_FIELD->select.request_args[1] & 1, DUEL_FIELD->select.request_args[1] & 2);
                break;
            case REQUEST_RANDOM_DISCARD:
                done = DiscardRandomHandCards(DUEL_FIELD->select.request_player,
                                              DUEL_FIELD->select.request_args[0],
                                              DUEL_FIELD->select.request_args[1]);
                break;
            case REQUEST_DELINQUENT_DUO_DISCARD:
                done = AskForDelinquentDuoDiscard(DUEL_FIELD->select.request_player);
                break;
            case REQUEST_RANDOM_BANISH:
                done = BanishRandomHandCards(DUEL_FIELD->select.request_player,
                                             DUEL_FIELD->select.request_args[0],
                                             DUEL_FIELD->select.request_args[1]);
                break;
            case REQUEST_COIN_CALL:
                done = CallCoinToss(DUEL_FIELD->select.request_player);
                break;
            case REQUEST_THREE_COINS:
                done = TossThreeCoins(DUEL_FIELD->select.request_player);
                break;
            case REQUEST_LEVEL:
                done = AskLevelStep();
                break;
            case REQUEST_CARD_TYPE:
                done = AskCardType();
                break;
            case REQUEST_TYPE:
                done = AskTypeStep();
                break;
            case REQUEST_ATTRIBUTE:
                done = AskAttributeStep();
                break;
            case REQUEST_SHOW_CARD:
                done = ShowCardToPlayer();
                break;
            case REQUEST_MAGIC_ARM_SHIELD_TARGET:
                done = AskForMagicArmShieldTarget();
                break;
            case REQUEST_GILASAURUS:
                done = AskAboutGilasaurus();
                break;
            case REQUEST_TRIBUTE:
                done = AskForTribute(DUEL_FIELD->select.request_player, DUEL_FIELD->select.request_args[0],
                                     DUEL_FIELD->select.request_args[1]);
                break;
            case REQUEST_PAINFUL_CHOICE:
                done = AskForPainfulChoice();
                break;
            case REQUEST_MONSTER_TO_SUMMON:
                done = AskForMonsterToSummon(DUEL_FIELD->select.request_player,
                                             DUEL_FIELD->select.request_args[0],
                                             DUEL_FIELD->select.request_args[1]);
                break;
            case REQUEST_EFFECT_ORDER:
                done = AskForEffectOrder(DUEL_FIELD->select.request_player);
                break;
            case REQUEST_ATTACK_AGAIN:
                done = AskToAttackAgain(DUEL_FIELD->select.request_player);
                break;
            case REQUEST_SPELL_COUNTERS:
                done = AskForSpellCounters(DUEL_FIELD->select.request_player);
                break;
            default:
                return 0;
        }
    }
    if (done) {
        if (DUEL_FIELD->select.linked && !DUEL_FIELD->select.request_player)
            QueueDuelCommand(DUEL_COMMAND_TARGET_ANSWERS, DUEL_FIELD->select.answers,
                             sizeof(DUEL_FIELD->select.answers));
        DUEL_FIELD->select.asking = 0;
        PlayDuelMusic();
    }
    return 1;
}

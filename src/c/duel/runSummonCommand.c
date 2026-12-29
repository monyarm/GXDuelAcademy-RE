#include "global.h"
#include "structs/MonsterRecord.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "card_predicates/summoned_by_banishing_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

extern const char *const tribute_prompts[];

void AskYesOrNoQuestion(const char *question);
void AskQuestion(const char *question);
s32 PickFieldLocation(enum PickMask mask);
u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);
s32 CountMonsters(u32 player);
void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void PayLifePoints(u32 player, u32 amount);
void PayForChainEnergy(u32 player);
void RecordNormalSummon(u32 player, u32 location, u32 tributes, u32 face_up);
void RecordSpecialSummonAskPosition(u32 player, u32 location, u32 face_up, enum SummonFlags flags);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 values);
s32 OfferForCut4380(void);
s32 OfferMagnetWarriors(void);
s32 BanishToSummon(u32 player, u32 location);
s32 AskSummonWithoutTribute(u32 player, u32 card);
s32 TargetGradius(u32 player);
s32 TributeTwoOpponentMonsters(u32 player);
s32 OfferWarriorOfZera(void);
s32 DiscardToSummon(u32 player, u32 location);
s32 OfferRedEyesBDragon(void);
s32 BanishRocksToSummon(u32 player);
s32 OfferMonkFighter(void);
s32 OfferLeviaDragonDaedalus(void);

#define COMMAND_CARD LOCATION_CARD(DuelState.command_location)
#define SPECIAL_SUMMON(flags)                                                \
    RecordSpecialSummonAskPosition(0, DuelState.command_location, 1, flags); \
    PayForChainEnergy(0)
#define END_COMMAND()                       \
    DUEL_FIELD->select.command_running = 0; \
    return

/* summons or Sets a monster from the hand: by the rule in its own text, or with the Tributes its level asks for */
void RunSummonCommand(u16 face_up, u16 special) {
    char unused[256];

    switch (DUEL_FIELD->select.command_step) {
        case 0:
            DUEL_FIELD->select.summon_cost_step = 0;
            DUEL_FIELD->select.summon_cost_paid = 0;
            DUEL_FIELD->select.command_step++;
        case 1:
            switch (card_number_to_id[COMMAND_CARD.card]) {
                case CARD_ORD_4380:
                    if (!OfferForCut4380()) return;
                    PayForChainEnergy(0);
                    END_COMMAND();
                case CARD_VALKYRION_THE_MAGNA_WARRIOR:
                    if (!OfferMagnetWarriors()) return;
                    PayForChainEnergy(0);
                    END_COMMAND();
                case CARD_THE_FIEND_MEGACYBER:
                    if (!special) break;
                    SPECIAL_SUMMON(SUMMON_PROPER);
                    END_COMMAND();
                case CARD_ORD_5222:
                    SUMMONED_BY_BANISHING_CASES
                    if (!BanishToSummon(0, DuelState.command_location)) return;
                    SPECIAL_SUMMON(SUMMON_PROPER);
                    END_COMMAND();
                case CARD_SWIFT_GAIA_THE_FIERCE_KNIGHT:
                    if (!AskSummonWithoutTribute(0, COMMAND_CARD.card)) return;
                    RecordNormalSummon(0, DuelState.command_location, 0xFFFFFF, 1);
                    PayForChainEnergy(0);
                    END_COMMAND();
                case CARD_GRADIUS_OPTION:
                    if (!TargetGradius(0)) return;
                    SPECIAL_SUMMON(SUMMON_PROPER);
                    END_COMMAND();
                case CARD_LAVA_GOLEM:
                    if (!TributeTwoOpponentMonsters(0)) return;
                    SPECIAL_SUMMON(SUMMON_PROPER);
                    END_COMMAND();
                case CARD_ARCHLORD_ZERATO:
                    if (!OfferWarriorOfZera()) return;
                    SPECIAL_SUMMON(SUMMON_PROPER);
                    END_COMMAND();
                case CARD_ANDRO_SPHINX:
                case CARD_SPHINX_TELEIA:
                    if (!special) break;
                    PayLifePoints(0, 500);
                    SPECIAL_SUMMON(SUMMON_PROPER);
                    END_COMMAND();
                case CARD_TRICKY:
                    if (!special) break;
                    if (!DiscardToSummon(0, DuelState.command_location)) return;
                    SPECIAL_SUMMON(SUMMON_PROPER);
                    END_COMMAND();
                case CARD_RED_EYES_DARKNESS_DRAGON:
                    if (!OfferRedEyesBDragon()) return;
                    SPECIAL_SUMMON(SUMMON_PROPER);
                    END_COMMAND();
                case CARD_MEGAROCK_DRAGON:
                    if (!BanishRocksToSummon(0)) return;
                    SPECIAL_SUMMON(SUMMON_PROPER);
                    END_COMMAND();
                case CARD_MASTER_MONK:
                    if (!OfferMonkFighter()) return;
                    SPECIAL_SUMMON(SUMMON_PROPER);
                    END_COMMAND();
                case CARD_OCEAN_DRAGON_LORD_NEO_DAEDALUS:
                    if (!OfferLeviaDragonDaedalus()) return;
                    SPECIAL_SUMMON(SUMMON_PROPER);
                    END_COMMAND();
                case CARD_CYBER_DRAGON:
                    if (CountMonsters(LOCATION_PLAYER(COMMAND_CARD.zone)) == 0 &&
                        CountMonsters(OPPONENT(LOCATION_PLAYER(COMMAND_CARD.zone))) > 0) {
                        SPECIAL_SUMMON(0);
                        END_COMMAND();
                    }
                    break;
                case CARD_ELEMENTAL_HERO_BUBBLEMAN:
                    if (LOCATION_SLOT(COMMAND_CARD.zone) == ZONE_HAND &&
                        Duelist[LOCATION_PLAYER(COMMAND_CARD.zone)].hand_count == 1 && special) {
                        SPECIAL_SUMMON(SUMMON_PROPER);
                        END_COMMAND();
                    }
                    break;
            }
            switch (COMMAND_CARD.level) {
                case 0 ... 4:
                    if (special) {
                        SPECIAL_SUMMON(SUMMON_PROPER);
                        if (card_number_to_id[COMMAND_CARD.card] == CARD_GILASAURUS)
                            TriggerCardEffectEventAtLocation(
                                EFFECT_TRIGGER(0, CARD_EFFECT_EVENT_SPECIAL_SUMMONED, ORIGIN_MONSTER,
                                               DuelState.command_location),
                                DuelState.command_location);
                    } else {
                        RecordNormalSummon(0, DuelState.command_location, 0xFFFFFF, face_up);
                    }
                    DUEL_FIELD->select.command_running = 0;
                    break;
                case 5:
                case 6:
                    AskYesOrNoQuestion(tribute_prompts[0]);
                    DUEL_FIELD->select.summon_cost_cards = 0;
                    DUEL_FIELD->select.command_step = 10;
                    break;
                default:
                    AskYesOrNoQuestion(tribute_prompts[1]);
                    DUEL_FIELD->select.summon_cost_cards = 0;
                    DUEL_FIELD->select.command_step++;
                    break;
            }
            return;
        case 2:
            if (PromptState.answer == 0) {
                END_COMMAND();
            }
            DUEL_FIELD->select.command_step++;
        case 3:
            AskQuestion(tribute_prompts[2]);
            DUEL_FIELD->select.command_step++;
            return;
        case 4: {
            u32 location;
            enum TributeFor tribute_for;

            if (SysState.keys_pressed & KEY_B) {
                DUEL_FIELD->select.summon_cost_cards = 0;
                DUEL_FIELD->select.command_step = 0;
                return;
            }
            if (!PickFieldLocation(PICK_MONSTER)) return;
            location = DUEL_FIELD->select.picked_location;
            tribute_for = TRIBUTE_FOR_NORMAL_SUMMON;
            if (special) tribute_for = TRIBUTE_FOR_SPECIAL_SUMMON;
            if (CanTributeCard(location, tribute_for, DuelState.command_location)) {
                DUEL_FIELD->select.summon_cost_cards = location;
                PlaySfx(SOUND_CONFIRM);
                QueueActionParams(ACTION_REFRESH_SELECTED_CARD, (u16)location, 1);
                DUEL_FIELD->select.command_step++;
            } else {
                PlaySfx(SOUND_ERROR);
            }
            return;
        }
        case 5:
            DUEL_FIELD->select.command_step++;
            return;
        case 6:
            AskQuestion(tribute_prompts[3]);
            DUEL_FIELD->select.command_step++;
            return;
        case 7: {
            u32 location;
            enum TributeFor tribute_for;

            if (SysState.keys_pressed & KEY_B) {
                DUEL_FIELD->select.summon_cost_cards = 0;
                DUEL_FIELD->select.command_step = 0;
                return;
            }
            if (!PickFieldLocation(PICK_MONSTER)) return;
            location = DUEL_FIELD->select.picked_location;
            if (DUEL_FIELD->select.summon_cost_cards != location) {
                tribute_for = TRIBUTE_FOR_NORMAL_SUMMON;
                if (special) tribute_for = TRIBUTE_FOR_SPECIAL_SUMMON;
                if (CanTributeCard(location, tribute_for, DuelState.command_location)) {
                    PlaySfx(SOUND_CONFIRM);
                    QueueActionParams(ACTION_REFRESH_SELECTED_CARD, location, 1);
                    location <<= 8;
                    DUEL_FIELD->select.summon_cost_cards =
                        location | (u8)DUEL_FIELD->select.summon_cost_cards;
                    DUEL_FIELD->select.command_step++;
                    return;
                }
            }
            PlaySfx(SOUND_ERROR);
            return;
        }
        case 8:
            if (special) {
                CleanupCardActions();
                SendCardToGraveyard((u8)DUEL_FIELD->select.summon_cost_cards,
                                    CARD_MOVE_TRIBUTED | CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
                SendCardToGraveyard(HIGH_BYTE(DUEL_FIELD->select.summon_cost_cards),
                                    CARD_MOVE_TRIBUTED | CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
                ProcessCardActions();
                SPECIAL_SUMMON(SUMMON_PROPER);
            } else {
                RecordNormalSummon(0, DuelState.command_location,
                                   DUEL_FIELD->select.summon_cost_cards | NO_THIRD_TRIBUTE, face_up);
            }
            END_COMMAND();
        case 10:
            if (PromptState.answer == 0) {
                END_COMMAND();
            }
            AskQuestion(tribute_prompts[4]);
            DUEL_FIELD->select.command_step++;
            return;
        case 11: {
            u32 location, tribute_for;

            if (SysState.keys_pressed & KEY_B) {
                DUEL_FIELD->select.summon_cost_cards = 0;
                DUEL_FIELD->select.command_step = 0;
                return;
            }
            if (!PickFieldLocation(PICK_MONSTER)) return;
            location = DUEL_FIELD->select.picked_location;
            tribute_for = TRIBUTE_FOR_NORMAL_SUMMON;
            if (special) tribute_for = TRIBUTE_FOR_SPECIAL_SUMMON;
            if (CanTributeCard(location, tribute_for, DuelState.command_location)) {
                PlaySfx(SOUND_CONFIRM);
                QueueActionParams(ACTION_REFRESH_SELECTED_CARD, location, 1);
                DUEL_FIELD->select.summon_cost_cards = HALFWORD(location, LOCATION_NONE);
                DUEL_FIELD->select.command_step++;
            } else {
                PlaySfx(SOUND_ERROR);
            }
            return;
        }
        case 12:
            if (special) {
                CleanupCardActions();
                SendCardToGraveyard((u8)DUEL_FIELD->select.summon_cost_cards,
                                    CARD_MOVE_TRIBUTED | CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
                ProcessCardActions();
                SPECIAL_SUMMON(SUMMON_PROPER);
            } else {
                RecordNormalSummon(0, DuelState.command_location,
                                   DUEL_FIELD->select.summon_cost_cards | 0xFF0000, face_up);
            }
            END_COMMAND();
        default:
            END_COMMAND();
    }
}

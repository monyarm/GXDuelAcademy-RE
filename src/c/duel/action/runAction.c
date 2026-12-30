#include "global.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

void ActionRefreshSelectedCard(void);
void ActionShowCard(void);
void ActionRefreshCardStats(void);
void ActionShowMessage(void);
void ActionShowFullText(void);
void ActionFixCursorInfo(void);
void ActionShowSelectScreen(void);
void ActionPointToZone(void);
void ActionBeginTurn(void);
void ActionFinishTurn(void);
void ActionShowTurnPass(void);
void ActionEndDuel(void);
void ActionShowMatchResult(void);
void ActionShowExodia(void);
void ActionShowDestinyBoard(void);
void ActionShowFinalCountdown(void);
void ActionShowTimeUp(void);
void ActionTossCoin(void);
void RunCoinFlipAction(void);
void ActionRollDie(void);
void ActionSetLifePoints(void);
void ActionFadeIn(void);
void ActionFadeOut(void);
void ActionStartDuel(void);
void ActionShowDuelNumber(void);
void RefreshAllCardStats(void);
void ActionPlaceToken(void);
void ActionChangeField(void);
void ActionBlockMonsterZone(void);
void ActionShowChain(void);
void ActionShowJustAMoment(void);
void ActionShowSurrender(void);
void ActionChangeLifePoints(s32 gain);
void ActionPayLifePoints(void);
void ActionSkipTurn(void);
void ActionSetDropOffActive(void);
void ActionSkipDraw(void);
void ActionSkipStandby(void);
void ActionSkipBattle(void);
void ActionEndBattlePhase(void);
void ActionForbidPositionChanges(void);
void ActionSetSummonLimits(void);
void ActionLimitNextSummons(void);
void ActionListLocation(void);
void ActionCardEffect(void);
void ActionEnterPhase(enum Phase phase);
void ActionEnterBattlePhase(void);
void ActionDrawCards(void);
void ActionShuffleDeck(void);
void ActionHighlightZone(void);
void ActionShowCardMove(void);
void ActionChangePosition(void);
void ActionFlipCard(void);
void ActionSetCardFlag(void);
void ActionClearCardFlag(void);
void ActionSetEffectValue(void);
void ActionSetEffectValueBytes(void);
void ActionSetTurnCounter(void);
void ActionIncrementTurnCounter(void);
void ActionDecrementTurnCounter(void);
void ActionResetTurnCounter(void);
void ActionSetSpellCounters(void);
void ActionAddSpellCounter(void);
void ActionRemoveSpellCounters(void);
void ActionClearSpellCounters(void);
void ActionSetSummonFlags(void);
void ActionLinkEquip(void);
void ActionLinkEquipCard(void);
void ActionLinkCard(void);
void ActionLinkCardOrZone(void);
void ActionUnlinkCard(void);
void ActionUnlinkCardWithTemporaryLinks(void);
void ActionClearLinkedBy(void);
void ActionSetCardNegated(void);
void NegateChainLink(void);
void ActionSetLifetime(void);
void ActionSetAttackLockTurns(void);
void ActionEndLinksOfKind(void);
void ActionShowHandCard(void);
void ActionShowSummonedMonster(void);
void ActionShowSummonFromHand(void);
void ActionHighlightCard(void);
void ActionShowCardToGraveyard(void);
void ActionShowCardCutIn(void);
void ActionShowDeckTopCard(void);
void ActionSetCardEffectFlags(void);
void ActionOpenBattleDisplay(void);
void ActionRunBattleDisplay(void);
void InitializeBattleAttackFlags(void);
void ClearAllMonsterCanAttackFlags(void);
void ActionAttackMonster(void);
void ActionAttackDirectly(void);
void MarkMonsterCannotAttack(void);
void MarkMonsterCanAttack(void);
void ActionEndBattle(void);
void ActionZeroAttackerAtk(void);
void ActionNegateAttack(void);
void ActionShowCutIn(void);
void ActionDuelistSpeaks(void);

/* one frame of the action being carried out */
void RunAction(void) {
    s32 refresh = 0; /* the monsters' ATK and DEF */

    switch (ACTION_ID()) {
        case ACTION_REFRESH_SELECTED_CARD:
            ActionRefreshSelectedCard();
            break;
        case ACTION_SHOW_CARD:
            ActionShowCard();
            break;
        case ACTION_REFRESH_CARD_STATS:
            ActionRefreshCardStats();
            break;
        case ACTION_SHOW_MESSAGE:
            ActionShowMessage();
            break;
        case ACTION_SHOW_FULL_TEXT:
            ActionShowFullText();
            break;
        case ACTION_FIX_CURSOR_INFO:
            ActionFixCursorInfo();
            break;
        case ACTION_SHOW_SELECT_SCREEN:
            ActionShowSelectScreen();
            break;
        case ACTION_POINT_TO_ZONE:
            ActionPointToZone();
            break;
        case ACTION_BEGIN_TURN:
            ActionBeginTurn();
            refresh = 1;
            break;
        case ACTION_FINISH_TURN:
            ActionFinishTurn();
            refresh = 1;
            break;
        case ACTION_SHOW_TURN_PASS:
            ActionShowTurnPass();
            break;
        case ACTION_END_DUEL:
            ActionEndDuel();
            break;
        case ACTION_SHOW_MATCH_RESULT:
            ActionShowMatchResult();
            break;
        case ACTION_SHOW_EXODIA:
            ActionShowExodia();
            break;
        case ACTION_SHOW_DESTINY_BOARD:
            ActionShowDestinyBoard();
            break;
        case ACTION_SHOW_FINAL_COUNTDOWN:
            ActionShowFinalCountdown();
            break;
        case ACTION_SHOW_TIME_UP:
            ActionShowTimeUp();
            break;
        case ACTION_TOSS_COIN:
            ActionTossCoin();
            break;
        case ACTION_TOSS_THREE_COINS:
            RunCoinFlipAction();
            break;
        case ACTION_ROLL_DIE:
            ActionRollDie();
            break;
        case ACTION_SET_LIFE_POINTS:
            ActionSetLifePoints();
            break;
        case ACTION_FADE_IN:
            ActionFadeIn();
            break;
        case ACTION_FADE_OUT:
            ActionFadeOut();
            break;
        case ACTION_START_DUEL:
            ActionStartDuel();
            break;
        case ACTION_SHOW_DUEL_NUMBER:
            ActionShowDuelNumber();
            break;
        case ACTION_REFRESH_ALL_CARD_STATS:
            RefreshAllCardStats();
            break;
        case ACTION_PLACE_TOKEN:
            ActionPlaceToken();
            break;
        case ACTION_CHANGE_FIELD:
            ActionChangeField();
            break;
        case ACTION_BLOCK_MONSTER_ZONE:
            ActionBlockMonsterZone();
            break;
        case ACTION_SHOW_CHAIN:
            ActionShowChain();
            break;
        case ACTION_SHOW_JUST_A_MOMENT:
            ActionShowJustAMoment();
            break;
        case ACTION_SHOW_SURRENDER:
            ActionShowSurrender();
            break;
        case ACTION_GAIN_LP:
            ActionChangeLifePoints(1);
            refresh = 1;
            break;
        case ACTION_DAMAGE:
            ActionChangeLifePoints(0);
            refresh = 1;
            break;
        case ACTION_PAY_LP:
            ActionPayLifePoints();
            refresh = 1;
            break;
        case ACTION_SKIP_TURN:
            ActionSkipTurn();
            break;
        case ACTION_SET_DROP_OFF_ACTIVE:
            ActionSetDropOffActive();
            break;
        case ACTION_SKIP_DRAW:
            ActionSkipDraw();
            break;
        case ACTION_SKIP_STANDBY:
            ActionSkipStandby();
            break;
        case ACTION_SKIP_BATTLE:
            ActionSkipBattle();
            break;
        case ACTION_END_BATTLE_PHASE:
            ActionEndBattlePhase();
            break;
        case ACTION_FORBID_POSITION_CHANGES:
            ActionForbidPositionChanges();
            break;
        case ACTION_LIMIT_SUMMONS:
            ActionSetSummonLimits();
            break;
        case ACTION_LIMIT_NEXT_SUMMONS:
            ActionLimitNextSummons();
            break;
        case ACTION_LIST_LOCATION:
            ActionListLocation();
            break;
        case ACTION_CARD_EFFECT:
            ActionCardEffect();
            break;
        case ACTION_ENTER_DRAW_PHASE:
            ActionEnterPhase(PHASE_DRAW);
            break;
        case ACTION_ENTER_STANDBY_PHASE:
            ActionEnterPhase(PHASE_STANDBY);
            break;
        case ACTION_ENTER_MAIN_PHASE_1:
            ActionEnterPhase(PHASE_MAIN_1);
            break;
        case ACTION_ENTER_BATTLE_PHASE:
            ActionEnterBattlePhase();
            break;
        case ACTION_ENTER_MAIN_PHASE_2:
            ActionEnterPhase(PHASE_MAIN_2);
            break;
        case ACTION_ENTER_END_PHASE:
            ActionEnterPhase(PHASE_END);
            break;
        case ACTION_DRAW:
            ActionDrawCards();
            refresh = 1;
            break;
        case ACTION_SHUFFLE_DECK:
            ActionShuffleDeck();
            break;
        case ACTION_HIGHLIGHT_ZONE:
            ActionHighlightZone();
        case ACTION_MOVE_CARD:
            ActionShowCardMove();
            refresh = 1;
            break;
        case ACTION_CHANGE_POSITION:
            ActionChangePosition();
            refresh = 1;
            break;
        case ACTION_FLIP_CARD:
            ActionFlipCard();
            refresh = 1;
            break;
        case ACTION_SET_CARD_FLAG:
            ActionSetCardFlag();
            refresh = 1;
            break;
        case ACTION_CLEAR_CARD_FLAG:
            ActionClearCardFlag();
            refresh = 1;
            break;
        case ACTION_SET_EFFECT_VALUE:
            ActionSetEffectValue();
            refresh = 1;
            break;
        case ACTION_SET_EFFECT_VALUE_BYTES:
            ActionSetEffectValueBytes();
            refresh = 1;
            break;
        case ACTION_SET_TURN_COUNTER:
            ActionSetTurnCounter();
            refresh = 1;
            break;
        case ACTION_INCREMENT_TURN_COUNTER:
            ActionIncrementTurnCounter();
            refresh = 1;
            break;
        case ACTION_DECREMENT_TURN_COUNTER:
            ActionDecrementTurnCounter();
            refresh = 1;
            break;
        case ACTION_RESET_TURN_COUNTER:
            ActionResetTurnCounter();
            refresh = 1;
            break;
        case ACTION_SET_SPELL_COUNTERS:
            ActionSetSpellCounters();
            refresh = 1;
            break;
        case ACTION_ADD_SPELL_COUNTER:
            ActionAddSpellCounter();
            refresh = 1;
            break;
        case ACTION_REMOVE_SPELL_COUNTERS:
            ActionRemoveSpellCounters();
            refresh = 1;
            break;
        case ACTION_CLEAR_SPELL_COUNTERS:
            ActionClearSpellCounters();
            refresh = 1;
            break;
        case ACTION_SET_SUMMON_FLAGS:
            ActionSetSummonFlags();
            break;
        case ACTION_LINK_EQUIP:
            ActionLinkEquip();
            refresh = 1;
            break;
        case ACTION_LINK_EQUIP_CARD:
            ActionLinkEquipCard();
            refresh = 1;
            break;
        case ACTION_LINK_CARD:
            ActionLinkCard();
            refresh = 1;
            break;
        case ACTION_LINK_CARD_OR_ZONE:
            ActionLinkCardOrZone();
            refresh = 1;
            break;
        case ACTION_UNLINK_CARD:
            ActionUnlinkCard();
            refresh = 1;
            break;
        case ACTION_UNLINK_CARD_WITH_TEMPORARY_LINKS:
            ActionUnlinkCardWithTemporaryLinks();
            refresh = 1;
            break;
        case ACTION_CLEAR_LINKED_BY:
            ActionClearLinkedBy();
            refresh = 1;
            break;
        case ACTION_SET_CARD_NEGATED:
            ActionSetCardNegated();
            refresh = 1;
            break;
        case ACTION_NEGATE:
            NegateChainLink();
            break;
        case ACTION_SET_LIFETIME:
            ActionSetLifetime();
            break;
        case ACTION_SET_ATTACK_LOCK_TURNS:
            ActionSetAttackLockTurns();
            break;
        case ACTION_END_LINKS_OF_KIND:
            ActionEndLinksOfKind();
            break;
        case ACTION_SHOW_HAND_CARD:
            ActionShowHandCard();
            break;
        case ACTION_SHOW_SUMMONED_MONSTER:
            ActionShowSummonedMonster();
            break;
        case ACTION_SHOW_SUMMON_FROM_HAND:
            ActionShowSummonFromHand();
            break;
        case ACTION_HIGHLIGHT_CARD:
            ActionHighlightCard();
            break;
        case ACTION_SHOW_CARD_TO_GRAVEYARD:
            ActionShowCardToGraveyard();
            break;
        case ACTION_SHOW_CARD_CUT_IN:
            ActionShowCardCutIn();
            break;
        case ACTION_SHOW_DECK_TOP_CARD:
            ActionShowDeckTopCard();
            break;
        case ACTION_SET_CARD_EFFECT_FLAGS:
            ActionSetCardEffectFlags();
            break;
        case ACTION_OPEN_BATTLE_DISPLAY:
            ActionOpenBattleDisplay();
            break;
        case ACTION_RUN_BATTLE_DISPLAY:
            ActionRunBattleDisplay();
            break;
        case ACTION_ALLOW_ATTACKS:
            InitializeBattleAttackFlags();
            break;
        case ACTION_FORBID_ATTACKS:
            ClearAllMonsterCanAttackFlags();
            break;
        case ACTION_ATTACK_MONSTER:
            ActionAttackMonster();
            break;
        case ACTION_ATTACK_DIRECTLY:
            ActionAttackDirectly();
            break;
        case ACTION_FORBID_ATTACK:
            MarkMonsterCannotAttack();
            break;
        case ACTION_ALLOW_ATTACK:
            MarkMonsterCanAttack();
            break;
        case ACTION_END_BATTLE:
            ActionEndBattle();
            break;
        case ACTION_ZERO_ATTACKER_ATK:
            ActionZeroAttackerAtk();
            break;
        case ACTION_NEGATE_ATTACK:
            ActionNegateAttack();
            break;
        case ACTION_SHOW_CUT_IN:
            ActionShowCutIn();
            break;
        case ACTION_DUELIST_SPEAKS:
            ActionDuelistSpeaks();
            break;
        default:
            refresh = 0;
            ActionQueue.running = 0;
            break;
    }
    if ((!SysState.duel_linked || !DUEL_FIELD->select.turn_player) && refresh) {
        DUEL_FIELD->select.stats_refresh_pending = 1;
        DUEL_FIELD->select.unused_18_1 = 1;
    }
}

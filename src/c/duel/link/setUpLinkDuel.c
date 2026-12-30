#include "global.h"
#include "game/link_duel.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/LinkMatch.h"
#include "structs/LinkQueue.h"
#include "structs/LinkState.h"
#include "structs/SysState.h"

void FastClearMemory(void *memory, u32 size);
void ClearDuel(void);
void InitDuelState(void);
void StartDuelLink(void);
void LoadSavedDeck(void);
void FillDecks(s32 linked);
void StartDuelSetup(void);
s32 ShowDuelSettingPrompt(void);
s32 ChooseDuelSettings(void);
void ResetDuelOptions(void);
void SendPlayerMonsterZones(s32 player);
s32 QueueDuelCommandNoArgs(u16 command);
void SetDuelTimers(s32 seconds);
s32 TestDuelOptionResult(u16 option);

#define NEXT_STEP() SysState.duel_substep++

/* both sides have the other's deck: what is asked next */
#define OPEN_SETUP()                                       \
    if (LinkMatch.next_prompt == 0) {                      \
        DuelState.setup_prompt = SETUP_DUEL_TYPE;          \
    } else {                                               \
        switch (LinkMatch.time_limit) {                    \
            case 0:                                        \
            case 1:                                        \
                SetDuelTimers(LinkMatch.time_limit * 600); \
                break;                                     \
            case 2:                                        \
            case 3:                                        \
                SetDuelTimers(1800);                       \
                break;                                     \
        }                                                  \
        DuelState.setup_prompt = LinkMatch.next_prompt;    \
    }                                                      \
    DuelState.overlay = OVERLAY_SETUP;                     \
    DuelState.setup_step++

/* connects the two sides and exchanges the decks; 1 when it is over */
s32 SetUpLinkDuel(void) {
    switch (SysState.duel_substep) {
        case 0:
            FastClearMemory(&LinkMatch, sizeof(LinkMatch));
            SysState.vblank_timer_on = 0;
            SysState.vblank_timer = 0;
            NEXT_STEP();
        case 1:
            ClearDuel();
            if (LinkMatch.next_prompt == 0) InitDuelState();
            StartDuelLink();
            LoadSavedDeck();
            FillDecks(0);
            if (LinkMatch.next_prompt != 0) {
                DuelState.setup_prompt = SETUP_TRANSMITTING;
                ChooseDuelSettings();
                SysState.duel_substep = 4;
            } else {
                NEXT_STEP();
            }
            return 0;
        case 2:
            StartDuelSetup();
            DuelState.setup_prompt = SETUP_TRANSMITTING;
            NEXT_STEP();
            return 0;
        case 3:
            if (ShowDuelSettingPrompt()) NEXT_STEP();
            return 0;
        case 4:
            ResetDuelOptions();
            if (!LinkState.sio.multi.is_child) SysState.duel_substep = 10;
            else SysState.duel_substep = 20;
            ChooseDuelSettings();
            break;
        /* the parent */
        case 10:
            ChooseDuelSettings();
            if (DuelEngine.other_side_ready) {
                QueueDuelCommandNoArgs(DUEL_COMMAND_READY);
                SendPlayerMonsterZones(0);
                NEXT_STEP();
            }
            break;
        case 11:
            ChooseDuelSettings();
            if (DuelEngine.monsters_delivered) {
                QueueDuelCommandNoArgs(DUEL_COMMAND_ASK_MONSTERS);
                NEXT_STEP();
            }
            break;
        case 12:
            ChooseDuelSettings();
            if (DuelEngine.received_monster_zones) NEXT_STEP();
            break;
        case 13:
            if (ChooseDuelSettings()) {
                FillDecks(1);
                OPEN_SETUP();
                return 1;
            }
            break;
        /* the child */
        case 20:
            ChooseDuelSettings();
            if (DuelEngine.monsters_delivered) NEXT_STEP();
            if (SysState.frame_count % 30 == 0) QueueDuelCommandNoArgs(DUEL_COMMAND_READY);
            break;
        case 21:
            if (ChooseDuelSettings()) {
                FillDecks(1);
                OPEN_SETUP();
                return 1;
            }
            break;
    }
    if (SysState.link_queue->connection_lost || TestDuelOptionResult(DUEL_OPTION_COMMAND + 16)) {
        SysState.duel_step = 3; /* RunLinkDuel adds one: RunLinkError */
        return 1;
    }
    if (!REGION_JP && DUEL_FIELD->select.link_lost) {
        SysState.duel_step = 3;
        return 1;
    }
    return 0;
}

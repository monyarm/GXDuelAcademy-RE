#include "global.h"
#include "game/link_duel.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelEngine.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
s32 QueueDuelCommand(u16 command, const void *data, u32 size);
void QueueDuelCommandOneArg(u16 command, u16 value);
void ShowChain(struct CardChain *chain, u32);
s32 IsChainShown(void);
void SetPendingCardEffectArgs(struct CardEffectArgs *args, struct CardEffectArgs *target);
s32 RunResponse(u16);
void UpdateNegatedCards(void);

/* one frame of building the chain: shows it and asks the other duelist to add a link; 0 when there is nothing to do */
s32 RunChainBuilding(void) {
    struct CardEffectArgs args;
    u16 packet[128];
    s32 i;

    switch (EffectContext.chain_step) {
        case 1:
            if (EffectContext.chain.length == 0) {
                EffectContext.chain_step = 0;
                return 0;
            }
            EffectContext.chain.initial_length = EffectContext.chain.length;
            EffectContext.chain.last_link_player =
                EffectContext.chain.links[EffectContext.chain.length - 1].player;
            EffectContext.unused_7CB = 0;
            EffectContext.chain_step++;
        case 2:
            if (EffectContext.chain.length <= 1u) {
                EffectContext.chain_step += 4;
                return 1;
            }
            if (SysState.duel_linked) {
                QueueDuelCommandOneArg(DUEL_COMMAND_CHAIN_LENGTH, EffectContext.chain.length);
                for (i = 0; i < EffectContext.chain.length; i++) {
                    packet[0] = i;
                    LoadDataInWordChuncks(&packet[1], &EffectContext.chain.links[i],
                                          sizeof(struct CardEffectArgs));
                    QueueDuelCommand(DUEL_COMMAND_CHAIN_LINK, packet, 26);
                }
                QueueDuelCommandOneArg(DUEL_COMMAND_SHOW_CHAIN, EffectContext.chain.length);
                DuelEngine.chain_shown = 0;
            }
            EffectContext.chain_step++;
            return 1;
        case 3:
            ShowChain(&EffectContext.chain, 0);
            EffectContext.chain_step++;
            return 1;
        case 4:
            if (!IsChainShown()) EffectContext.chain_step++;
            return 1;
        case 5:
            if (SysState.duel_linked && !DuelEngine.chain_shown) return 1;
            EffectContext.chain_step++;
        case 6:
            LoadDataInWordChuncks(&args, &EffectContext.chain.links[EffectContext.chain.length - 1],
                                  sizeof(args));
            args.player = 1 - args.player;
            args.location = LOCATION_NONE;
            SetPendingCardEffectArgs(&args, &EffectContext.chain.links[EffectContext.chain.length - 1]);
            EffectContext.respond_step = RESPONSE_LOOK;
            EffectContext.chain_step++;
            return 1;
        case 7:
            if (!RunResponse(1)) EffectContext.chain_step++;
            return 1;
        case 8:
            if (EffectContext.chain.length > EffectContext.chain.initial_length) {
                EffectContext.chain_step = 1;
                return 1;
            }
            EffectContext.chain_step = 0;
            UpdateNegatedCards();
            EffectContext.resolve_step = RESOLVE_START;
            EffectContext.unused_7CD = 0;
            return 1;
        default:
            if (EffectContext.chain.length && !EffectContext.resolve_step) {
                EffectContext.chain_step = 1;
                return 1;
            }
            EffectContext.chain_step = 0;
            return 0;
    }
}

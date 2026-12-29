#include "global.h"
#include "game/duel.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"

u32 CountPileCards(s32 player, s32 zone);
u32 GetCardAtPlace(u16 place); /* a u8 in game/field.h */
void DrawCardInZone(u32 player, u32 zone, u32 face_up, u32 defense, u32 location);
void DrawClosedZone(s32 player, s32 zone, u16 closed);
void DrawPile(s32 player, enum Zone zone, u16 shown, u32 face_down);
u32 ShowCardTurn(void);
u32 ShowCardTravel(void);

/* a block of its own, else player and zone get other registers */
#define DRAW_PILE(shown, face_down)               \
    do {                                          \
        DrawPile(player, zone, shown, face_down); \
    } while (0)

/* a card leaves its place, travels (or turns, where it stays in its place) and arrives */
void RunCardMoveScreen(void) {
    u32 player = DuelState.screen_from.player;
    u32 zone = DuelState.screen_from.zone;
    u32 index = DuelState.screen_from.index;
    u32 face_up = DuelState.screen_from.face_up;
    u32 defense = DuelState.screen_from.defense_position;
    u32 to_player = DuelState.screen_to.player;
    enum Zone to_zone = DuelState.screen_to.zone;
    u32 to_index = DuelState.screen_to.index;
    u32 to_face_up = DuelState.screen_to.face_up;
    u32 to_defense = DuelState.screen_to.defense_position;
    u32 blocked = 0;

    switch (DuelState.screen_step) {
        case 0:
            switch (zone) {
                case ZONE_MONSTER:
                    if (HAS_BIT(Duelist[player].blocked_monster_zones, zone + index)) blocked = 1;
                case ZONE_SPELL_TRAP:
                case ZONE_FIELD:
                    if (blocked) DrawClosedZone(player, index, blocked);
                    else DrawCardInZone(player, zone + index, face_up, defense, LOCATION_NONE);
                    break;
                case ZONE_FUSION_DECK:
                case ZONE_DECK:
                case ZONE_GRAVEYARD:
                case ZONE_REMOVED:
                    if ((u8)CountPileCards(player, zone)) DRAW_PILE(1, 1);
                    else DRAW_PILE(0, 0);
                    break;
                case ZONE_HAND:
                    break;
                case ZONE_NONE: /* straight to its arrival */
                    DuelState.screen_step++;
                    break;
                default:
                    DuelState.screen_running = 0;
                    return;
            }
            DuelFieldState.flags &= ~FIELD_INFO_LOADED;
            DuelState.screen_step++;
            return;
        case 1: {
            u32 from = PLACE(player, PLACE_ZONE(zone), 0);
            u32 from_bits = index << 8;
            u32 to = PLACE(to_player, PLACE_ZONE(to_zone), 0);
            u32 to_bits = to_index << 8;

            if ((from | from_bits) == (to | to_bits)) {
                if (ShowCardTurn()) DuelState.screen_step++;
            } else {
                if (ShowCardTravel()) DuelState.screen_step++;
            }
            return;
        }
        case 2:
            switch (to_zone) {
                case ZONE_MONSTER:
                case ZONE_SPELL_TRAP:
                case ZONE_FIELD:
                    DrawCardInZone(to_player, to_zone + to_index, to_face_up, to_defense,
                                   GetCardAtPlace(PLACE(to_player, to_zone, to_index)));
                    break;
                case ZONE_FUSION_DECK:
                case ZONE_DECK:
                case ZONE_GRAVEYARD:
                case ZONE_REMOVED:
                    if (DuelState.screen_card && (u8)CountPileCards(to_player, to_zone))
                        DrawPile(to_player, to_zone, 1, 0);
                    break;
            }
            break;
    }
    DuelState.screen_running = 0;
}

#ifndef GAME_PLAYER_REQUEST_H
#define GAME_PLAYER_REQUEST_H

#include "game/duel.h"
#include "structs/DuelField.h"

/* LOCATION_SWAP_PLAYER as the steps of ProcessTargetSelectRequest spell it */
#define REQUEST_SWAP_PLAYER(location)                                                    \
    ((location) != LOCATION_NONE                                                         \
         ? PLAYER_ZONE(OPPONENT(LOCATION_PLAYER(location)) & 1, LOCATION_SLOT(location)) \
         : LOCATION_NONE)

/* the player at the other GBA asked for it: the locations count the players as that one does */
#define ASKED_BY_LINK (DUEL_FIELD->select.linked && !DUEL_FIELD->select.request_player)

#endif

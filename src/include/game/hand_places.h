#ifndef GAME_HAND_PLACES_H
#define GAME_HAND_PLACES_H

/* Where the hands lie in the three layouts of the duel field: the first card's place, the distance between cards and
   the width that more than 5 of them share. The player's own hand goes to the right, the opponent's to the left. */
enum HandPlaces
{
    HAND_X_0 = 56,
    HAND_Y_0 = 122,
    HAND_APART_0 = 27,
    HAND_WIDTH_0 = 104,
    OPPONENT_HAND_X_0 = 144,
    OPPONENT_HAND_Y_0 = 0,
    OPPONENT_HAND_APART_0 = 16,
    OPPONENT_HAND_WIDTH_0 = 64,

    HAND_X_1 = 77,
    HAND_Y_1 = 126,
    HAND_APART_1 = 24,
    HAND_WIDTH_1 = 95,
    OPPONENT_HAND_X_1 = 172,
    OPPONENT_HAND_Y_1 = -16,
    OPPONENT_HAND_APART_1 = 24,
    OPPONENT_HAND_WIDTH_1 = 95,

    HAND_X_2 = 56,
    HAND_Y_2 = 122,
    HAND_APART_2 = 32,
    HAND_WIDTH_2 = 128,
    OPPONENT_HAND_X_2 = 172,
    OPPONENT_HAND_Y_2 = -17,
    OPPONENT_HAND_APART_2 = 32,
    OPPONENT_HAND_WIDTH_2 = 128,
};

#endif

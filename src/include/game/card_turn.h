#ifndef GAME_CARD_TURN_H
#define GAME_CARD_TURN_H

#include "audio_ids.h"
#include "game/objanime.h"

/* A card on the field turns over or changes its position (ShowCardTurnLayout0..2). */

/* how it lies: defense << 1 | face_up */
enum CardPose
{
    POSE_SET_ATTACK = 0,
    POSE_FACE_UP_ATTACK = 1,
    POSE_SET_DEFENSE = 2,
    POSE_FACE_UP_DEFENSE = 3,
};

#define TURN_FORWARDS(object, anim) ObjAnimeSetAnim(object, anim, 0)
#define TURN_BACKWARDS(object, anim) \
    (object)->reverse = 1;           \
    ObjAnimeSetAnim(object, anim, 0)

/* there are six animations, one for every two poses, played forwards or backwards */
#define START_CARD_TURN(object, from, to)          \
    do {                                           \
        switch (from) {                            \
            case POSE_SET_ATTACK:                  \
                switch (to) {                      \
                    case POSE_FACE_UP_ATTACK:      \
                        TURN_FORWARDS(object, 0);  \
                        break;                     \
                    case POSE_SET_DEFENSE:         \
                        TURN_BACKWARDS(object, 2); \
                        break;                     \
                    case POSE_FACE_UP_DEFENSE:     \
                        TURN_BACKWARDS(object, 5); \
                        break;                     \
                }                                  \
                break;                             \
            case POSE_FACE_UP_ATTACK:              \
                switch (to) {                      \
                    case POSE_SET_ATTACK:          \
                        TURN_BACKWARDS(object, 0); \
                        break;                     \
                    case POSE_SET_DEFENSE:         \
                        TURN_BACKWARDS(object, 4); \
                        break;                     \
                    case POSE_FACE_UP_DEFENSE:     \
                        TURN_BACKWARDS(object, 3); \
                        break;                     \
                }                                  \
                break;                             \
            case POSE_SET_DEFENSE:                 \
                switch (to) {                      \
                    case POSE_SET_ATTACK:          \
                        TURN_FORWARDS(object, 2);  \
                        break;                     \
                    case POSE_FACE_UP_ATTACK:      \
                        TURN_FORWARDS(object, 4);  \
                        break;                     \
                    case POSE_FACE_UP_DEFENSE:     \
                        TURN_FORWARDS(object, 1);  \
                        break;                     \
                }                                  \
                break;                             \
            case POSE_FACE_UP_DEFENSE:             \
                switch (to) {                      \
                    case POSE_SET_ATTACK:          \
                        TURN_FORWARDS(object, 5);  \
                        break;                     \
                    case POSE_FACE_UP_ATTACK:      \
                        TURN_FORWARDS(object, 3);  \
                        break;                     \
                    case POSE_SET_DEFENSE:         \
                        TURN_BACKWARDS(object, 1); \
                        break;                     \
                }                                  \
                break;                             \
        }                                          \
    } while (0)

/* the function returns 1 for a card that is not on the field */
#define RETURN_UNLESS_ON_FIELD(zone) \
    switch (zone) {                  \
        case ZONE_MONSTER:           \
        case ZONE_SPELL_TRAP:        \
        case ZONE_FIELD:             \
            break;                   \
        default:                     \
            return 1;                \
    }

/* of the frame it is drawn with */
#define TURNING_CARD_PALETTE(location) \
    (GetCardFrame(location) == CARD_FRAME_TOKEN ? 0 : ((u16)GetCardFrame(location) & 15) + 1)

/* at the place kept in `scratch` and `scratch_2`, upside down on the opponent's side (`flips`) */
#define DRAW_TURNING_CARD(flips) \
    ObjAnimeDrawFlipped(CARD_OBJECT, POSITION(DuelFieldState.scratch, DuelFieldState.scratch_2), flips, 0)

#define PLAY_CARD_TURN_SOUND(was_face_up, face_up)                \
    do {                                                          \
        if ((was_face_up) != (face_up)) PlaySfx(SOUND_CARD_FLIP); \
    } while (0)

#endif

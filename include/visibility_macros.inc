; Bank 1 marble visibility-column span macros (192 columns across 6 courses).
; Each column lists depth-ordered occlusion records terminated by vis_end ($FF,$FF).
; Bit 7 of shape selects the 3-byte direct-compare form; bit 5 of cond selects
; an appended 4th X/Y compare byte (bit 7 clear = X < val, bit 7 set = Y < val;
; verified in bank1/marble_masking.s where `CMP bound; BEQ reject; BCC reject`
; requires coordinate < bound). `VIS_COND_ALWAYS` bypasses only the initial
; actor/surface gate and still honors an appended axis compare when `VIS_COND_HAS_CMP` is set.
.ifndef MARBLE_VISIBILITY_MACROS_INC
MARBLE_VISIBILITY_MACROS_INC = 1

VIS_DIRECT_FLAG  = $80
VIS_COND_ALWAYS  = $80
VIS_COND_SURFACE = $40
VIS_COND_HAS_CMP = $20
VIS_CMP_Y_AXIS   = $80
VIS_END_MARK     = $FF

; 3-byte direct-compare span (requires actor_reset == 0; bit 7 set on shape).
.macro vis_direct_x limit, shape, x_bound
    .byte limit, shape | VIS_DIRECT_FLAG, x_bound
.endmacro

.macro vis_direct_y limit, shape, y_bound
    .byte limit, shape | VIS_DIRECT_FLAG, y_bound | VIS_CMP_Y_AXIS
.endmacro

; 3-byte conditional span (no axis compare byte).
.macro vis_span limit, shape, cond
    .byte limit, shape, cond
.endmacro

; 4-byte conditional span with axis compare byte (VIS_COND_HAS_CMP set in cond).
.macro vis_span_x limit, shape, cond, x_bound
    .byte limit, shape, cond | VIS_COND_HAS_CMP, x_bound
.endmacro

.macro vis_span_y limit, shape, cond, y_bound
    .byte limit, shape, cond | VIS_COND_HAS_CMP, y_bound | VIS_CMP_Y_AXIS
.endmacro

.macro vis_end
    .byte VIS_END_MARK, VIS_END_MARK
.endmacro

; Visibility shape row selectors (indexed by shape_rows_lo/hi into pattern_masks[0..62]).
; MASK_RESPAWN ($FF) is NOT a stream terminator — any bit-7-set byte aborts marble
; compositing and transitions the player to STATE_RESPAWN (`src/bank1/marble_masking.s`).
MASK_VISIBLE  = $00 ; pattern_masks[0]: %11111111 x 8 (fully visible)
MASK_HIDDEN   = $01 ; pattern_masks[1]: %00000000 x 8 (fully occluded)
MASK_EDGE_MAX = $3E ; Last 8x8 partial geometric silhouette in pattern_masks[2..62]
MASK_RESPAWN  = $FF ; Negative sentinel: abort compositing and trigger STATE_RESPAWN

.macro mask_vis count
    .ifblank count
        .byte MASK_VISIBLE
    .else
        .repeat count
            .byte MASK_VISIBLE
        .endrepeat
    .endif
.endmacro

.macro mask_hid count
    .ifblank count
        .byte MASK_HIDDEN
    .else
        .repeat count
            .byte MASK_HIDDEN
        .endrepeat
    .endif
.endmacro

.macro mask_edge e0, e1, e2
    .assert (e0) >= $02 && (e0) <= MASK_EDGE_MAX, error, "mask_edge out of pattern_masks range"
    .byte e0
    .ifnblank e1
        .assert (e1) >= $02 && (e1) <= MASK_EDGE_MAX, error, "mask_edge out of pattern_masks range"
        .byte e1
    .endif
    .ifnblank e2
        .assert (e2) >= $02 && (e2) <= MASK_EDGE_MAX, error, "mask_edge out of pattern_masks range"
        .byte e2
    .endif
.endmacro

.macro mask_respawn count
    .ifblank count
        .byte MASK_RESPAWN
    .else
        .repeat count
            .byte MASK_RESPAWN
        .endrepeat
    .endif
.endmacro

.endif

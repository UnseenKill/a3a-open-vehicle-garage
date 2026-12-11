#ifndef __UI_PYLONS_RSCDEFINE_HPP__
#define __UI_PYLONS_RSCDEFINE_HPP__

#define UI_SCALE 1.5

// <fromZEN>
#define GRID_W(N) ((N) * pixelW * pixelGrid * 0.5 * UI_SCALE)
#define GRID_H(N) ((N) * pixelH * pixelGrid * 0.5 * UI_SCALE)

// The pylons UIposition config entry is not used as a direct ratio of the picture's width/height
// UIposition = {1, 1} does not correspond to the bottom-right of the image
// Instead, there seems to be an extra scaling factor involved and very little information exists about this
// Below are experimentally determined values to match as closely as possible the 3DEN pylons UI
#define PICTURE_W GRID_W(124.2)
#define PICTURE_H GRID_H(69.9)
// </fromZEN>

#define IDC_RSCGARAGEDIALOG_GROUP_TAB_PYLONS 12013
#define IDC_RSCGARAGEDIALOG_TAB_PYLONS_COMBO_PRESETS 6500
#define IDC_RSCGARAGEDIALOG_TAB_PYLONS_CHECKBOX_MIRROR 6501
#define IDC_RSCGARAGEDIALOG_TAB_PYLONS_AIRCRAFT_PICTURE 6502
#define IDC_RSCGARAGEDIALOG_TAB_PYLONS_GROUP_DYNAMICPYLONSHOST 6503

#endif // __UI_PYLONS_RSCDEFINE_HPP__

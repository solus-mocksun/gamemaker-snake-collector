/// @description Insert description here
// You can write your code in this editor

// Reposition all active tasks
var guiWidth = display_get_gui_width();
var taskSpacing = 100;
var taskIndex = 0;

with(oTask) {
    if(state == TASK_STATE.ACTIVE || state == TASK_STATE.APPEARING) {
        targetX = guiWidth - 100 - (taskIndex * taskSpacing);
        targetY = 20;
        taskIndex++;
    }
}
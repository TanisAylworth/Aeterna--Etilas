function equipment_shop_update(cc)
{
    equipment_step_init(cc);

    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);
    var clicked = mouse_check_button_pressed(mb_left);
    var right_clicked = mouse_check_button_pressed(mb_right);

    if (!variable_struct_exists(cc.equipment, "hovered_item"))
        cc.equipment.hovered_item = "";
    if (!variable_struct_exists(cc.equipment, "hovered_skill_key"))
        cc.equipment.hovered_skill_key = "";

    var L = {
        center_x: display_get_gui_width() * 0.5,
        center_y: display_get_gui_height() * 0.5
    };
    var lay = equipment_layout(L);

    // ===== SCREEN BACK (previous step) =====
    var back_x = 40;
    var back_y = display_get_gui_height() - 100;
    var back_w = 160;
    var back_h = 60;

    if (clicked && point_in_rectangle(mx, my, back_x, back_y, back_x + back_w, back_y + back_h))
    {
        if (array_length(cc.step_history) > 0)
            go_back_step(cc);
        return;
    }

	equipment_handle_worn_inventory(
    cc, lay.right_x, lay.right_y, lay.right_w, lay.right_h,
    mx, my, clicked, right_clicked
);
	
    // ===== CONFIRM =====
    var screen_w = display_get_gui_width();
    var screen_h = display_get_gui_height();
    var btn_w = 260;
    var btn_h = 60;
    var btn_x = (screen_w - btn_w) * 0.5;
    var btn_y = screen_h - 100;

    if (clicked && point_in_rectangle(mx, my, btn_x, btn_y, btn_x + btn_w, btn_y + btn_h))
    {
        go_to_next_step(cc);
        return;
    }

    handle_equipment_column(cc, lay.weapons_x, "weapons", lay, mx, my, clicked, right_clicked);
    handle_equipment_column(cc, lay.armor_x,   "armor",   lay, mx, my, clicked, right_clicked);
    handle_equipment_column(cc, lay.gear_x,    "gear",    lay, mx, my, clicked, right_clicked);
	




}
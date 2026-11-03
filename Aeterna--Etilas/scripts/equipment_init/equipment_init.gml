function equipment_step_init(cc)
{
    if (!is_struct(cc)) return;
    if (variable_struct_exists(cc, "equipment_initialized") && cc.equipment_initialized)
        return;

    var start_gold = 0;
    if (variable_struct_exists(cc, "generation")
        && variable_struct_exists(cc.generation, "gold_bonus"))
        start_gold = cc.generation.gold_bonus;

    cc.equipment = {
        gold: start_gold,
        owned: {},
        selected_column: "",
        selected_category: "",
        selected_subcategory: "",
        hovered_category: "",
        hovered_item: "",
        hovered_skill_key: ""
    };

    // Wear map: body = array (layers), hands = string id or ""
    cc.equipment_worn = {};
    var slots = equipment_get_body_slots(cc);
    for (var i = 0; i < array_length(slots); i++)
    {
        var key = equipment_slot_key(slots[i]); // "left_arm", "right_hand", ...
        if (key == "right_hand" || key == "left_hand")
            cc.equipment_worn[$ key] = "";
        else
            cc.equipment_worn[$ key] = []; // layered armor
    }

    cc.equipment_initialized = true;
    show_debug_message("Equipment init — gold: " + string(start_gold)
        + " | slots: " + string(array_length(slots)));
		
		cc.equipment.drag = {
    active: false,
    item_id: "",
    from: ""
};
cc.equipment.inv_selected = ""; // click-to-equip fallback
}
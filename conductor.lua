-- Conductor.mez
local conductor = require("conductor")
conductor.setup({
	binary_path = "conductor",
	starting_variable = "start",
	mod_key = mod
})

local layouts = {
	"master.con",
	"golden_even.con",
	"horiz_scroll.con",
	"scroll.con",
	"dwindle.con",
	"golden.con",
	"column.con",
	"borders.con",
	"trifold.con"
}

local layout_index = 1
local layout_file = "/home/eggbert/.config/mez/layouts/" .. layouts[layout_index]
local master_ratio = 0.5
local master_ratio_step = 0.05

conductor.set_layout_file(layout_file, {master_ratio})

-- Cycle through the avialable layouts
mez.input.add_keymap(mod, "n", {
	press = function ()
		layout_index = layout_index + 1
		if layout_index > #layouts then layout_index = 1 end
		layout_file = "/home/eggbert/.config/mez/layouts/" .. layouts[layout_index]
		print(layout_file)
		conductor.do_layout_file(layout_file, mez.output.get_views(0), {master_ratio})
	end
})

local change_master_ratio = function (delta)
	return function ()
		master_ratio = master_ratio + master_ratio_step * delta
		conductor.do_layout_file(layout_file, mez.output.get_views(0), {master_ratio})
	end
end

mez.input.add_keymap(mod, "l", { press = change_master_ratio(1) })
mez.input.add_keymap(mod, "h", { press = change_master_ratio(-1) })

mez.input.add_mousemap(mod, "REL_WHEEL", {
	scroll = function (_, _, delta, _)
		master_ratio = master_ratio + (delta / 150)
		conductor.do_layout_file(layout_file, mez.output.get_views(0), {master_ratio})
	end
})

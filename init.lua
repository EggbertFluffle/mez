---@module "mez_types"

local mod = "alt"

mez.input.add_keymap(mod, "XF86PowerOff", {
	press = function ()
		mez.api.spawn({ "sudo", "zzz" })
	end
})

mez.input.add_keymap(mod.."|shift", "XF86PowerOff", {
	press = function ()
		mez.api.spawn({ "sudo", "shutdown", "-h", "now" })
	end
})

mez.input.add_keymap(mod .. "|shift", "Q", {
	press = function ()
		mez.api.exit();
	end
})

for i = 1, 12 do
	mez.input.add_keymap("ctrl|alt", "XF86Switch_VT_"..i, {
		press = function() mez.api.change_vt(i) end
	})
end

---@type [[string, string], string][]
local spawn_binds = {
	{ {mod.."|shift", "Return"}, "alacritty" },
	{ {mod, "p"}, {"mew-run", "-f", "IosevkaTermSlab Nerd Font Mono:size=16", "-p", "run", "-nb", "181818", "-nf", "FFFFFF", "-sb", "FFDD33", "-sf", "181818"} },
	{ {mod.."|shift", "i"}, "zen"},
	{ {mod.."|shift", "p"}, {"sh", "-c", "alacritty -e btop"} },
	{ {mod.."|shift", "b"}, {"sh", "-c", "alacritty -e bluetuith"} },
	{ {mod.."|shift", "d"}, "vesktop" },
	{ {mod.."|shift", "l"}, "/home/eggbert/programs/shell/bmks-mew" },
	{ {mod.."|shift", "r"}, "/home/eggbert/programs/shell/repos" },
	{ {mod.."|shift", "m"}, "thunderbird" },
	{ {mod.."|shift", "w"}, "iwgtk" },
	{ {mod.."|shift", "a"}, "pavucontrol" },
	{ {mod.."|shift", "s"}, "/home/eggbert/programs/shell/screenshot" },
	{ {mod.."|shift", "z"}, {"wooz", "--invert-scroll", "--map-close", "q", "--zoom-in", "10%"} },
	{ {mod.."|shift", "braceleft"}, {"/home/eggbert/programs/shell/volume", "-3%"} },
	{ {mod.."|shift", "braceright"}, {"/home/eggbert/programs/shell/volume", "+3%"} },
	{ {mod, "bracketleft"}, {"brightnessctl", "-d", "intel_backlight", "set", "2%-"} },
	{ {mod, "bracketright"}, {"brightnessctl", "-d", "intel_backlight", "set", "2%+"} },
}

for i = 1, #spawn_binds do
	local bind = spawn_binds[i]

	mez.input.add_keymap(bind[1][1], bind[1][2], {
		press = function()
			mez.api.spawn(bind[2])
		end
	})
end

local layout_manager = require("layout_manager")
layout_manager.add_layout({
	name = "magnifier",
	tile = function (view_ids, output_id, context, gap)
		if #view_ids == 0 then return end

		local output_state = mez.output.get_state(output_id)
		if output_state == nil then
			return
		end

		local area = output_state.available_area
		local tx = area.x + gap.screen
		local ty = area.y + gap.screen
		local tw = area.width - gap.screen * 2
		local th = area.height - gap.screen * 2

		local master = mez.seat.get_focused_view(0)
		local master_idx = nil
		for idx, view_id in ipairs(view_ids) do
			if view_id == master then
				master_idx = idx
				break
			end
		end
		if not master_idx then
			master = view_ids[1]
			master_idx = 1
		end

		mez.view.set_geometry(master, {
			x = tx + 100,
			y = ty + 100,
			width = tw - 200,
			height = th - 200
		})
		mez.view.raise_to_top(master)

		local n = #view_ids
		local stack_count = n - 1
		if stack_count == 0 then return end
		local stack_x = tx
		local stack_width = tw
		local stack_height = (th - (stack_count - 1) * gap.tile) / stack_count

		for i = 1, stack_count do
			local idx = ((master_idx - 1 + i) % n) + 1
			local view_id = view_ids[idx]
			mez.view.set_geometry(view_id, {
				x = stack_x,
				y = ty + (stack_height + gap.tile) * (i - 1),
				width = stack_width,
				height = stack_height
			})
		end
	end
})

mez.input.add_keymap(mod, "m", {
	press = function ()
		layout_manager.get_tag(0).layout = "magnifier"
		layout_manager.tile_tag(0)
		mez.view.apply()
	end
})

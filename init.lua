---@module "mez_types"

local mod = "alt"

-- mez.opt.new_view_output = 0
mez.opt.new_view_hidden = false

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

local border_width = 4

mez.input.add_keymap(mod .. "|shift", "Q", {
	press = function ()
		mez.api.exit();
	end
})

mez.hook.add("ViewSetFocusPost", {
	callback = function (view_id, focus)
    if focus then
      mez.view.set_border(view_id, { color = "#FFDD33", width = border_width })
    else
      mez.view.set_border(view_id, { color = "#52493E", width = border_width })
    end
	end
})

mez.hook.add("ViewMapPre", {
  callback = function(view_id)
    mez.view.set_border(view_id, { color = "#52493E", width = border_width })
  end
})

mez.hook.add("ViewPointerMotion", {
	callback = function (view_id, _, _)
		mez.view.set_focused(0, view_id)
		mez.view.apply();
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

-- mez.async.run(function ()
-- 	mez.api.spawn({"swaybg", "--image", "/home/eggbert/Images/wallpapers/landscapes/flowers.png"})
-- end, { timeout = 500, once = true})

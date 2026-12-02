-- Out-of-the-Box crossmod content.
local basecrossmod = {
	next(SMODS.find_mod('hatchet')) and 'hatchet.lua',
    --e.g. next(SMODS.find_mod('Smallpox')) and 'smallpox.lua',
}

-- If none of these are valid, stop here.
if not next(basecrossmod) then sendInfoMessage("No eligible mods found, aborting...", "Divinity"); return end

sendInfoMessage("Loading Cross-Mod content...", "Divinity")
for _, file in pairs(basecrossmod) do
	sendDebugMessage("Executing src/crossmod/"..file, "Divinity - Crossmod")
	assert(SMODS.load_file("src/crossmod/"..file))()
end

-- credit to TOGA'S Pack for this
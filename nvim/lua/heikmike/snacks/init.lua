local snacks_module = require("snacks")
local base = "heikmike.snacks"
local snacks = {
	input = require(base .. ".input"),
	indent = require(base .. ".indent"),
	scroll = require(base .. ".scroll"),
}

snacks_module.setup(snacks)

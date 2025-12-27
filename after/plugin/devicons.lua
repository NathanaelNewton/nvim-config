require("nvim-web-devicons").setup({
    variant = "dark",
    default = true,
    strict = true,
    override = {},
    override_by_filename = {},
    -- same as `override` but specifically for overrides by extension
    -- takes effect when `strict` is true
    override_by_extension = {
        ["fr"] = {
            icon = "👁",
            color = "#FED191",
            name = "FileRift",
        },
        ["scene"] = {
            icon = "👁",
            color = "#496285",
            name = "Scene",
        },
        ["scl"] = {
            icon = "👁",
            color = "#7993B6",
            name = "SceneLibrary",
        },
        ["gdata"] = {
            icon = "👁",
            color = "#B3554C",
            name = "GameData",
        },
        ["gopt"] = {
            icon = "👁",
            color = "#AA382E",
            name = "GameOptions",
        },
        ["gstate"] = {
            icon = "👁",
            color = "#902920",
            name = "GameState",
        },
        ["gplayer"] = {
            icon = "👁",
            color = "#7B3A34",
            name = "GamePlayer",
        },
        ["scmap"] = {
            icon = "👁",
            color = "#34903C",
            name = "SceneMap",
        },
        ["sounds"] = {
            icon = "👁",
            color = "#62AD37",
            name = "Sounds",
        },
        ["fnt"] = {
            icon = "👁",
            color = "#89BE6E",
            name = "Font",
        },
        ["atlas"] = {
            icon = "👁",
            color = "#89BE6E",
            name = "Atlas",
        },
        ["frproject"] = {
            icon = "👁",
            color = "#CA9F63",
            name = "FileRiftProject",
        },
    },
})

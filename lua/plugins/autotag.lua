return {
	"windwp/nvim-ts-autotag",
	event = "InsertEnter",
	opts = {
		opts = {
			enable_close = true, -- بستن خودکار تگ
			enable_rename = true, -- تغییر نام همزمان تگ باز و بسته
			enable_close_on_slash = true, -- بستن تگ با تایپ کردن </
		},
	},
}

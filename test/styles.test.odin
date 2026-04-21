package ansi_tests

import ansi "../"
import "core:testing"

@(test)
test_color_creation :: proc(t: ^testing.T) {
	// We can't access fields directly if the types are private, but we can verify the behavior
	// of these builder functions by passing them to `ansi.text`
	res := ansi.text("RGB", ansi.color(255, 128, 0))
	defer delete(res)
	expected := "\x1b[38;2;255;128;0mRGB\x1b[0m"
	testing.expect_value(t, res, expected)
}

@(test)
test_bg_creation :: proc(t: ^testing.T) {
	res := ansi.text("BG", ansi.bg(10, 20, 30))
	defer delete(res)
	expected := "\x1b[48;2;10;20;30mBG\x1b[0m"
	testing.expect_value(t, res, expected)
}

@(test)
test_palette_creation :: proc(t: ^testing.T) {
	res := ansi.text("Palette", ansi.palette(150))
	defer delete(res)
	expected := "\x1b[38;5;150mPalette\x1b[0m"
	testing.expect_value(t, res, expected)
}

@(test)
test_palette_bg_creation :: proc(t: ^testing.T) {
	res := ansi.text("PaletteBG", ansi.palette_bg(100))
	defer delete(res)
	expected := "\x1b[48;5;100mPaletteBG\x1b[0m"
	testing.expect_value(t, res, expected)
}

@(test)
test_t_alias :: proc(t: ^testing.T) {
	res1 := ansi.t("Hello", ansi.color(255, 0, 0))
	defer delete(res1)
	res2 := ansi.text("Hello", ansi.color(255, 0, 0))
	defer delete(res2)
	testing.expect_value(t, res1, res2)
}

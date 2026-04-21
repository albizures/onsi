package lib_ansi

import "core:fmt"
import "core:strings"
import "core:terminal/ansi"

@(private)
RESET :: ansi.CSI + ansi.RESET + ansi.SGR
@(private)
SEP :: ";"
@(private)
AS_RGB :: ";2"
@(private)
AS_PALETTE :: ";5"


@(private)
AnsiStyleCode :: enum {
	Reset             = 0,
	Bold              = 1,
	Dim               = 2,
	Italic            = 3,
	Underline         = 4,
	Blink             = 5,
	Strikethrough     = 9,
	Black             = 30,
	Red               = 31,
	Green             = 32,
	Yellow            = 33,
	Blue              = 34,
	Magenta           = 35,
	Cyan              = 36,
	White             = 37,
	Bright_Black      = 40,
	Bright_Red        = 41,
	Bright_Green      = 42,
	Bright_Yellow     = 43,
	Bright_Blue       = 44,
	Bright_Magenta    = 45,
	Bright_Cyan       = 46,
	Bright_White      = 47,
	On_Black          = 90,
	On_Red            = 91,
	On_Green          = 92,
	On_Yellow         = 93,
	On_Blue           = 94,
	On_Magenta        = 95,
	On_Cyan           = 96,
	On_White          = 97,
	On_Bright_Black   = 100,
	On_Bright_Red     = 101,
	On_Bright_Green   = 102,
	On_Bright_Yellow  = 103,
	On_Bright_Blue    = 104,
	On_Bright_Magenta = 105,
	On_Bright_Cyan    = 106,
	On_Bright_White   = 107,
}

@(private)
Color_Type :: enum {
	Color      = 38,
	Background = 48,
}

@(private)
Rgb_Color :: struct {
	value: [3]u8,
	type:  Color_Type,
}

@(private)
Palette_Color :: struct {
	value: u8,
	type:  Color_Type,
}

@(private)
Style :: union {
	AnsiStyleCode,
	Rgb_Color,
	Palette_Color,
}


// shortcut for text
t :: text

// Create a text with ANSI styles
text :: proc(value: string, args: ..Style, allocator := context.allocator) -> string {
	builder := strings.builder_make(allocator = allocator)
	strings.write_string(&builder, ansi.CSI)

	for arg, index in args {
		if index != 0 {
			strings.write_string(&builder, SEP)
		}

		switch v in arg {
		case AnsiStyleCode:
			strings.write_int(&builder, int(v))
		case Rgb_Color:
			strings.write_int(&builder, int(v.type))
			strings.write_string(&builder, AS_RGB)
			strings.write_string(&builder, SEP)
			// color
			strings.write_int(&builder, int(v.value.r))
			strings.write_string(&builder, SEP)
			strings.write_int(&builder, int(v.value.g))
			strings.write_string(&builder, SEP)
			strings.write_int(&builder, int(v.value.b))
		case Palette_Color:
			strings.write_int(&builder, int(v.type))
			strings.write_string(&builder, AS_PALETTE)
			strings.write_string(&builder, SEP)
			strings.write_int(&builder, int(v.value))
		}
	}

	strings.write_string(&builder, ansi.SGR)
	strings.write_string(&builder, value)
	strings.write_string(&builder, RESET)
	return strings.to_string(builder)
}

// Create a RGB color
color :: proc(r, g, b: u8, type: Color_Type = .Color) -> Rgb_Color {
	return Rgb_Color{value = {r, g, b}, type = type}
}

// Create a background RGB color
bg :: proc(r, g, b: u8) -> Rgb_Color {
	return color(r, g, b, .Background)
}

// Create a palette color (216 colors)
palette :: proc(color: u8, type: Color_Type = .Color) -> Palette_Color {
	return Palette_Color{value = color, type = type}
}

// Create a background palette color (216 colors)
palette_bg :: proc(color: u8) -> Palette_Color {
	return palette(color, .Background)
}

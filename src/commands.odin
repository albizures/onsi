package onsi_src

import "core:fmt"
import "core:terminal/ansi"


CLEAR :: "\e[2J\e[3J\e[H"
HIDE_CURSOR :: "\e[?25l"
SHOW_CURSOR :: "\e[?25h"
RESET_ALL :: "\e[c"

// Clear screen
clear :: proc() {
	fmt.print(CLEAR)
}

// Cursor movement
cursor_up :: proc(n: int = 1) -> string {
	return fmt.tprintf("%s%dA", ansi.CSI, n)
}

cursor_down :: proc(n: int = 1) -> string {
	return fmt.tprintf("%s%dB", ansi.CSI, n)
}

cursor_right :: proc(n: int = 1) -> string {
	return fmt.tprintf("%s%dC", ansi.CSI, n)
}

cursor_left :: proc(n: int = 1) -> string {
	return fmt.tprintf("%s%dD", ansi.CSI, n)
}

// Cursor position (line, column)
cursor_position :: proc(line: int, col: int) -> string {
	return fmt.tprintf("%s%d;%dH", ansi.CSI, line, col)
}

cursor_home :: proc() {
	fmt.print(ansi.CSI + "H")
}

erase_back :: proc() {
	fmt.print(ansi.CSI + "J")
}


// Hide cursor
hide_cursor :: proc() {
	fmt.print(HIDE_CURSOR)
}

// Show cursor
show_cursor :: proc() {
	fmt.print(SHOW_CURSOR)
}

// Reset everything
reset :: proc() {
	fmt.print(RESET_ALL)
}

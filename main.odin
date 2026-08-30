package main

import "core:fmt"
import "core:terminal"
import "core:terminal/ansi"

// Colors
LIGHT_BG :: ansi.BG_COLOR_8_BIT + ";180"
DARK_BG :: ansi.BG_COLOR_8_BIT + ";94"
W_FG :: ansi.FG_COLOR_8_BIT + ";255"
B_FG :: ansi.FG_COLOR_8_BIT + ";16"

LIGHT_W :: ansi.CSI + LIGHT_BG + ";" + W_FG + ansi.SGR
LIGHT_B :: ansi.CSI + LIGHT_BG + ";" + B_FG + ansi.SGR
DARK_W :: ansi.CSI + DARK_BG + ";" + W_FG + ansi.SGR
DARK_B :: ansi.CSI + DARK_BG + ";" + B_FG + ansi.SGR
RESET :: ansi.CSI + ansi.RESET + ansi.SGR

Unit :: enum u8 {
	Empty   = 0,
	WPawn   = 1,
	WKnight = 2,
	WBishop = 3,
	WRook   = 4,
	WQueen  = 5,
	WKing   = 6,
	BPawn   = 9,
	BKnight = 10,
	BBishop = 11,
	BRook   = 12,
	BQueen  = 13,
	BKing   = 14,
}

Board :: [64]Unit

Game :: struct {
	board: Board,
}

main :: proc() {
	board: [64]Unit
	g := Game{}
}

unit_to_symbol :: proc(u: Unit) -> rune {
	neutral_u := Unit(u8(u) &~ 0b1000)
	// Switch needs to be partial as we are skipping black
	#partial switch neutral_u {
	case .Empty:
		return ' '
	case .WPawn:
		return '♟'
	case .WKnight:
		return '♞'
	case .WBishop:
		return '♝'
	case .WRook:
		return '♜'
	case .WQueen:
		return '♛'
	case .WKing:
		return '♚'
	}

	return '?'
}

print_board :: proc(board: ^Board) {
	for unit in board {
		s := unit_to_symbol(unit)
                if u8(unit) & 0b1000 {
                  fmt.print()
                }
	}
}

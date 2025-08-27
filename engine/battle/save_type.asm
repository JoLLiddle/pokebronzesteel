; [wCurSpecies] = pokemon ID
; hl = dest addr
SaveMonType:
	call GetPredefRegisters
	push hl
	call LoadMonData
	ld a, [wLoadedMonType2]
	pop hl
	push hl
	add a
	ld hl, TypeNames
	ld e, a
	ld d, $0
	add hl, de
	ld a, [hli]
	ld e, a
	ld d, [hl]
	call CopyToStringBuffer
	pop hl

;INCLUDE "data/types/names.asm"

; -----------------------------------------------------------------------------
;   File: header.s
;   Description: The ROM header data
; -----------------------------------------------------------------------------

.segment "HEADER"
CartTitle: .res 21, $20
.export CartTitle
CartMode: .res 1
.export CartMode

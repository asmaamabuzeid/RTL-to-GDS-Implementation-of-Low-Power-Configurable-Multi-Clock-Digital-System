onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix unsigned /System_tb/SYS_TOP_tb/RX_IN
add wave -noupdate -color Gray90 -radix unsigned /System_tb/SYS_TOP_tb/SYS_CTRL_TOP/ALU_DATA_SAVED
add wave -noupdate -color Gray90 -radix unsigned /System_tb/SYS_TOP_tb/SYS_CTRL_TOP/WRITE_ADD_RECIEVED
add wave -noupdate -color Gray90 -radix unsigned /System_tb/SYS_TOP_tb/SYS_CTRL_TOP/current_state
add wave -noupdate -expand -group Out_Data_Sync -color Cyan -radix hexadecimal /System_tb/SYS_TOP_tb/RX_P_DATA_syncd
add wave -noupdate -expand -group Out_Data_Sync -color Cyan -radix unsigned /System_tb/SYS_TOP_tb/RX_D_VLD_synced
add wave -noupdate -expand -group {Register File} -color Yellow -radix unsigned /System_tb/SYS_TOP_tb/WrEn
add wave -noupdate -expand -group {Register File} -color Yellow -radix hexadecimal /System_tb/SYS_TOP_tb/Wr_D
add wave -noupdate -expand -group {Register File} -color Yellow -radix unsigned /System_tb/SYS_TOP_tb/RdEn
add wave -noupdate -expand -group {Register File} -color Yellow /System_tb/SYS_TOP_tb/SYS_CTRL_TOP/RdData_Valid
add wave -noupdate -expand -group {Register File} -color Yellow -radix hexadecimal /System_tb/SYS_TOP_tb/Rd_D
add wave -noupdate -expand -group {ALU Signals} -color Coral -radix unsigned /System_tb/SYS_TOP_tb/ALU_CLK
add wave -noupdate -expand -group {ALU Signals} -color Coral -radix unsigned /System_tb/SYS_TOP_tb/Gate_EN
add wave -noupdate -expand -group {ALU Signals} -color Coral -radix unsigned /System_tb/SYS_TOP_tb/Oper_A
add wave -noupdate -expand -group {ALU Signals} -color Coral -radix unsigned /System_tb/SYS_TOP_tb/Oper_B
add wave -noupdate -expand -group {ALU Signals} -color Coral -radix unsigned /System_tb/SYS_TOP_tb/ALU_OUT
add wave -noupdate -expand -group {ALU Signals} -color Coral -radix unsigned /System_tb/SYS_TOP_tb/FUN
add wave -noupdate -expand -group {ALU Signals} -color Coral -radix unsigned /System_tb/SYS_TOP_tb/OUT_Valid
add wave -noupdate -expand -group {ALU Signals} -color Coral -radix unsigned /System_tb/SYS_TOP_tb/EN
add wave -noupdate -expand -group {FIFO Signals} -color {Spring Green} -radix hexadecimal /System_tb/SYS_TOP_tb/WR_DATA
add wave -noupdate -expand -group {FIFO Signals} -color {Spring Green} -radix hexadecimal /System_tb/SYS_TOP_tb/SYS_CTRL_TOP/RdData
add wave -noupdate -expand -group {FIFO Signals} -color {Spring Green} -radix hexadecimal /System_tb/SYS_TOP_tb/RD_DATA
add wave -noupdate -expand -group {FIFO Signals} -color {Spring Green} -radix unsigned /System_tb/SYS_TOP_tb/F_EMPTY
add wave -noupdate -expand -group {FIFO Signals} -color {Spring Green} -radix unsigned /System_tb/SYS_TOP_tb/WR_INC
add wave -noupdate -expand -group {FIFO Signals} -color {Spring Green} -radix unsigned /System_tb/SYS_TOP_tb/RD_INC
add wave -noupdate -expand -group {FIFO Signals} -color {Spring Green} -radix unsigned /System_tb/SYS_TOP_tb/FIFO_FULL
add wave -noupdate -expand -group {UART TX Signals} -color Magenta -radix unsigned /System_tb/SYS_TOP_tb/TX_OUT
add wave -noupdate -expand -group {UART TX Signals} -color Magenta -radix unsigned /System_tb/SYS_TOP_tb/Busy
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 2} {5025035206 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 161
configure wave -valuecolwidth 40
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {2436900409 ps} {5203453136 ps}


########################### Define Top Module ############################
                                                   
set top_module SYS_TOP

######################### Formality Setup File ###########################

set synopsys_auto_setup true

set_svf "/home/ICer/ME/System/Backend/DFT/SYS_TOP.svf"


set SSLIB "/home/ICer/ME/System/std_cells/scmetro_tsmc_cl013g_rvt_ss_1p08v_125c.db"
set TTLIB "/home/ICer/ME/System/std_cells/scmetro_tsmc_cl013g_rvt_tt_1p2v_25c.db"
set FFLIB "/home/ICer/ME/System/std_cells/scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c.db"

######################### Reference Container ############################

## Read Reference technology libraries
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/ALU.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/Clk_Div.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/CLK_DIV_MUX.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/CLK_GATE.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/DATA_SYNC.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/PULSE_GEN.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/Register_File.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/RST_SYNC.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/SYS_CTRL.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/SYS_TOP.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/UART_TOP.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/UART_RX/data_sampling.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/UART_RX/deserializer.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/UART_RX/edge_bit_counter.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/UART_RX/FSM_RX.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/UART_RX/parity_Check.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/UART_RX/stop_Check.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/UART_RX/strt_Check.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/UART_RX/UART_RX_TOP.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/UART_TX/FSM_TX.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/UART_TX/MUX.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/UART_TX/Parity_Calc.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/UART_TX/serializer.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/UART_TX/UART_TX_TOP.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/Asynchronous_FIFO/ASYNC_FIFO_TOP.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/Asynchronous_FIFO/DF_SYNC.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/Asynchronous_FIFO/FIFO_MEM_CNTRL.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/Asynchronous_FIFO/FIFO_RD.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/Asynchronous_FIFO/FIFO_WR.v"
read_verilog -container Ref "/home/ICer/ME/System/Backend/DFT/RTLs/mux2x1.v"


## Read Reference Design Files
read_db -container Ref [list $SSLIB $TTLIB $FFLIB]

## set the top Reference Design 
set_reference_design SYS_TOP
set_top SYS_TOP

######################## Implementation Container #########################

## Read Implementation Design Files
read_verilog -container Imp "/home/ICer/ME/System/System_pnr_final/pnr/export/SYS_TOP.v"

## Read Implementation technology libraries
read_db -container Imp [list $SSLIB $TTLIB $FFLIB]
 
## set the top Implementation Design
set_implementation_design SYS_TOP
set_top SYS_TOP

############################### Don't verify #################################

# do not verify scan in & scan out ports as a compare point as it is existed only after synthesis and not existed in the RTL

#scan in
set_dont_verify_points -type port Ref:/WORK/*/SI*
set_dont_verify_points -type port Imp:/WORK/*/SI*

#scan_out
set_dont_verify_points -type port Ref:/WORK/*/SO*
set_dont_verify_points -type port Imp:/WORK/*/SO*

############################### constants #####################################

# all atpg enable(test_mode, scan_enable) are zero during formal compare

#test_mode
set_constant Ref:/WORK/*/test_mode 0
set_constant Imp:/WORK/*/test_mode 0

#scan_enable
set_constant Ref:/WORK/*/SE 0
set_constant Imp:/WORK/*/SE 0


########################### matching Compare points ##########################

match

################################# verify #####################################

set successful [verify]
if {!$successful} {
diagnose
analyze_points -failing
}

report_passing_points > "reports/passing_points.rpt"
report_failing_points > "reports/failing_points.rpt"
report_aborted_points > "reports/aborted_points.rpt"
report_unverified_points > "reports/unverified_points.rpt"


start_gui

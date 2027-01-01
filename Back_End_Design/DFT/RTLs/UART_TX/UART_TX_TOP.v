module UART_TX_TOP #(
    parameter Data_Width = 8
)(

input                  CLK,         // Clock Signal
input                  RST,         // Active Low Reset
input [Data_Width-1:0] P_DATA,      // Parallel IN Data
input                  DATA_VALID,  // IN Data Valid
input                  PAR_EN,      // Parity Enable
input                  PAR_TYP,     // Parity Type
           
output                 TX_OUT,      // Frame serial bits
output                 Busy         // Uart status signa

);

wire ser_done,
     ser_en,
     ser_data,
     par_bit;

wire [1:0] mux_sel;

FSM_TX FSM_TX_TOP(

.CLK_FSM(CLK),
.RST_FSM(RST),
.Data_Valid_FSM(DATA_VALID),
.PAR_EN_FSM(PAR_EN),
.ser_done_FSM(ser_done),

.ser_en_FSM(ser_en),
.mux_sel_FSM(mux_sel),
.busy_FSM(Busy)

);

serializer  #(
     .Data_Width(Data_Width)
)serializer_TX(

.CLK_SER(CLK),
.RST_SER(RST),
.ser_en_SER(ser_en),
.P_DATA_SER(P_DATA),
.Data_Valid_ser(DATA_VALID),
.Busy_ser(Busy),

.ser_done_SER(ser_done),
.ser_data_SER(ser_data)

);

Parity_Calc #(
     .Data_Width(Data_Width)
)parity_Calc_TX(

.P_DATA_PAR(P_DATA),
.PAR_TYP_PAR(PAR_TYP),
.CLK_PAR(CLK),
.RST_PAR(RST),
.Data_Valid_PAR(DATA_VALID),
.Busy_PAR(Busy),
.parity_enable_PAR(PAR_EN),

.par_bit_PAR(par_bit)

);

MUX MUX_TX(

.mux_sel_MUX(mux_sel),
.ser_data_MUX(ser_data),
.par_bit_MUX(par_bit),

.TX_OUT_MUX(TX_OUT)

);

endmodule

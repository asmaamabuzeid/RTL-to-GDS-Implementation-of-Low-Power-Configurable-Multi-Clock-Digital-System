module UART_RX_TOP #(
    parameter Data_Width     = 8,
              Prescale_width = 6
)(
    input                      RX_IN,          // Frame serial bits
    input [Prescale_width-1:0] Prescale,       // Number of samples per bit
    input                      PAR_EN,         // Parity Enable
    input                      PAR_TYP,        // Parity Type
    input                      CLK,            // Domain 2 Clock Signal
    input                      RST,            // Domain 2 Active Low Reset
 
    output [Data_Width-1:0]    P_DATA,         // Parallel Out Data
    output                     Parity_Error,   // Frame parity error
    output                     Stop_Error,     // Frame stop error
    output                     data_valid      // Out Data Valid
);

localparam cnt_bits_width = $clog2(Data_Width);

wire dat_samp_en,enable,sampled_bit,deser_en,stp_err;
wire  par_chk_en,par_err,strt_chk_en,strt_glitch,stp_chk_en;

wire [Prescale_width-1:0] edge_cnt;
wire [cnt_bits_width:0] bit_cnt;

data_sampling #(
    .Prescale_width(Prescale_width)
)data_sampling_top(
    .RX_IN_DS(RX_IN),
    .Prescale_DS(Prescale),
    .dat_samp_en_DS(dat_samp_en),
    .edge_cnt_DS(edge_cnt),
    .sampled_bit_DS(sampled_bit),
    .CLK_DS(CLK),
    .RST_DS(RST)
);

deserializer #(
    .Prescale_width(Prescale_width),
    .Data_Width(Data_Width)
)deserializer_top(
    .sampled_bit_deser(sampled_bit),
    .deser_en_deser(deser_en),
    .P_DATA_deser(P_DATA),
    .CLK__deser(CLK),
    .RST__deser(RST),
    .bit_cnt_deser(bit_cnt),    
    .edge_cnt_deser(edge_cnt),      
    .Prescale_deser(Prescale)  
);

edge_bit_counter #(
    .Prescale_width(Prescale_width),
    .Data_Width(Data_Width)
)edge_bit_counter_top(
    .edge_cnt_EBC(edge_cnt),
    .bit_cnt_EBC(bit_cnt),
    .enable_EBC(enable),
    .CLK__EBC(CLK),
    .RST__EBC(RST),
    .parity_en_EBC(PAR_EN),
    .Prescale_EBC(Prescale) 
);

FSM_RX #(
    .Prescale_width(Prescale_width),
    .Data_Width(Data_Width)
)FSM_RX_top(
    .RX_IN_FSM(RX_IN),
    .PAR_EN_FSM(PAR_EN),
    .dat_samp_en_FSM(dat_samp_en),
    .edge_cnt_FSM(edge_cnt),
    .bit_cnt_FSM(bit_cnt),
    .enable_FSM(enable),
    .deser_en_FSM(deser_en),
    .data_valid_FSM(data_valid),
    .stp_err_FSM(stp_err),
    .stp_chk_en_FSM(stp_chk_en),
    .strt_glitch_FSM(strt_glitch),
    .strt_chk_en_FSM(strt_chk_en),
    .par_err_FSM(par_err),
    .par_chk_en_FSM(par_chk_en),
    .Prescale_FSM(Prescale), 
    .RST_FSM(RST),
    .CLK_FSM(CLK),
    .Parity_Error_FSM(Parity_Error), 
    .Stop_Error_FSM(Stop_Error)  
);

parity_Check #(
    .Data_Width(Data_Width)
)parity_Check_top(
    .PAR_TYP_PAR(PAR_TYP),
    .par_chk_en_PAR(par_chk_en),
    .sampled_bit_PAR(sampled_bit),
    .par_err_PAR(par_err),
    .P_DATA_PAR(P_DATA) 
);

stop_Check stop_Check_top(
    .stp_chk_en_STOPC(stp_chk_en),
    .stp_err_STOPC(stp_err),
    .CLK_STOPC(CLK),
    .RST_STOPC(RST),
    .sampled_bit_STOPC(sampled_bit)
);

strt_Check strt_Check_top(
    .strt_chk_en_STARTC(strt_chk_en),
    .strt_glitch_STARTC(strt_glitch),
    .CLK_STARTC(CLK),
    .RST_STARTC(RST),
    .sampled_bit_STARTC(sampled_bit)
);

endmodule

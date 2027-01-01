

module SYS_TOP #(
    parameter Data_Width      = 8 ,
              Add_Width       = 4 ,  

              Div_Ratio       = 8 ,
              NUM_STAGES_RST  = 2 ,   // Number of stages of RST Synchronizer

              Reg_Depth       = 16,
              Prescale_width  = 6,

              ptr_size_FIFO   = 4,   //FIFO Pointer Size
              NUM_STAGES      = 2,   // Number of CLK synchronizer stages in FIFO and Data synchronizer

              Address_size    = 3,   // Address Size of FIFO
              NUM_OF_CHAINS   = 4
)(           
    input  wire                     scan_clk       ,
    input  wire                     scan_rst       ,
    input  wire                     test_mode      ,
    input  wire [NUM_OF_CHAINS-1:0] SI             ,
    input  wire                     SE             ,
    output wire [NUM_OF_CHAINS-1:0] SO             ,

    input                  REF_CLK        ,
    input                  RST            ,
    input                  UART_CLK       ,
    input                  RX_IN          ,

    output                 TX_OUT         ,
    output                 RX_parity_error,
    output                 RX_Stop_Error

);

// DFT Signals
wire muxed_REF_CLK, muxed_ALU_CLK, muxed_UART_CLK , muxed_TX_CLK, muxed_RX_CLK, muxed_RST, muxed_SYNC_RST_1, muxed_SYNC_RST_2;

// Connected to supply
wire Clock_div_en;

// Clock gate signals
wire ALU_CLK;

// RST SYNC 1 ( domain 1 )
wire SYNC_RST_1;

// RST SYNC 2 ( domain 2 )
wire SYNC_RST_2;

// TX Clock divider signal
wire TX_CLK;

// RX Clock divider signal
wire RX_CLK;


// clock divider mux signal
wire [Data_Width-1:0] RX_div_Ratio;

// Register file signals
wire [Data_Width-1:0] Oper_A, Oper_B, UART_confg, Div_Ratio_sig ;
wire                  WrEn, RdEn, Rd_D_VLd;
wire [Add_Width-1:0]  Addr;
wire [Data_Width-1:0] Wr_D, Rd_D;

// ALU signals
wire [3:0]                FUN;
wire                      EN,OUT_Valid;
wire [(2*Data_Width)-1:0] ALU_OUT;

// to clock gate 
wire Gate_EN;

// FIFO SIgnals
wire                  WR_INC, FIFO_FULL, F_EMPTY;
wire                  RD_INC ;       //output of pulse generator
wire [Data_Width-1:0] WR_DATA, RD_DATA;

// Pulse Generator
wire Busy;   

//RX Signals
wire [Data_Width-1:0] RX_OUT_P_sig;
wire                  RX_OUT_V_sig;   // Input to Data Sync

// Data Sync signals
wire [Data_Width-1:0] RX_P_DATA_syncd;  //synced data from data synchronizer
wire                  RX_D_VLD_synced;

wire gate_en_bypass;
// DFT enable Bybass
assign gate_en_bypass = test_mode | Gate_EN ;

CLK_DIV_MUX #(
    .Data_Width    (Data_Width)    ,
    .Prescale_width(Prescale_width)
)CLK_DIV_MUX_TOP(
    .IN (UART_confg[Data_Width-1:2]),

    .OUT(RX_div_Ratio)
);

CLK_GATE CLK_GATE_TOP(
    .CLK_EN   (gate_en_bypass),
    .CLK      (muxed_REF_CLK),

    .GATED_CLK(ALU_CLK)
);

Clk_Div #(
    .Div_Ratio(Div_Ratio)
)Clk_Div_TOP_TX(
    .i_ref_clk  (muxed_UART_CLK)  ,
    .i_rst_n    (muxed_SYNC_RST_2),
    .i_clk_en   (Clock_div_en)    ,
    .i_div_ratio(Div_Ratio_sig)   ,

    .o_div_clk  (TX_CLK)
);

Clk_Div #(
    .Div_Ratio(Div_Ratio)
)Clk_Div_TOP_RX(
    .i_ref_clk  (muxed_UART_CLK)    ,
    .i_rst_n    (muxed_SYNC_RST_2)  ,
    .i_clk_en   (Clock_div_en),
    .i_div_ratio(RX_div_Ratio)    ,

    .o_div_clk  (RX_CLK)
);

RST_SYNC #(
    .NUM_STAGES(NUM_STAGES_RST)
)RST_SYNC_TOP_1(
    .CLK     (muxed_REF_CLK)    ,
    .RST     (muxed_RST)        ,

    .SYNC_RST(SYNC_RST_1)
);

RST_SYNC #(
    .NUM_STAGES(NUM_STAGES_RST)
)RST_SYNC_TOP_2(
    .CLK     (muxed_UART_CLK)  ,
    .RST     (muxed_RST)       ,

    .SYNC_RST(SYNC_RST_2)
);

Register_File #(
    .Reg_Depth (Reg_Depth) ,
    .Data_Width(Data_Width),
    .Add_Width (Add_Width)
)Register_File_TOP(
    .CLK         (muxed_REF_CLK)    ,
    .RST         (muxed_SYNC_RST_1) ,

    .WrEn        (WrEn)       ,
    .RdEn        (RdEn)       ,

    .Address     (Addr)       ,
    .WrData      (Wr_D)       ,

    .RdData      (Rd_D)       ,
    .RdData_Valid(Rd_D_VLd)   ,

    .REG0         (Oper_A)    ,
    .REG1         (Oper_B)    ,

    .REG2         (UART_confg),
    .REG3         (Div_Ratio_sig)
);

ALU #(
    .op_width (Data_Width)   
)ALU_TOP(
    .CLK      (ALU_CLK)    ,
    .RST      (muxed_SYNC_RST_1) ,

    .A        (Oper_A)     ,
    .B        (Oper_B)     ,

    .ALU_FUN  (FUN)        ,
    .Enable   (EN)         ,

    .ALU_OUT  (ALU_OUT)    ,
    .OUT_VALID(OUT_Valid)
    
);

ASYNC_FIFO_TOP #(
    .DATA_WIDTH  (Data_Width)     ,
    .ptr_size    (ptr_size_FIFO)  ,
    .Address_size(Address_size)   ,
    .NUM_STAGES  (NUM_STAGES)
)ASYNC_FIFO_TOP_inst(
    .W_CLK  (muxed_REF_CLK)   ,
    .W_RST  (muxed_SYNC_RST_1),
    .W_INC  (WR_INC)    ,

    .R_CLK  (muxed_TX_CLK)    ,
    .R_RST  (muxed_SYNC_RST_2),
    .R_INC  (RD_INC)    ,

    .WR_DATA(WR_DATA)   ,
    .RD_DATA(RD_DATA)   ,

    .FULL   (FIFO_FULL) ,
    .EMPTY  (F_EMPTY)

);

PULSE_GEN PULSE_GEN_TOP(
    .RST      (muxed_SYNC_RST_2),
    .CLK      (muxed_TX_CLK)    ,

    .LVL_SIG  (Busy)            ,
    .PULSE_SIG(RD_INC)    
);

DATA_SYNC #(
    .NUM_STAGES(NUM_STAGES),
    .BUS_WIDTH (Data_Width)
)DATA_SYNC_TOP(
    .dest_clk    (muxed_REF_CLK)        ,
    .dest_rst    (muxed_SYNC_RST_1)     ,

    .unsync_bus  (RX_OUT_P_sig)   ,
    .bus_enable  (RX_OUT_V_sig)   ,

    .sync_bus    (RX_P_DATA_syncd),
    .enable_pulse(RX_D_VLD_synced)
);

UART_TOP #(
    .Data_Width    (Data_Width)    ,
    .Prescale_width(Prescale_width)
)UART_TOP_inst(
    .CLK_TX          (muxed_TX_CLK)              ,
    .TX_IN_P         (RD_DATA)                   ,
    .TX_IN_V         (!F_EMPTY)                  ,

    .CLK_RX          (muxed_RX_CLK)              ,
    .RX_IN_S         (RX_IN)                     ,
    .Prescale        (UART_confg[Data_Width-1:2]),

    .RST             (muxed_SYNC_RST_2)          ,
    .TX_parity_enable(UART_confg[0])             ,
    .TX_parity_type  (UART_confg[1])             ,

    .TX_OUT_S        (TX_OUT)                    ,
    .TX_Busy         (Busy)                      ,

    .RX_OUT_P        (RX_OUT_P_sig)              ,
    .RX_parity_error (RX_parity_error)           ,
    .RX_OUT_V        (RX_OUT_V_sig)              ,
    .RX_Stop_Error   (RX_Stop_Error)

);

SYS_CTRL #(
    .Data_Width   (Data_Width),
    .Add_Width    (Add_Width)
)SYS_CTRL_TOP(
    .CLK         (muxed_REF_CLK)        ,
    .RST         (muxed_SYNC_RST_1)     ,

    .ALU_OUT     (ALU_OUT)        ,
    .OUT_Valid   (OUT_Valid)      ,

    .RdData      (Rd_D)           ,
    .RdData_Valid(Rd_D_VLd)       ,

    .RX_P_DATA   (RX_P_DATA_syncd),
    .RX_D_VLD    (RX_D_VLD_synced),

    .ALU_FUN     (FUN)            ,
    .EN          (EN)             ,

    .CLK_EN      (Gate_EN)        ,
    .Address     (Addr)           ,

    .WrEn        (WrEn)           ,
    .RdEn        (RdEn)           ,

    .WrData      (Wr_D)           ,
    .TX_P_DATA   (WR_DATA)        ,

    .TX_D_VLD    (WR_INC)         ,
    .FIFO_FULL   (FIFO_FULL)      ,

    .clk_div_en  (Clock_div_en)
    
);

//mux all clocks

mux2x1 U0(
   .IN0(REF_CLK),
   .IN1(scan_clk),
   .SEL(test_mode),
   .OUT(muxed_REF_CLK)
);

mux2x1 U1(
   .IN0(UART_CLK),
   .IN1(scan_clk),
   .SEL(test_mode),
   .OUT(muxed_UART_CLK)
);
/*
mux2x1 U2(
   .IN0(ALU_CLK),
   .IN1(scan_clk),
   .SEL(test_mode),
   .OUT(muxed_ALU_CLK)
);
*/
mux2x1 U3(
   .IN0(TX_CLK),
   .IN1(scan_clk),
   .SEL(test_mode),
   .OUT(muxed_TX_CLK)
);

mux2x1 U4(
   .IN0(RX_CLK),
   .IN1(scan_clk),
   .SEL(test_mode),
   .OUT(muxed_RX_CLK)
);


//mux all resets
mux2x1 U5(
   .IN0(RST),
   .IN1(scan_rst),
   .SEL(test_mode),
   .OUT(muxed_RST)
);

mux2x1 U6(
   .IN0(SYNC_RST_1),
   .IN1(scan_rst),
   .SEL(test_mode),
   .OUT(muxed_SYNC_RST_1)
);

mux2x1 U7(
   .IN0(SYNC_RST_2),
   .IN1(scan_rst),
   .SEL(test_mode),
   .OUT(muxed_SYNC_RST_2)
);

endmodule


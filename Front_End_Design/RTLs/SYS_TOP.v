module SYS_TOP #(
    parameter Data_Width      = 8 ,
              Add_Width       = 4 ,  

              Div_Ratio       = 8 ,
              NUM_STAGES_RST  = 2 ,   // Number of stages of RST Synchronizer

              Reg_Depth       = 16,
              Prescale_width  = 6,

              ptr_size_FIFO   = 4,   //FIFO Pointer Size
              NUM_STAGES      = 2,   // Number of CLK synchronizer stages in FIFO and Data synchronizer

              Address_size    = 3    // Address Size of FIFO
)(           

    input                  REF_CLK        ,
    input                  RST            ,
    input                  UART_CLK       ,
    input                  RX_IN          ,

    output                 TX_OUT         ,
    output                 RX_parity_error,
    output                 RX_Stop_Error

);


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

// Register file synced data
//wire [Data_Width-1:0] Synced_UART_confg;

//wire [Data_Width-1:0] DFF_to_Clk_Div_TX;

CLK_DIV_MUX #(
    .Data_Width    (Data_Width)    ,
    .Prescale_width(Prescale_width)
)CLK_DIV_MUX_TOP(
    .IN (UART_confg[Data_Width-1:2]),

    .OUT(RX_div_Ratio)
);

CLK_GATE CLK_GATE_TOP(
    .CLK_EN   (Gate_EN),
    .CLK      (REF_CLK),

    .GATED_CLK(ALU_CLK)
);

Clk_Div #(
    .Div_Ratio(Div_Ratio)
)Clk_Div_TOP_TX(
    .i_ref_clk  (UART_CLK)  ,
    .i_rst_n    (SYNC_RST_2),
    .i_clk_en   (Clock_div_en)      ,
    .i_div_ratio(Div_Ratio_sig) ,

    .o_div_clk  (TX_CLK)
);

Clk_Div #(
    .Div_Ratio(Div_Ratio)
)Clk_Div_TOP_RX(
    .i_ref_clk  (UART_CLK)    ,
    .i_rst_n    (SYNC_RST_2)  ,
    .i_clk_en   (Clock_div_en),
    .i_div_ratio(RX_div_Ratio)    ,

    .o_div_clk  (RX_CLK)
);

RST_SYNC #(
    .NUM_STAGES(NUM_STAGES_RST)
)RST_SYNC_TOP_1(
    .CLK     (REF_CLK)    ,
    .RST     (RST)        ,

    .SYNC_RST(SYNC_RST_1)
);

RST_SYNC #(
    .NUM_STAGES(NUM_STAGES_RST)
)RST_SYNC_TOP_2(
    .CLK     (UART_CLK)  ,
    .RST     (RST)       ,

    .SYNC_RST(SYNC_RST_2)
);

Register_File #(
    .Reg_Depth (Reg_Depth) ,
    .Data_Width(Data_Width),
    .Add_Width (Add_Width)
)Register_File_TOP(
    .CLK         (REF_CLK)    ,
    .RST         (SYNC_RST_1) ,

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
    .RST      (SYNC_RST_1) ,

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
    .W_CLK  (REF_CLK)   ,
    .W_RST  (SYNC_RST_1),
    .W_INC  (WR_INC)    ,

    .R_CLK  (TX_CLK)    ,
    .R_RST  (SYNC_RST_2),
    .R_INC  (RD_INC)    ,

    .WR_DATA(WR_DATA)   ,
    .RD_DATA(RD_DATA)   ,

    .FULL   (FIFO_FULL) ,
    .EMPTY  (F_EMPTY)

);

PULSE_GEN PULSE_GEN_TOP(
    .RST      (SYNC_RST_2),
    .CLK      (TX_CLK)    ,

    .LVL_SIG  (Busy)      ,
    .PULSE_SIG(RD_INC)    
);

DATA_SYNC #(
    .NUM_STAGES(NUM_STAGES),
    .BUS_WIDTH (Data_Width)
)DATA_SYNC_TOP(
    .dest_clk    (REF_CLK)        ,
    .dest_rst    (SYNC_RST_1)     ,

    .unsync_bus  (RX_OUT_P_sig)   ,
    .bus_enable  (RX_OUT_V_sig)   ,

    .sync_bus    (RX_P_DATA_syncd),
    .enable_pulse(RX_D_VLD_synced)
);

UART_TOP #(
    .Data_Width    (Data_Width)    ,
    .Prescale_width(Prescale_width)
)UART_TOP_inst(
    .CLK_TX          (TX_CLK)                    ,
    .TX_IN_P         (RD_DATA)                   ,
    .TX_IN_V         (!F_EMPTY)                  ,

    .CLK_RX          (RX_CLK)                    ,
    .RX_IN_S         (RX_IN)                     ,
    .Prescale        (UART_confg[Data_Width-1:2]),

    .RST             (SYNC_RST_2)                       ,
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
    .CLK         (REF_CLK)        ,
    .RST         (SYNC_RST_1)     ,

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

/*
DF_SYNC #(
        .NUM_STAGES(NUM_STAGES),
        .ptr_size(ptr_size_FIFO)
    ) RegFile_to_RX (
        .CLK(RX_CLK),
        .RST(SYNC_RST_2),
        .Async_ptr(UART_confg),
        .Sync_ptr(Synced_UART_confg)
    );

DF_SYNC #(
        .NUM_STAGES(NUM_STAGES),
        .ptr_size(ptr_size_FIFO)
    ) RegFile_to_ClkDiv (
        .CLK(UART_CLK),
        .RST(SYNC_RST_2),
        .Async_ptr(Div_Ratio_sig),
        .Sync_ptr(DFF_to_Clk_Div_TX)
    );
*/

endmodule
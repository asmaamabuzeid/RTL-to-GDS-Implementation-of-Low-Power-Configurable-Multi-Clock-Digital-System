module ASYNC_FIFO_TOP #(
    parameter DATA_WIDTH = 8,     // Data Width
    parameter ptr_size  = 4,      // Pointer Size
    parameter Address_size = 3,   // Address Size
    parameter NUM_STAGES = 2      // Number of synchronizer stages
)(
    input  wire                  W_CLK,    // write domian operating clock
    input  wire                  W_RST,    // write domian active low reset
    input  wire                  W_INC,    // Write enable signal

    input  wire                  R_CLK,    // Read domian operating clock
    input  wire                  R_RST,    // Read domian active low reset
    input  wire                  R_INC,    // Read enable signal

    input  wire [DATA_WIDTH-1:0] WR_DATA,  // Write data bus

    output wire [DATA_WIDTH-1:0] RD_DATA,  // Read data bus
    
    output wire                  FULL,     // FIFO full flag
    output wire                  EMPTY     // FIFO empty flag
);
   
    
    wire [Address_size-1:0] w_addr, r_addr;
    wire [ptr_size-1:0]   w_ptr, r_ptr;
    wire [ptr_size-1:0]   wq2_rptr, rq2_wptr;

    // 1. Synchronize Read Pointer into Write Clock Domain 
    DF_SYNC #(
        .NUM_STAGES(NUM_STAGES),
        .ptr_size(ptr_size)
    ) sync_r2w (
        .CLK(W_CLK),
        .RST(W_RST),
        .Async_ptr(r_ptr),
        .Sync_ptr(wq2_rptr)
    );

    // 2. Synchronize Write Pointer into Read Clock Domain (w_ptr -> R_CLK)
    DF_SYNC #(
        .NUM_STAGES(NUM_STAGES),
        .ptr_size(ptr_size)
    ) sync_w2r (
        .CLK(R_CLK),
        .RST(R_RST),
        .Async_ptr(w_ptr),
        .Sync_ptr(rq2_wptr)
    );

// 3. FIFO Write Logic
    FIFO_WR #(
        .Address_size(Address_size),
        .ptr_size(ptr_size)
    ) fifo_wr_inst (
        .w_clk(W_CLK),
        .w_rst_n(W_RST),
        .w_en(W_INC),
        .wq2_rptr(wq2_rptr),
        .w_full(FULL),
        .w_addr(w_addr),
        .w_gray_ptr(w_ptr)
    );

    // 4. FIFO Read Logic
    FIFO_RD #(
        .Address_size(Address_size),
        .ptr_size(ptr_size)
    ) fifo_rd_inst (
        .r_clk(R_CLK),
        .r_rst_n(R_RST),
        .r_en(R_INC),
        .rq2_wptr(rq2_wptr),
        .r_empty(EMPTY),
        .r_addr(r_addr),
        .r_gray_ptr(r_ptr)
    );

    // 5. Dual-Port RAM Controller
    FIFO_MEM_CNTRL #(
        .DATA_WIDTH(DATA_WIDTH),
        .Address_size(Address_size)
    ) fifo_mem_inst (
        .w_clk(W_CLK),
        .w_en(W_INC),
        .w_addr(w_addr),
        .w_data(WR_DATA),
        .r_addr(r_addr),
        .w_rst_n(W_RST),
        .w_full(FULL),
        .r_data(RD_DATA)
    );

endmodule
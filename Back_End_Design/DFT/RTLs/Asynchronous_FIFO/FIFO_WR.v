module FIFO_WR #(
    parameter Address_size = 3,
    parameter ptr_size = 4        // Pointer Width
)(  
    input                         w_clk,      // Write domian operating clock
    input                         w_rst_n,    // Write domian active low reset
    input                         w_en,       // Write enable signal
    input      [ptr_size-1:0]     wq2_rptr,   // Synchronized gray coded read pointer
    output                        w_full,     // FIFO full flag
    output     [Address_size-1:0] w_addr,     // Generated binary write address
    output     [ptr_size-1:0]     w_gray_ptr  // Generated gray coded write pointer from write address
);

reg [ptr_size-1:0] w_ptr,w_gray_ptr_reg;
 
assign w_gray_ptr = w_gray_ptr_reg;

// Increment binary pointer
always@(posedge w_clk or negedge w_rst_n)
begin
    if(!w_rst_n)
    begin
       w_ptr <= 0;
       w_gray_ptr_reg <= 0;
    end
    else if(w_en && !w_full)
    begin
        w_ptr <= w_ptr + 1;
        w_gray_ptr_reg <= ((w_ptr + 1) >> 1) ^ (w_ptr + 1);       // Increamenting the gray pointer to update it's value in the same clock cycle
    end
end

// Generated write address from write pointer
assign w_addr = w_ptr[Address_size-1:0];

// Generation of full flag
assign w_full = (w_gray_ptr[ptr_size-1] != wq2_rptr[ptr_size-1]) &&(w_gray_ptr[ptr_size-2] != wq2_rptr[ptr_size-2]) && (w_gray_ptr[ptr_size-3:0] == wq2_rptr[ptr_size-3:0]);

endmodule


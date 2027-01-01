
module FIFO_RD #(
    parameter Address_size = 3,
    parameter ptr_size = 4
      
)(
    input                          r_clk,     // Read domian operating clock
    input                          r_rst_n,   // Read domian active low reset
    input                          r_en,      // Read control enable signal
    input      [ptr_size-1:0]      rq2_wptr,  // synchronized gray coded write pointer

    output                         r_empty,   // FIFO empty flag
    output     [Address_size-1:0]  r_addr,    // Generated binary read address
    output     [ptr_size-1:0]      r_gray_ptr // Generated gray coded read pointer from read address
);

reg [ptr_size-1:0] r_ptr,r_gray_ptr_reg;


assign r_gray_ptr = r_gray_ptr_reg;


// Increment binary pointer
always@(posedge r_clk or negedge r_rst_n)
begin
    if(!r_rst_n)
    begin
          r_ptr  <= 0;
          r_gray_ptr_reg <= 0;
    end
    else if(r_en && !r_empty)
    begin
        r_ptr <= r_ptr + 1;
        r_gray_ptr_reg <= ((r_ptr + 1 ) >> 1) ^ (r_ptr + 1);      // Increamenting the gray pointer to update it's value in the same clock cycle
    end  
end

// Generated read address from read pointer
assign r_addr = r_ptr[Address_size-1:0];

// Generation of empty flag
assign r_empty = (rq2_wptr == r_gray_ptr);


endmodule


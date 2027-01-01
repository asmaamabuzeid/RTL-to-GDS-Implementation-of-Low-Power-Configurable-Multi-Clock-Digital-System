module FIFO_MEM_CNTRL #(
    parameter DATA_WIDTH = 8,             // Data Width
    parameter Address_size = 3            // Address Size
    ) (
    input                       w_clk,    // Write domian operating clock
    input                       w_en,     // Write Enable signal
    input                       w_rst_n,  // Write domian active low reset
    input                       w_full,   // FIFO full flag
    input  [Address_size-1:0]   w_addr,   // Write address bus
    input  [DATA_WIDTH-1:0]     w_data,   // Write data bus
    input  [Address_size-1:0]   r_addr,   // Synchronized read pointer bus
   
    output [DATA_WIDTH-1:0]     r_data    // Read data bus

);

// Generating FIFO Depth 
localparam Depth = 1 << Address_size;

// FIFO Memory
reg [DATA_WIDTH-1:0] Mem [Depth-1:0];

integer i;
wire w_clken;


always @(posedge w_clk or negedge w_rst_n)
begin
    if(!w_rst_n)
    begin
    for(i=0; i<Depth; i=i+1)
       Mem[i] <= 0;
    end
    else if(w_clken)
        // Writing Data
         Mem[w_addr] <= w_data;
end

assign r_data = Mem[r_addr];       // Reading domain from Memory
assign w_clken = !w_full & w_en;   // Write Clock Enable Condition
endmodule

module RST_SYNC #(
    parameter NUM_STAGES = 3
)(
    input  wire CLK,                // CLock Signal
    input  wire RST,                // Active Low Async Reset
    output wire SYNC_RST            // Active Low synchronized Reset

);

reg [NUM_STAGES-1:0] sync_stages;

always @(posedge CLK or negedge RST)
begin
    if(!RST)
      sync_stages <= 0;
    else
      sync_stages <= {sync_stages[NUM_STAGES-2:0],1'b1};   // pushing 1 to make it active low rst sync with clk
end

assign SYNC_RST = sync_stages[NUM_STAGES-1];

endmodule
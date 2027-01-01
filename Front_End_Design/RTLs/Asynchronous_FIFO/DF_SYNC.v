module DF_SYNC #(
    parameter NUM_STAGES = 2, 
    parameter ptr_size = 4

    )(
    input  wire                CLK,          // Destination Clock Signal
    input  wire                RST,          // Destination Active Low Reset
    input  wire [ptr_size-1:0] Async_ptr,    // Unsynchronized bus (Gray-Coded)
    output reg  [ptr_size-1:0] Sync_ptr      // Synchronized bus (Gray-Coded)
);

reg [NUM_STAGES-1:0] sync_stages [ptr_size-1:0];
integer i;

always@(posedge CLK or negedge RST)
begin
    if(!RST)
    begin
        for(i=0; i<ptr_size; i=i+1)
        //Reset to all stages bits
        sync_stages[i] <= 0;
    end
    else
    begin
     for (i=0; i<ptr_size; i=i+1)
        // Synchronize Input into 2 Flops
         sync_stages[i] <= {sync_stages[i][NUM_STAGES-2:0], Async_ptr[i]};   
    end
end

always @(*)
begin
    for (i=0; i<ptr_size; i=i+1)
        //Output Stage
        Sync_ptr[i] = sync_stages[i][NUM_STAGES-1];
end

endmodule

 
 
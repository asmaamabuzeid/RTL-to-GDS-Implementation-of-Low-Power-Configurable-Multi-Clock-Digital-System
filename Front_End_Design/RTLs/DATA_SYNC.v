module DATA_SYNC#(
    parameter NUM_STAGES = 2,
    parameter BUS_WIDTH  = 8
)(

    input  wire                   dest_clk,          // Destination Clock Signal
    input  wire                   dest_rst,          // Destination Active Low Reset
    input  wire [BUS_WIDTH-1:0]   unsync_bus,        // Unsynchronized bus
    input  wire                   bus_enable,        // Bus enable signa
    output reg  [BUS_WIDTH-1:0]   sync_bus,          // synchronized bus
    output reg                    enable_pulse       // enable pulse signal

);

reg [NUM_STAGES-1:0] sync_stages;

//Synchronizer Logic
always@(posedge dest_clk or negedge dest_rst)
begin
    if(!dest_rst)
    begin
    sync_stages <= 0;
    end

    else 
    begin
        //Shifting Bus Enable through the Double Flop
        sync_stages <= {sync_stages[NUM_STAGES-2:0],bus_enable};   
    end
end

reg pulse_gen_ff;


always @(posedge dest_clk or negedge dest_rst)
begin
    if(!dest_rst)
    begin
      pulse_gen_ff <= 0;
    end

    else
    begin
       //Delayed Version of the Synchronized Enable
       pulse_gen_ff <= sync_stages[NUM_STAGES-1];                   
    end
end

wire pulse_gen;
assign pulse_gen = (sync_stages[NUM_STAGES-1] )& (~pulse_gen_ff);    //Pulse generation Logic

always@(posedge dest_clk or negedge dest_rst)
begin
    if(!dest_rst)
    begin
        enable_pulse <= 0;
        sync_bus     <= 0;  
    end

    else
    begin
        enable_pulse <= pulse_gen;        //Output Generated Pulse
        if(pulse_gen)                     //Data bus logic enabled through mux
        sync_bus <= unsync_bus;          
    end
end
endmodule 


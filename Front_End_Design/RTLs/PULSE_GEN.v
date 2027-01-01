module PULSE_GEN(

    input  wire RST,       // Domain 2 Active Low Reset
    input  wire CLK,       // Domain 2 Clock Signal

    input  wire LVL_SIG,   // Level signal

    output wire PULSE_SIG  // Output generated Pulse 
);

reg ff_1;

//Pulse generation logic
assign PULSE_SIG = LVL_SIG & (~ff_1);

always @(posedge CLK or negedge RST)
 begin
    if(!RST)
    begin
        ff_1 <= 0;
    end
    else
    begin
       // Shift input to output
       ff_1 <= LVL_SIG;
    end
end
endmodule
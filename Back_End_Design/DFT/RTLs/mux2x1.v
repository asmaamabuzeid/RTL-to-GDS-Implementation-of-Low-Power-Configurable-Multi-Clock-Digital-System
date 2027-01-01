//this module for DFT insertion
module mux2x1(
    input    IN0,
    input    IN1,
    input    SEL,

    output   OUT
);

assign OUT = SEL? IN1 : IN0;

endmodule
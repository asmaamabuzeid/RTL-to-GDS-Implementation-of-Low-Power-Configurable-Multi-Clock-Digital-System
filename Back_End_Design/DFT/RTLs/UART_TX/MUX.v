module MUX(

input [1:0] mux_sel_MUX,
input       par_bit_MUX,
input       ser_data_MUX,

output reg  TX_OUT_MUX

);

always @(*)
begin
    case(mux_sel_MUX)
        2'b00: TX_OUT_MUX = 1'b0;           // Start bit
        2'b01: TX_OUT_MUX = ser_data_MUX;   // Data bits
        2'b10: TX_OUT_MUX = par_bit_MUX;    // Parity bit
        2'b11: TX_OUT_MUX = 1'b1;           // Stop bit or idle
    endcase
end

endmodule

module Parity_Calc #(
    parameter Data_Width = 8
)(

input      [Data_Width-1:0] P_DATA_PAR,
input                       PAR_TYP_PAR,
input                       Data_Valid_PAR,     
input                       Busy_PAR,           
input                       parity_enable_PAR,  
input                       CLK_PAR,
input                       RST_PAR,

output reg                  par_bit_PAR
);

reg [Data_Width-1:0] data_reg;

always @(posedge CLK_PAR or negedge RST_PAR)
 begin
    if(!RST_PAR)
      begin
        data_reg    <= 8'b0;
        par_bit_PAR <= 1'b0;
      end
    else 
      begin
        // Store Data
         if(Data_Valid_PAR && !Busy_PAR)
             data_reg <= P_DATA_PAR ;
             
         // Selecting parity bit    
        else if(parity_enable_PAR)
           begin
              if(PAR_TYP_PAR)
                 par_bit_PAR <= ~(^data_reg);
              else
                 par_bit_PAR <= ^data_reg;
            end
        end
 end
endmodule

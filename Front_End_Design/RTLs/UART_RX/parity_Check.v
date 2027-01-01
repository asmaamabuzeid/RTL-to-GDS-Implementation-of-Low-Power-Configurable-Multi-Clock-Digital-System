module parity_Check#(
    parameter Data_Width = 8
)(
    input                       PAR_TYP_PAR,
    input                       par_chk_en_PAR,
    input                       sampled_bit_PAR,
    input      [Data_Width-1:0] P_DATA_PAR, 

    output reg                  par_err_PAR

);

// internal signal
reg expec_par_bit_PAR;

// Calculated the parity bit
always @(*)
    begin
       if(PAR_TYP_PAR)
          expec_par_bit_PAR = ~(^P_DATA_PAR);

       else
          expec_par_bit_PAR = ^P_DATA_PAR;
    end

// Check parity error logic
always @(*) 
begin
    if(par_chk_en_PAR)
        begin
            // check parity error 
            if(expec_par_bit_PAR == sampled_bit_PAR)   
               par_err_PAR = 0;

            else
              par_err_PAR = 1;
        end
        
    else 
       par_err_PAR = 0;
end
endmodule

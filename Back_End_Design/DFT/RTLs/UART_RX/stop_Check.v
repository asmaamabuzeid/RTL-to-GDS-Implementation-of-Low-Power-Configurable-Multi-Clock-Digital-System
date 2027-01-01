module stop_Check( 
    input      stp_chk_en_STOPC,
    input      sampled_bit_STOPC,
    input      CLK_STOPC,
    input      RST_STOPC,

    output reg stp_err_STOPC
);

always @(posedge CLK_STOPC or negedge RST_STOPC)  
begin
    if(!RST_STOPC)
      stp_err_STOPC <= 0;

    // Check stop bit error logic
    else if(stp_chk_en_STOPC)
      begin
         if(sampled_bit_STOPC == 0)
           stp_err_STOPC <= 1;
         else
            stp_err_STOPC <= 0;
      end
      else 
        stp_err_STOPC <= 0;
end
endmodule



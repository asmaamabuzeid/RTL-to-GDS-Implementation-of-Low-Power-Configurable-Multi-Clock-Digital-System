module strt_Check(
    input      strt_chk_en_STARTC,
    input      sampled_bit_STARTC,
    input      CLK_STARTC,
    input      RST_STARTC,

    output reg strt_glitch_STARTC
);

always @(posedge CLK_STARTC or negedge RST_STARTC) 
begin
  if(!RST_STARTC)
    strt_glitch_STARTC <= 0;

  // Check start bit error logic
  else if(strt_chk_en_STARTC)
    begin
        if(sampled_bit_STARTC == 0)
          strt_glitch_STARTC <= 0;

        else 
          strt_glitch_STARTC <= 1;
    end
end

endmodule
module CLK_GATE(
    input CLK_EN,         //Clock Enable
    input CLK,            //System Clock

    output  GATED_CLK     //Gated Clock signal
);


reg     Latch_Out ;

//latch (Level Sensitive Device)
always @(CLK or CLK_EN)
 begin
  if(!CLK)      // active low
   begin
    Latch_Out <= CLK_EN ;
   end
 end
 
// ANDING
assign  GATED_CLK = CLK && Latch_Out ;
/*

TLATNCAX12M U0_TLATNCAX12M (
    .E      (CLK_EN)  ,
    .CK     (CLK)  ,
    .ECK    (GATED_CLK)
);
*/
endmodule 

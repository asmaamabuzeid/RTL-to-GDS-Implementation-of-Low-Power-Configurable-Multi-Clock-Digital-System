module Clk_Div #(
   parameter Div_Ratio = 8

)(
    input  wire                 i_ref_clk,    // Refrence Clock signal
    input  wire                 i_rst_n,      // Active Low Async Reset
    input  wire                 i_clk_en,     // Clock divider enable
    input  wire [Div_Ratio-1:0] i_div_ratio,  // Division ratio

    output wire                 o_div_clk     // Divided clock
); 

reg [Div_Ratio-1:0] counter;
reg                 flag   ;

wire [Div_Ratio-1:0] half;

// Dividing div_ratio by 2
assign half = i_div_ratio >>1;

wire odd;
// Detecting if the division ratio odd or even
assign odd = i_div_ratio[0];

reg div_clk ;

wire clock_sel;

assign clock_sel = ((i_clk_en) && (i_div_ratio == 1)) || ((i_clk_en) && (i_div_ratio == 0));

// Bypassing the refrence clock if division ratio 0 or 1 else the div_clk
assign o_div_clk = clock_sel ? i_ref_clk : div_clk ;

wire clk_div_en;
// Division enable condition
assign clk_div_en = i_clk_en && (i_div_ratio != 0) && (i_div_ratio != 1);


// Clock toggling logic
always@(posedge i_ref_clk or negedge i_rst_n)
begin
    if(!i_rst_n)
    begin
      counter   <= 0;
      flag      <= 0;
      div_clk   <= 0;
    end
   
    else if (clk_div_en)
    begin
      //Even Condition
      if((counter == half-1) && (!odd))  
      begin
        div_clk <= ~div_clk;
        counter <= 0;
      end

      //Odd Condition
       else if(odd && ((counter == (half - 1) && flag) || (counter == half && !flag))) 
       begin
          div_clk <= ~div_clk;
          flag <= ~flag;
          counter <= 0;
       end

       else 
       begin
        counter <= counter + 1 ;
       end
      end
      else 
      begin
        counter   <= 0;
        flag      <= 0;
        div_clk   <= 0;
      end  
        
end

endmodule

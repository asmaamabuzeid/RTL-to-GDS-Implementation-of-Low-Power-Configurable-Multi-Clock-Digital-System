module edge_bit_counter #(
    parameter Data_Width     = 8,
              Prescale_width = 6,
              cnt_bits_width = $clog2(Data_Width)
)(

    input                           enable_EBC   ,
    input                           RST__EBC     ,
    input                           CLK__EBC     ,
    input      [Prescale_width-1:0] Prescale_EBC ,   
    input                           parity_en_EBC,  

    output reg [cnt_bits_width:0]   bit_cnt_EBC  ,
    output reg [Prescale_width-1:0] edge_cnt_EBC
);

// Edge counter logic
always @(posedge CLK__EBC or negedge RST__EBC)
 begin
    if(!RST__EBC)
      begin
        edge_cnt_EBC <= 0;
      end

   else if (enable_EBC) 
       begin

        if(edge_cnt_EBC == Prescale_EBC-1)
          begin
             edge_cnt_EBC <= 0;
          end

        else
           edge_cnt_EBC <= edge_cnt_EBC + 1'b1 ;
       end

    else 
      begin
         edge_cnt_EBC <= 0;
      end
 end  


// Bit counter logic
always @(posedge CLK__EBC or negedge RST__EBC)
 begin
    if(!RST__EBC)
      begin
        bit_cnt_EBC <= 0;
      end

   else if (enable_EBC && edge_cnt_EBC == Prescale_EBC-1) 
       begin

       if(parity_en_EBC)
       begin
         if(bit_cnt_EBC == Data_Width+2)
           bit_cnt_EBC <= 0;

         else
         bit_cnt_EBC <= bit_cnt_EBC + 1;
       end

       else
       begin
         if(bit_cnt_EBC == Data_Width+1)
            bit_cnt_EBC <= 0;

         else
          bit_cnt_EBC <= bit_cnt_EBC + 1;
       end
 end

   else if(!enable_EBC)
        bit_cnt_EBC <= 0;
   
 end  
 

endmodule


module deserializer#(
    parameter Data_Width     = 8,
              Prescale_width = 6,
              cnt_bits_width = $clog2(Data_Width)
)(
    input                           sampled_bit_deser,
    input                           deser_en_deser   ,
    input                           RST__deser       ,
    input                           CLK__deser       ,
    input      [cnt_bits_width:0]   bit_cnt_deser    ,  
    input      [Prescale_width-1:0] edge_cnt_deser   ,
    input      [Prescale_width-1:0] Prescale_deser   ,
   
    output reg [Data_Width-1:0]     P_DATA_deser
);

// internal register 
reg [Data_Width-1:0] store_data ;

always @(posedge CLK__deser or negedge RST__deser)
begin

    if(!RST__deser)
       begin
          store_data   <= 0;
          P_DATA_deser <= 0;
       end
     
   // Deserializing logic
    else if(deser_en_deser && edge_cnt_deser == Prescale_deser - 1)
        begin
        
         // shifting bits in the store register
         if(bit_cnt_deser > 0 && bit_cnt_deser <= Data_Width)
            store_data[bit_cnt_deser-1] <= sampled_bit_deser ;

         // Output the parallel data
         if(bit_cnt_deser == Data_Width )
                 P_DATA_deser <= {sampled_bit_deser, store_data[Data_Width-2:0]};

        end

end
endmodule
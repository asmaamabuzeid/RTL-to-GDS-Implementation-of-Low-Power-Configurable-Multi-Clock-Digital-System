module data_sampling #(
    parameter Prescale_width = 6
)(
    input                      RX_IN_DS,
    input                      dat_samp_en_DS,
    input [Prescale_width-1:0] edge_cnt_DS,
    input [Prescale_width-1:0] Prescale_DS,
    input                      RST_DS,
    input                      CLK_DS,

    output                     sampled_bit_DS
);

// internal signals 
wire [Prescale_width-1:0] mid_DS;
reg sample_1 ,sample_2, sample_3;

// detecting the middle sample 
assign mid_DS = Prescale_DS >> 1 ;

// Making decision of the sampled bit
assign sampled_bit_DS = (sample_1 & sample_2) | (sample_2 & sample_3) | (sample_1 & sample_3);

// always block to take the samples
always @(posedge CLK_DS or negedge RST_DS) 
begin
    if(!RST_DS)
    begin
       sample_1 <= 0;
       sample_2 <= 0;
       sample_3 <= 0;
    end

    else if(dat_samp_en_DS)
    begin 
        // sample_1
        if (edge_cnt_DS == mid_DS-1)
            sample_1 <= RX_IN_DS ;

        // sample_2 
        else if (edge_cnt_DS == mid_DS)
            sample_2 <= RX_IN_DS ;

        // sample_3  
        else if (edge_cnt_DS == mid_DS+1)
             sample_3 <= RX_IN_DS ;

    end
end
endmodule
module FSM_RX #(
    parameter Prescale_width = 6,
              Data_Width     = 8,
              cnt_bits_width = $clog2(Data_Width)
)( 
    input                             RX_IN_FSM,
    input                             PAR_EN_FSM,
    input                             par_err_FSM,
    input                             strt_glitch_FSM,
    input                             stp_err_FSM,
    input        [cnt_bits_width:0]   bit_cnt_FSM,
    input        [Prescale_width-1:0] edge_cnt_FSM,
    input                             RST_FSM,
    input                             CLK_FSM,
    input        [Prescale_width-1:0] Prescale_FSM, 
    
    output reg         par_chk_en_FSM,
    output reg         strt_chk_en_FSM,
    output reg         stp_chk_en_FSM,
    output reg         data_valid_FSM,
    output reg         deser_en_FSM,
    output reg         enable_FSM,
    output reg         dat_samp_en_FSM,
    output reg         Parity_Error_FSM,
    output reg         Stop_Error_FSM
);

//FSM states
localparam IDLE   = 3'd0;
localparam START  = 3'd1;
localparam DATA   = 3'd2;
localparam PARITY = 3'd3;
localparam STOP   = 3'd4;

reg [2:0] current_state ,next_state;
reg data_valid_reg;

// state transition block  
always @(posedge CLK_FSM or negedge RST_FSM) 
begin
    if(!RST_FSM)
       current_state <= IDLE;
    else 
       current_state <= next_state;
end

//parity error and stop error flags logic
always @(posedge CLK_FSM or negedge RST_FSM)
begin
    if (!RST_FSM)
    begin
        Parity_Error_FSM <= 1'b0;
        Stop_Error_FSM   <= 1'b0;
    end
    else 
    begin
        if (current_state == START && edge_cnt_FSM == (Prescale_FSM - 1))
        begin
            Parity_Error_FSM <= 1'b0;
            Stop_Error_FSM   <= 1'b0;
        end
        
        else if (current_state == PARITY && edge_cnt_FSM == (Prescale_FSM - 1))
            Parity_Error_FSM <= par_err_FSM;

        else if (current_state == STOP && edge_cnt_FSM == (Prescale_FSM - 1))
            Stop_Error_FSM <= stp_err_FSM;  
    end
end

// Registering data valid flag
always @(posedge CLK_FSM or negedge RST_FSM)
begin
    if(!RST_FSM)
        data_valid_FSM <= 1'b0;
    else
        data_valid_FSM <= data_valid_reg;
end

//Next State Logic & Output Logic
always @(*)
begin
      // Default values
      next_state = current_state;
      par_chk_en_FSM  = 0;
      strt_chk_en_FSM = 0;
      stp_chk_en_FSM  = 0;
      data_valid_reg  = 0;
      deser_en_FSM    = 0;
      enable_FSM      = 0;
      dat_samp_en_FSM = 0;

      case (current_state)
        IDLE:
        begin
            enable_FSM = 0;
            if(RX_IN_FSM == 0)
            begin
               next_state = START;
             end
            else
            begin
               next_state = IDLE;
            end
        end
        
        START:
        begin
             enable_FSM      = 1;
             dat_samp_en_FSM = 1;
        
        // Enable start check at half of the recieved bit
        if(edge_cnt_FSM >= ((Prescale_FSM>>1)))
        begin
            strt_chk_en_FSM = 1;
        end
        else
            strt_chk_en_FSM = 0;

        // check if glitches occur at the first recieved bit at the end of it's edge
        if(bit_cnt_FSM == 0 && (edge_cnt_FSM == (Prescale_FSM - 1)))
          begin
            // check if glitches occur 
            if(strt_glitch_FSM)
              next_state = IDLE;
            else 
              next_state = DATA;
          end
        else
           next_state = START;
        end

        DATA:
        begin
             enable_FSM      = 1;
             deser_en_FSM    = 1;
             dat_samp_en_FSM = 1;

         // check if the data all finished recieved    
         if(bit_cnt_FSM == 8 && edge_cnt_FSM == (Prescale_FSM-1))
           begin
            // Check if the parity enable as the next state depend on it
              if(PAR_EN_FSM)
               next_state = PARITY;
              else
               next_state = STOP;
           end
        else
           next_state = DATA;
        end
        
        PARITY:
        begin 
             enable_FSM      = 1;
             dat_samp_en_FSM = 1;
             
        // Enabling parity check
        if(edge_cnt_FSM >= ((Prescale_FSM>>1)))
        begin
            par_chk_en_FSM  = 1;
        end
        else
            par_chk_en_FSM  = 0;
        
         if(bit_cnt_FSM == 9 && (edge_cnt_FSM == Prescale_FSM-1))
           next_state = STOP;
        else 
            next_state = PARITY;
        end
       
        STOP:
        begin
             enable_FSM      = 1;
             dat_samp_en_FSM = 1;

            // Enabling stop check
            if(edge_cnt_FSM >= (Prescale_FSM >> 1))
                 stp_chk_en_FSM = 1;
            else
                 stp_chk_en_FSM = 0;

            if(PAR_EN_FSM)
            begin
                // check if i have parity in the frame
                if(bit_cnt_FSM == 10 && edge_cnt_FSM == (Prescale_FSM - 1))
                begin
                    // Data valid logic
                    if(!Parity_Error_FSM && !stp_err_FSM)
                        data_valid_reg = 1;
                    else 
                        data_valid_reg = 0;

                    // check if back to back frames
                    if(RX_IN_FSM == 0) 
                        next_state = START; 
                    else
                        next_state = IDLE;
                end
                else 
                   next_state = STOP;
            end
           
           else
           begin
                // check if i have no parity in the frame
                if(bit_cnt_FSM == 9 && edge_cnt_FSM == (Prescale_FSM - 1))
                begin
                    // Data valid logic
                    if(!stp_err_FSM)
                        data_valid_reg = 1;
                    else
                        data_valid_reg = 0;
                    
                    // check if back to back frames
                    if(RX_IN_FSM == 0) 
                       next_state = START; 
                    else
                       next_state = IDLE;
                end
                else 
                   next_state = STOP;
           end
        end
      endcase
end
endmodule











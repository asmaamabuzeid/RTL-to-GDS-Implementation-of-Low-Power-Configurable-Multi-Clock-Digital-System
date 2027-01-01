module UART_TOP #(
    parameter Data_Width     = 8 ,
              Prescale_width = 6
)( 
    // TX inputs
    input                     CLK_TX,             // Domain 2 CLK (UART_TX CLK)
    input [Data_Width-1:0]    TX_IN_P,            // Input data byte
    input                     TX_IN_V,            // Input data valid signal

    // RX inputs
    input                      CLK_RX,            // Domain 2 CLK (UART_RX CLK)
    input                      RX_IN_S,           // Serial Data In
    input [Prescale_width-1:0] Prescale,          // Oversampling Prescale

    // Common inputs
    input                      RST,               // domain 2 Active low reset
    input                      TX_parity_enable,  // parity Enable
    input                      TX_parity_type,    // Parity type

    //TX outputs
    output                     TX_OUT_S,          // Serial data out
    output                     TX_Busy,           // Busy flag (High during transmission)

    // RX outputs
    output [Data_Width-1:0]    RX_OUT_P,          // Data byte valid signal
    output                     RX_parity_error,   // Frame parity error
    output                     RX_OUT_V,          // Frame data byte
    output                     RX_Stop_Error      // Frame stop error

);

UART_TX_TOP #(
    .Data_Width(Data_Width)
)UART_TX(

    .CLK(CLK_TX),
    .RST(RST),

    .P_DATA(TX_IN_P),
    .DATA_VALID(TX_IN_V),
    .PAR_EN(TX_parity_enable),
    .PAR_TYP(TX_parity_type),

    .TX_OUT(TX_OUT_S),
    .Busy(TX_Busy)

);

UART_RX_TOP #(
    .Data_Width(Data_Width),
    .Prescale_width(Prescale_width)

)UART_RX(

    .CLK(CLK_RX),
    .RST(RST),

    .RX_IN(RX_IN_S),
    .Prescale(Prescale),
    .PAR_EN(TX_parity_enable),
    .PAR_TYP(TX_parity_type),

    .P_DATA(RX_OUT_P),
    .Parity_Error(RX_parity_error),
    .Stop_Error(RX_Stop_Error),
    .data_valid(RX_OUT_V)

);

endmodule

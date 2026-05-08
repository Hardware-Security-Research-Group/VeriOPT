module TopModule(
    input clk,           // Added clock signal
    input rst_n,         // Added active-low reset signal
    input d,
    input done_counting,
    input ack,
    input [9:0] state,   // Retained for input state representation
    output B3_next,
    output S_next,
    output S1_next,
    output Count_next,
    output Wait_next,
    output done,
    output counting,
    output shift_ena
);

    // Step 2: State Register Declaration
    reg [9:0] current_state;
    reg [9:0] next_state;

    // State Encoding (One-Hot)
    localparam S     = 10'b0000000001;
    localparam S1    = 10'b0000000010;
    localparam S11   = 10'b0000000100;
    localparam S110  = 10'b0000001000;
    localparam B0    = 10'b0000010000;
    localparam B1    = 10'b0000100000;
    localparam B2    = 10'b0001000000;
    localparam B3    = 10'b0010000000;
    localparam Count = 10'b0100000000;
    localparam Wait  = 10'b1000000000;
    
    // Step 3: State Transition Logic
    always @(*) begin
        case (current_state)
            S: begin
                if (d)
                    next_state = S1;
                else
                    next_state = S;
            end
            S1: begin
                if (d)
                    next_state = S11;
                else
                    next_state = S;
            end
            S11: begin
                if (d)
                    next_state = S11;
                else
                    next_state = S110;
            end
            S110: begin
                if (d)
                    next_state = B0;
                else
                    next_state = S;
            end
            B0: begin
                next_state = B1;
            end
            B1: begin
                next_state = B2;
            end
            B2: begin
                next_state = B3;
            end
            B3: begin
                next_state = Count;
            end
            Count: begin
                if (done_counting)
                    next_state = Wait;
                else
                    next_state = Count;
            end
            Wait: begin
                if (ack)
                    next_state = S;
                else
                    next_state = Wait;
            end
            default: begin
                next_state = S; // Default to initial state on reset
            end
        endcase
    end

    // Step 4: Output Logic
    assign shift_ena = (current_state == B0) || (current_state == B1) || (current_state == B2) || (current_state == B3);
    assign counting  = (current_state == Count);
    assign done      = (current_state == Wait);

    // Step 5: Next State Output Signals
    assign B3_next   = (next_state == B3);
    assign S_next    = (next_state == S);
    assign S1_next   = (next_state == S1);
    assign Count_next = (next_state == Count);
    assign Wait_next = (next_state == Wait);

    // Step 6: State Update
    // Fix: Use appropriate clock and reset signals
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= S; // Reset state
        else
            current_state <= next_state;
    end

endmodule
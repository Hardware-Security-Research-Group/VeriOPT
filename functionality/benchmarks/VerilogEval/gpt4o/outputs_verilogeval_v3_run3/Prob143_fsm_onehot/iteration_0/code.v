module TopModule(
    input in,
    input [9:0] state,
    output reg [9:0] next_state,
    output reg out1,
    output reg out2
);

    // Step 2: Define state parameters for readability
    parameter S0 = 10'b0000000001;
    parameter S1 = 10'b0000000010;
    parameter S2 = 10'b0000000100;
    parameter S3 = 10'b0000001000;
    parameter S4 = 10'b0000010000;
    parameter S5 = 10'b0000100000;
    parameter S6 = 10'b0001000000;
    parameter S7 = 10'b0010000000;
    parameter S8 = 10'b0100000000;
    parameter S9 = 10'b1000000000;

    // Step 3 & 4: Implement state transition and output logic
    always @(*) begin
        // Initialize outputs to zero
        next_state = 10'b0;
        out1 = 0;
        out2 = 0;

        // Check current state and input to determine next state and outputs
        if (state[0]) begin // S0
            if (in) next_state = S1; 
            else next_state = S0;
        end
        if (state[1]) begin // S1
            if (in) next_state = S2; 
            else next_state = S0;
        end
        if (state[2]) begin // S2
            if (in) next_state = S3; 
            else next_state = S0;
        end
        if (state[3]) begin // S3
            if (in) next_state = S4; 
            else next_state = S0;
        end
        if (state[4]) begin // S4
            if (in) next_state = S5; 
            else next_state = S0;
        end
        if (state[5]) begin // S5
            if (in) next_state = S6; 
            else next_state = S8;
        end
        if (state[6]) begin // S6
            if (in) next_state = S7; 
            else next_state = S9;
        end
        if (state[7]) begin // S7
            if (in) next_state = S7; 
            else next_state = S0;
            out2 = 1; // Set out2 for S7 state
        end
        if (state[8]) begin // S8
            if (in) next_state = S1; 
            else next_state = S0;
            out1 = 1; // Set out1 for S8 state
        end
        if (state[9]) begin // S9
            if (in) next_state = S1; 
            else next_state = S0;
            out1 = 1; // Set out1 for S9 state
            out2 = 1; // Set out2 for S9 state
        end
    end

endmodule
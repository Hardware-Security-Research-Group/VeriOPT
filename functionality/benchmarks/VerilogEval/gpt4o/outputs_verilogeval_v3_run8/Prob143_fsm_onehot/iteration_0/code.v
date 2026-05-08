module TopModule (
    input wire in,
    input wire [9:0] state,
    output reg [9:0] next_state,
    output reg out1,
    output reg out2
);

    // Parameters for one-hot encoded states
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

    // Combinational logic block for state transitions and output logic
    always @(*) begin
        // Default values
        next_state = 10'b0;
        out1 = 0;
        out2 = 0;

        // State S0
        if (state[0]) begin
            if (in)
                next_state = S1;
            else
                next_state = S0;
        end

        // State S1
        if (state[1]) begin
            if (in)
                next_state = S2;
            else
                next_state = S0;
        end

        // State S2
        if (state[2]) begin
            if (in)
                next_state = S3;
            else
                next_state = S0;
        end

        // State S3
        if (state[3]) begin
            if (in)
                next_state = S4;
            else
                next_state = S0;
        end

        // State S4
        if (state[4]) begin
            if (in)
                next_state = S5;
            else
                next_state = S0;
        end

        // State S5
        if (state[5]) begin
            if (in)
                next_state = S6;
            else
                next_state = S8;
        end

        // State S6
        if (state[6]) begin
            if (in)
                next_state = S7;
            else
                next_state = S9;
        end

        // State S7
        if (state[7]) begin
            if (in)
                next_state = S7;
            else
                next_state = S0;
            // Output for state S7
            out2 = 1;
        end

        // State S8
        if (state[8]) begin
            if (in)
                next_state = S1;
            else
                next_state = S0;
            // Output for state S8
            out1 = 1;
        end

        // State S9
        if (state[9]) begin
            if (in)
                next_state = S1;
            else
                next_state = S0;
            // Output for state S9
            out1 = 1;
            out2 = 1;
        end
    end

endmodule
module TopModule (
    input clk,  // Clock input
    input j,    // J input
    input k,    // K input
    output reg Q // Output Q
);

    // Internal Register Declaration
    // Register Q is already declared as an output reg to store the current state

    // Behavioral Logic Implementation
    always @(posedge clk) begin
        // Implementing the JK flip-flop behavior
        if (j == 0 && k == 0) begin
            // Maintain the current state (Q remains Qold)
            Q <= Q;
        end
        else if (j == 0 && k == 1) begin
            // Reset the output (Q becomes 0)
            Q <= 0;
        end
        else if (j == 1 && k == 0) begin
            // Set the output (Q becomes 1)
            Q <= 1;
        end
        else if (j == 1 && k == 1) begin
            // Toggle the output (Q becomes ~Qold)
            Q <= ~Q;
        end
    end

endmodule
module TopModule (
    input clk,  // Clock signal
    input d,    // Data input
    output reg q // Output
);

    // Fix: Declare separate registers for capturing data on each clock edge
    reg q_pos; // Register to store data on positive edge of clk
    reg q_neg; // Register to store data on negative edge of clk

    // Fix: Capture data on the positive edge of the clock
    always @(posedge clk) begin
        q_pos <= d; // Store the input 'd' into q_pos on the positive edge of clk
    end

    // Fix: Capture data on the negative edge of the clock
    always @(negedge clk) begin
        q_neg <= d; // Store the input 'd' into q_neg on the negative edge of clk
    end

    // Fix: Update the output logic to use the captured values from both edges
    always @(posedge clk or negedge clk) begin
        if (clk) 
            q <= q_pos; // Assign q_pos to q on the positive edge of clk
        else 
            q <= q_neg; // Assign q_neg to q on the negative edge of clk
    end

endmodule
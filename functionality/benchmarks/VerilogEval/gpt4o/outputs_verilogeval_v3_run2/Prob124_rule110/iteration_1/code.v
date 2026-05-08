module TopModule (
    input wire clk,             // Clock signal
    input wire load,            // Load signal
    input wire [511:0] data,    // Input data
    output reg [511:0] q        // Output state of the cellular automaton
);

    // Register to store the current state of the automaton
    reg [511:0] q_reg;

    // Register to compute the next state of the automaton
    reg [511:0] next_q;

    // Always block to handle loading new data or updating to the next state
    always @(posedge clk) begin
        // If load is high, load the input data into q_reg
        if (load) begin
            q_reg <= data;
        end else begin
            // Otherwise, update q_reg with the next state
            q_reg <= next_q;
        end
    end

    // Always block to compute the next state based on Rule 110
    always @(*) begin
        integer i;
        // Iterate over each cell to determine the next state
        for (i = 0; i < 512; i = i + 1) begin
            // Determine neighbors, consider boundaries as 0
            // Fix: Declare temporary wires inside the loop for each iteration
            wire left, center, right;

            // Fix: Assign left, center, right correctly for boundary handling
            assign left = (i == 511) ? 1'b0 : q_reg[i+1];
            assign center = q_reg[i];
            assign right = (i == 0) ? 1'b0 : q_reg[i-1];

            // Apply Rule 110 to determine the next state
            case ({left, center, right})
                3'b111: next_q[i] = 1'b0;
                3'b110: next_q[i] = 1'b1;
                3'b101: next_q[i] = 1'b1;
                3'b100: next_q[i] = 1'b0;
                3'b011: next_q[i] = 1'b1;
                3'b010: next_q[i] = 1'b1;
                3'b001: next_q[i] = 1'b1;
                3'b000: next_q[i] = 1'b0;
                default: next_q[i] = 1'b0;
            endcase
        end
    end

    // Assign the current state register to the output
    always @(*) begin
        q = q_reg;
    end

endmodule
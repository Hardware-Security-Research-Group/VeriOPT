module TopModule (
    input clk,
    input x,
    input [2:0] y,  // `y` is not used in the logic, but included as per specification
    output reg Y0,
    output reg z
);

    // State Encoding
    parameter S000 = 3'b000;
    parameter S001 = 3'b001;
    parameter S010 = 3'b010;
    parameter S011 = 3'b011;
    parameter S100 = 3'b100;

    // State Register Declaration
    reg [2:0] current_state, next_state;

    // Fix: Initialize the state to a known value
    initial begin
        current_state = S000; // Ensure initial state is set properly
    end

    // Sequential Logic for State Transition
    always @(posedge clk) begin
        current_state <= next_state; // Ensure state transition occurs on clock edge
    end

    // Combinatorial Logic for Next State Logic
    always @(*) begin
        case (current_state)
            S000: begin
                if (x == 1'b0)
                    next_state = S000;
                else
                    next_state = S001;
            end
            S001: begin
                if (x == 1'b0)
                    next_state = S001;
                else
                    next_state = S100;
            end
            S010: begin
                if (x == 1'b0)
                    next_state = S010;
                else
                    next_state = S001;
            end
            S011: begin
                if (x == 1'b0)
                    next_state = S001;
                else
                    next_state = S010;
            end
            S100: begin
                if (x == 1'b0)
                    next_state = S011;
                else
                    next_state = S100;
            end
            default: begin
                next_state = S000; // Handle undefined states
            end
        endcase
    end

    // Output Logic for z
    always @(*) begin
        case (current_state)
            S000, S001, S010: z = 1'b0;
            S011, S100: z = 1'b1;
            default: z = 1'b0; // Default case for safety
        endcase
    end

    // Output Y0 Logic
    always @(*) begin
        Y0 = next_state[0]; // Ensure Y0 is derived from next_state[0]
    end

endmodule
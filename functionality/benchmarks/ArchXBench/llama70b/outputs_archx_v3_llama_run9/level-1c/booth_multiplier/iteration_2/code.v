// Step 1: Module Declaration and Parameter Definition
module booth_multiplier #(
    parameter N = 8
) (
    input clk,
    input rst,
    input start,
    input signed [N-1:0] A,
    input signed [N-1:0] B,
    output reg signed [2*N-1:0] product,
    output reg ready
);

// Step 2: Internal Register and Signal Declaration
reg [2*N:0] accumulator; // extended accumulator
reg signed [2*N-1:0] multiplicand; // copy of input A with sign extension
reg signed [N-1:0] multiplier; // copy of input B
reg [$clog2(N+1)-1:0] counter; // iteration counter
reg [1:0] state; // FSM state register
reg signed [2*N-1:0] output_reg; // Separate register to store the output

// Step 3: FSM State Machine Implementation
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset all internal registers and output signals
        state <= 2'b00;
        ready <= 1'b0;
        product <= 0;
        accumulator <= 0;
        multiplicand <= 0;
        multiplier <= 0;
        counter <= 0;
        output_reg <= 0;
    end else begin
        case (state)
            2'b00: begin // IDLE state
                // Wait for start signal, load operands, and initialize internal registers
                if (start) begin
                    // Fix: Sign extension of multiplicand
                    multiplicand <= {{N{A[N-1]}}, A}; // Sign extension of multiplicand
                    multiplier <= B;
                    accumulator <= 0;
                    counter <= 0;
                    state <= 2'b01;
                end
            end
            2'b01: begin // MULTIPLY state
                // Perform Booth multiplication
                if (counter < N) begin
                    // Fix: Simplified Booth encoding logic
                    // Perform add, subtract, or no operation based on Booth encoding
                    reg [1:0] booth_encoding;
                    if (counter == N-1) begin
                        booth_encoding <= 2'b00; // No operation for last iteration
                    end else begin
                        booth_encoding <= {multiplier[N-1], multiplier[N-2]};
                    end
                    case (booth_encoding)
                        2'b00: begin
                            // No operation (shift only)
                            accumulator <= {accumulator[2*N-1], accumulator[2*N-1:1]};
                        end
                        2'b01: begin
                            // Add multiplicand
                            accumulator <= {accumulator[2*N-1], accumulator[2*N-1:1]} + multiplicand;
                        end
                        2'b10: begin
                            // Subtract multiplicand
                            accumulator <= {accumulator[2*N-1], accumulator[2*N-1:1]} - multiplicand;
                        end
                        2'b11: begin
                            // No operation (shift only)
                            accumulator <= {accumulator[2*N-1], accumulator[2*N-1:1]};
                        end
                    endcase
                    // Update multiplier and counter
                    multiplier <= {multiplier[N-2:0], 1'b0};
                    counter <= counter + 1;
                end else begin
                    // Fix: Output generation from separate register
                    output_reg <= accumulator[2*N-1:0]; // Store output in separate register
                    product <= output_reg; // Output from separate register
                    ready <= 1'b1; // Assert ready signal
                    state <= 2'b10;
                end
            end
            2'b10: begin // DONE state
                // Fix: Ready signal reset
                if (ready) begin
                    ready <= 1'b0; // Reset ready signal
                    state <= 2'b00; // Return to IDLE state
                end
            end
        endcase
    end
end

endmodule
// Step 1: Define the module and its ports
module TopModule(
    input in,
    input [3:0] state,
    output reg [3:0] next_state, // Fix: Changed from wire to reg to allow procedural assignment
    output reg out // Fix: Changed from wire to reg to allow procedural assignment
);

// Step 2: Define the state encoding
// A=4'b0001, B=4'b0010, C=4'b0100, D=4'b1000

// Step 3 and 4: Derive the state transition and output logic
always @(*) begin
    // Step 3: Implement the state transition logic
    // Step 4: Implement the output logic
    case(state)
        4'b0001: // State A
            if (~in) begin
                next_state = 4'b0001; // next_state = A if in=0
                out = 1'b0; // out = 0
            end
            else begin
                next_state = 4'b0010; // next_state = B if in=1
                out = 1'b0; // out = 0
            end
        4'b0010: // State B
            if (~in) begin
                next_state = 4'b0100; // next_state = C if in=0
                out = 1'b0; // out = 0
            end
            else begin
                next_state = 4'b0010; // next_state = B if in=1
                out = 1'b0; // out = 0
            end
        4'b0100: // State C
            if (~in) begin
                next_state = 4'b0001; // next_state = A if in=0
                out = 1'b0; // out = 0
            end
            else begin
                next_state = 4'b1000; // next_state = D if in=1
                out = 1'b0; // out = 0
            end
        4'b1000: // State D
            if (~in) begin
                next_state = 4'b0100; // next_state = C if in=0
                out = 1'b1; // out = 1
            end
            else begin
                next_state = 4'b0010; // next_state = B if in=1
                out = 1'b1; // out = 1
            end
        default: begin
            next_state = 4'b0001; // Default state
            out = 1'b0; // Default output
        end
    endcase
end

endmodule
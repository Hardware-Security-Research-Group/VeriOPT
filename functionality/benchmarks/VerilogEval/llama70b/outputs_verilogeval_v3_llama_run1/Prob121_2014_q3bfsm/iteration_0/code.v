module TopModule(
    input  clk,
    input  reset,
    input  x,
    output reg z
);

// Step 1: Define the states and their encoding
reg [2:0] y;

// Step 2: Implement the state transition logic
always @(posedge clk) begin
    // Step 5: Implement the synchronous reset
    if (reset) begin
        // Reset the state to 000
        y <= 3'd0;
    end else begin
        // Step 3: Implement the state transition logic
        case (y)
            3'd0: begin
                // Next state y[2:0] x=0, Next state y[2:0] x=1
                if (~x) begin
                    y <= 3'd0;
                end else begin
                    y <= 3'd1;
                end
            end
            3'd1: begin
                // Next state y[2:0] x=0, Next state y[2:0] x=1
                if (~x) begin
                    y <= 3'd1;
                end else begin
                    y <= 3'd4;
                end
            end
            3'd2: begin
                // Next state y[2:0] x=0, Next state y[2:0] x=1
                if (~x) begin
                    y <= 3'd2;
                end else begin
                    y <= 3'd1;
                end
            end
            3'd3: begin
                // Next state y[2:0] x=0, Next state y[2:0] x=1
                if (~x) begin
                    y <= 3'd1;
                end else begin
                    y <= 3'd2;
                end
            end
            3'd4: begin
                // Next state y[2:0] x=0, Next state y[2:0] x=1
                if (~x) begin
                    y <= 3'd3;
                end else begin
                    y <= 3'd4;
                end
            end
            default: begin
                y <= 3'd0;
            end
        endcase
    end
end

// Step 4: Implement the output logic
always @(*) begin
    case (y)
        3'd0: z = 1'd0;
        3'd1: z = 1'd0;
        3'd2: z = 1'd0;
        3'd3: z = 1'd1;
        3'd4: z = 1'd1;
        default: z = 1'd0;
    endcase
end

// Step 6: Implement the sequential logic
// This is already implemented in the always block above

endmodule
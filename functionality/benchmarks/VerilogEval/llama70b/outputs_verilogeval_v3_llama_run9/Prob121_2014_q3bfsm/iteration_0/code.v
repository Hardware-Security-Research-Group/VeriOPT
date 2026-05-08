module TopModule(
    input  clk,
    input  reset,
    input  x,
    output reg z
);

// Step 2: Define the State Encoding
reg [2:0] y; // 3-bit state register to represent the current state

// Step 3: Implement the State Transition Logic
always @(posedge clk) begin
    // Step 5: Implement the Reset Logic
    if (reset) begin
        // Reset the state register to 000 when reset is high
        y <= 3'b000;
    end else begin
        // Implement the state transition logic based on the state-assigned table
        case (y)
            3'b000: begin
                // Next state y[2:0] x=0, Next state y[2:0] x=1
                if (~x) begin
                    y <= 3'b000;
                end else begin
                    y <= 3'b001;
                end
            end
            3'b001: begin
                // Next state y[2:0] x=0, Next state y[2:0] x=1
                if (~x) begin
                    y <= 3'b001;
                end else begin
                    y <= 3'b100;
                end
            end
            3'b010: begin
                // Next state y[2:0] x=0, Next state y[2:0] x=1
                if (~x) begin
                    y <= 3'b010;
                end else begin
                    y <= 3'b001;
                end
            end
            3'b011: begin
                // Next state y[2:0] x=0, Next state y[2:0] x=1
                if (~x) begin
                    y <= 3'b001;
                end else begin
                    y <= 3'b010;
                end
            end
            3'b100: begin
                // Next state y[2:0] x=0, Next state y[2:0] x=1
                if (~x) begin
                    y <= 3'b011;
                end else begin
                    y <= 3'b100;
                end
            end
            default: begin
                y <= 3'b000;
            end
        endcase
    end
end

// Step 4: Implement the Output Logic
always @(*) begin
    // Determine the output z based on the current state y[2:0]
    case (y)
        3'b000: z <= 1'b0;
        3'b001: z <= 1'b0;
        3'b010: z <= 1'b0;
        3'b011: z <= 1'b1;
        3'b100: z <= 1'b1;
        default: z <= 1'b0;
    endcase
end

endmodule
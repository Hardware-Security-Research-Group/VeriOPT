module TopModule(
    input clk,
    input reset,
    input w,
    output reg z
);

// Step 2: Determine the state encoding
parameter A = 3'b000;
parameter B = 3'b001;
parameter C = 3'b010;
parameter D = 3'b011;
parameter E = 3'b100;
parameter F = 3'b101;

// Step 6: Implement the sequential logic
reg [2:0] current_state;

// Step 1: Define the module and its ports (already done)

// Step 3: Implement the state transition logic
always @(posedge clk or negedge reset) begin
    if (~reset) begin
        // Step 5: Implement the reset logic
        current_state <= A;
    end else begin
        case (current_state)
            A: begin
                if (w == 1'b0) begin
                    current_state <= B;
                end else begin
                    current_state <= A;
                end
            end
            B: begin
                if (w == 1'b0) begin
                    current_state <= C;
                end else begin
                    current_state <= D;
                end
            end
            C: begin
                if (w == 1'b0) begin
                    current_state <= E;
                end else begin
                    current_state <= D;
                end
            end
            D: begin
                if (w == 1'b0) begin
                    current_state <= F;
                end else begin
                    current_state <= A;
                end
            end
            E: begin
                if (w == 1'b1) begin
                    current_state <= D;
                end else begin
                    current_state <= E;
                end
            end
            F: begin
                if (w == 1'b0) begin
                    current_state <= C;
                end else begin
                    current_state <= D;
                end
            end
        endcase
    end
end

// Step 4: Implement the output logic
always @(*) begin
    case (current_state)
        A, B, C, D: z = 1'b0;
        E, F: z = 1'b1;
    endcase
end

endmodule
module TopModule(
    input [5:0] y,   // 6-bit one-hot encoded state input
    input w,         // Input signal w
    output reg Y1,   // Output signal Y1
    output reg Y3    // Output signal Y3
);

    // Step 1: Define Parameters for States
    parameter A = 6'b000001;
    parameter B = 6'b000010;
    parameter C = 6'b000100;
    parameter D = 6'b001000;
    parameter E = 6'b010000;
    parameter F = 6'b100000;

    // Step 3: State Transition Logic and Step 4: Output Logic
    always @(*) begin
        // Default outputs
        Y1 = 1'b0;
        Y3 = 1'b0;

        case (y)
            // State A
            A: begin
                if (w) Y1 = 1'b1; // Transition to state B
            end

            // State B
            B: begin
                if (w) begin
                    // Transition to state C
                    Y1 = 1'b0;
                end else begin
                    // Transition to state D
                    Y3 = 1'b1;
                end
            end

            // State C
            C: begin
                if (w) begin
                    // Transition to state E
                end else begin
                    // Transition to state D
                    Y3 = 1'b1;
                end
            end

            // State D
            D: begin
                if (w) begin
                    // Transition to state F
                end else begin
                    // Transition to state A
                end
            end

            // State E
            E: begin
                // Stay in E if w is 1; otherwise, transition to D
                if (!w) Y3 = 1'b1;
            end

            // State F
            F: begin
                if (w) begin
                    // Transition to state C
                end else begin
                    // Transition to state D
                    Y3 = 1'b1;
                end
            end
        endcase
    end
endmodule
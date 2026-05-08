// Step 1: Define the Module Interface
module TopModule(
    input d,
    input done_counting,
    input ack,
    input rst_n, // Reset signal
    // Fix 1: Declare the outputs as reg instead of wire
    output reg B3_next,
    output reg S_next,
    output reg S1_next,
    output reg Count_next,
    output reg Wait_next,
    output reg done,
    output reg counting,
    output reg shift_ena
);

// Step 2: Determine the One-Hot Encoding
// One-hot encoding for the states: (S, S1, S11, S110, B0, B1, B2, B3, Count, Wait) = (10'b0000000001, 10'b0000000010, 10'b0000000100, ... , 10'b1000000000)
// Define the states using the one-hot encoding
reg [9:0] S = 10'b0000000001;
reg [9:0] S1 = 10'b0000000010;
reg [9:0] S11 = 10'b0000000100;
reg [9:0] S110 = 10'b0000001000;
reg [9:0] B0 = 10'b0000010000;
reg [9:0] B1 = 10'b0000100000;
reg [9:0] B2 = 10'b0001000000;
reg [9:0] B3 = 10'b0010000000;
reg [9:0] Count = 10'b0100000000;
reg [9:0] Wait = 10'b1000000000;

// Step 3: Derive Next-State Logic Equations
// Derive the next-state logic equations based on the state machine diagram
// Step 4: Derive Output Logic Equations
// Derive the output logic equations based on the state machine diagram

// Step 5: Implement Next-State Logic
// Implement the next-state logic equations
reg [9:0] current_state; // Current state of the state machine
always @(posedge d or negedge rst_n) begin
    // Step 6: Implement Reset Logic
    if (!rst_n) begin
        current_state <= S; // Reset the state machine to the initial state
    end else begin
        // Step 7: Implement Next-State Logic
        case (current_state)
            S: begin
                if (d == 1'b0) begin
                    current_state <= S;
                end else if (d == 1'b1) begin
                    current_state <= S1;
                end
            end
            S1: begin
                if (d == 1'b0) begin
                    current_state <= S;
                end else if (d == 1'b1) begin
                    current_state <= S11;
                end
            end
            S11: begin
                if (d == 1'b0) begin
                    current_state <= S110;
                end else if (d == 1'b1) begin
                    current_state <= S11;
                end
            end
            S110: begin
                if (d == 1'b0) begin
                    current_state <= S;
                end else if (d == 1'b1) begin
                    current_state <= B0;
                end
            end
            B0: begin
                current_state <= B1;
            end
            B1: begin
                current_state <= B2;
            end
            B2: begin
                current_state <= B3;
            end
            B3: begin
                current_state <= Count;
            end
            Count: begin
                if (done_counting == 1'b0) begin
                    current_state <= Count;
                end else if (done_counting == 1'b1) begin
                    current_state <= Wait;
                end
            end
            Wait: begin
                if (ack == 1'b0) begin
                    current_state <= Wait;
                end else if (ack == 1'b1) begin
                    current_state <= S;
                end
            end
        endcase
    end
end

// Step 8: Implement Output Logic
// Implement the output logic equations
always @(*) begin
    case (current_state)
        S: begin
            B3_next <= 1'b0;
            S_next <= 1'b1;
            S1_next <= 1'b0;
            Count_next <= 1'b0;
            Wait_next <= 1'b0;
            done <= 1'b0;
            counting <= 1'b0;
            shift_ena <= 1'b0;
        end
        S1: begin
            B3_next <= 1'b0;
            S_next <= 1'b0;
            S1_next <= 1'b1;
            Count_next <= 1'b0;
            Wait_next <= 1'b0;
            done <= 1'b0;
            counting <= 1'b0;
            shift_ena <= 1'b0;
        end
        S11: begin
            B3_next <= 1'b0;
            S_next <= 1'b0;
            S1_next <= 1'b0;
            Count_next <= 1'b0;
            Wait_next <= 1'b0;
            done <= 1'b0;
            counting <= 1'b0;
            shift_ena <= 1'b0;
        end
        S110: begin
            B3_next <= 1'b0;
            S_next <= 1'b0;
            S1_next <= 1'b0;
            Count_next <= 1'b0;
            Wait_next <= 1'b0;
            done <= 1'b0;
            counting <= 1'b0;
            shift_ena <= 1'b0;
        end
        B0: begin
            B3_next <= 1'b0;
            S_next <= 1'b0;
            S1_next <= 1'b0;
            Count_next <= 1'b0;
            Wait_next <= 1'b0;
            done <= 1'b0;
            counting <= 1'b0;
            shift_ena <= 1'b1;
        end
        B1: begin
            B3_next <= 1'b0;
            S_next <= 1'b0;
            S1_next <= 1'b0;
            Count_next <= 1'b0;
            Wait_next <= 1'b0;
            done <= 1'b0;
            counting <= 1'b0;
            shift_ena <= 1'b1;
        end
        B2: begin
            B3_next <= 1'b0;
            S_next <= 1'b0;
            S1_next <= 1'b0;
            Count_next <= 1'b0;
            Wait_next <= 1'b0;
            done <= 1'b0;
            counting <= 1'b0;
            shift_ena <= 1'b1;
        end
        B3: begin
            B3_next <= 1'b1;
            S_next <= 1'b0;
            S1_next <= 1'b0;
            Count_next <= 1'b0;
            Wait_next <= 1'b0;
            done <= 1'b0;
            counting <= 1'b0;
            shift_ena <= 1'b1;
        end
        Count: begin
            B3_next <= 1'b0;
            S_next <= 1'b0;
            S1_next <= 1'b0;
            Count_next <= 1'b1;
            Wait_next <= 1'b0;
            done <= 1'b0;
            counting <= 1'b1;
            shift_ena <= 1'b0;
        end
        Wait: begin
            B3_next <= 1'b0;
            S_next <= 1'b0;
            S1_next <= 1'b0;
            Count_next <= 1'b0;
            Wait_next <= 1'b1;
            done <= 1'b1;
            counting <= 1'b0;
            shift_ena <= 1'b0;
        end
    endcase
end

endmodule
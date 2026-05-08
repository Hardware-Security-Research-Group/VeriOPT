// Step 1: Define the Module Interface
module TopModule(
    input  clk, // clock signal
    input  enable, // enable signal
    input  S, // shift register input
    input  A, // address bit 0
    input  B, // address bit 1
    input  C, // address bit 2
    output reg Z // output signal
);

// Step 2: Implement the 8-bit Shift Register
reg Q0, Q1, Q2, Q3, Q4, Q5, Q6, Q7; // 8-bit shift register

// Fix: Initialize the shift register bits to a known state (all zeros) at the start of the simulation
initial begin
    Q7 = 1'b0;
    Q6 = 1'b0;
    Q5 = 1'b0;
    Q4 = 1'b0;
    Q3 = 1'b0;
    Q2 = 1'b0;
    Q1 = 1'b0;
    Q0 = 1'b0;
end

always @(posedge clk) begin
    // Step 5: Define the Sequential Logic
    // Fix: Handle the case when the enable signal is high and the input S is 0
    if (enable && S == 1'b1) begin
        // shift the shift register
        Q7 <= Q6;
        Q6 <= Q5;
        Q5 <= Q4;
        Q4 <= Q3;
        Q3 <= Q2;
        Q2 <= Q1;
        Q1 <= Q0;
        Q0 <= S;
    end else if (enable) begin
        // Fix: Keep the current value of the shift register when enable is high and S is 0
        Q7 <= Q7;
        Q6 <= Q6;
        Q5 <= Q5;
        Q4 <= Q4;
        Q3 <= Q3;
        Q2 <= Q2;
        Q1 <= Q1;
        Q0 <= Q0;
    end else begin
        // Fix: Reset the shift register when enable is low
        Q7 <= 1'b0;
        Q6 <= 1'b0;
        Q5 <= 1'b0;
        Q4 <= 1'b0;
        Q3 <= 1'b0;
        Q2 <= 1'b0;
        Q1 <= 1'b0;
        Q0 <= 1'b0;
    end
end

// Step 3: Implement the Multiplexer Logic
// use a case statement to select one of the 8 bits from the shift register
always @(*) begin
    // Step 3: Implement the Multiplexer Logic
    case ({C, B, A})
        3'b000: Z <= Q0;
        3'b001: Z <= Q1;
        3'b010: Z <= Q2;
        3'b011: Z <= Q3;
        3'b100: Z <= Q4;
        3'b101: Z <= Q5;
        3'b110: Z <= Q6;
        3'b111: Z <= Q7;
        default: Z <= 1'bx;
    endcase
end

// Step 4: Connect the Shift Register and Multiplexer
// already done in the above steps

// Step 6: Implement the Module
// already done in the above steps

endmodule
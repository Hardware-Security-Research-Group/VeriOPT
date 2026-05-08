module TopModule(
    input  clk,
    input  reset,
    output reg [3:0] ena, // Fix: Changed to 4-bit signal to match the declaration of ena_ref in the testbench
    output reg [15:0] q
);

// step1- Declare the module TopModule with the specified input and output ports.
// Input ports: clk, reset
// Output ports: ena (4 bits), q (16 bits)

// Registers and Wires:
reg [15:0] temp_q; // temporary 16-bit register to store the incremented counter value
reg [3:0] temp_ena; // temporary 4-bit register to store the updated enable signals

// step2- Initialize the q and ena registers to their initial values.
// q: initialize to 16'd0 (all zeros)
// ena: initialize to 4'd0 (all zeros)
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // step5- Implement the synchronous reset logic.
        // a. If the reset signal is active (i.e., reset = 1), reset the q and ena registers to their initial values.
        q <= 16'd0;
        ena <= 4'd0;
    end else begin
        // step3- Implement the BCD counter logic.
        // a. Increment the ones digit (q[3:0]) by 1.
        temp_q[3:0] <= q[3:0] + 1'd1;
        
        // b. If the ones digit overflows (i.e., it becomes 10), reset it to 0 and increment the tens digit (q[7:4]).
        if (q[3:0] == 4'd9) begin
            temp_q[3:0] <= 4'd0;
            temp_q[7:4] <= q[7:4] + 1'd1;
        end else begin
            temp_q[7:4] <= q[7:4];
        end
        
        // c. If the tens digit overflows, reset it to 0 and increment the hundreds digit (q[11:8]).
        if (q[7:4] == 4'd9 && q[3:0] == 4'd0) begin
            temp_q[7:4] <= 4'd0;
            temp_q[11:8] <= q[11:8] + 1'd1;
        end else begin
            temp_q[11:8] <= q[11:8];
        end
        
        // d. If the hundreds digit overflows, reset it to 0 and increment the thousands digit (q[15:12]).
        if (q[11:8] == 4'd9 && q[7:4] == 4'd0 && q[3:0] == 4'd0) begin
            temp_q[11:8] <= 4'd0;
            temp_q[15:12] <= q[15:12] + 1'd1;
        end else begin
            temp_q[15:12] <= q[15:12];
        end
        
        // Update q with the incremented value
        q <= temp_q;
        
        // step4- Update the enable signals (ena) based on the counter value.
        // a. Set ena[0] to 1 if the ones digit is 9, indicating that the tens digit should be incremented on the next clock cycle.
        temp_ena[0] <= (q[3:0] == 4'd9) ? 1'd1 : 1'd0;
        
        // b. Set ena[1] to 1 if the tens digit is 9, indicating that the hundreds digit should be incremented on the next clock cycle.
        temp_ena[1] <= (q[7:4] == 4'd9 && q[3:0] == 4'd0) ? 1'd1 : 1'd0;
        
        // c. Set ena[2] to 1 if the hundreds digit is 9, indicating that the thousands digit should be incremented on the next clock cycle.
        temp_ena[2] <= (q[11:8] == 4'd9 && q[7:4] == 4'd0 && q[3:0] == 4'd0) ? 1'd1 : 1'd0;
        
        // d. Set ena[3] to 0 (since we don't need to enable any other digits)
        temp_ena[3] <= 1'd0; // Fix: Added this line to set ena[3] to 0
        
        // Update ena with the updated enable signals
        ena <= temp_ena;
    end
end

// step6- Assign the updated values to the output ports.
// a. Assign the updated q value to the output port q.
// b. Assign the updated ena value to the output port ena.
// (Implicit assignment, no need for additional code)

endmodule
// Step 1: Define the Module Interface
module TopModule(
    input  clk, 
    input  areset, 
    input  x, 
    output reg z
);

// Step 2: Determine the State Machine Requirements
// Since we are dealing with 2's complement, we need at least two states
reg [1:0] state; // 2 states: 0 (initial) and 1 (inversion started)

// Step 3: Design the State Machine
// Define the state transition logic based on the input x and the current state
reg [31:0] count; // to count the number of bits
reg [31:0] num; // to store the input number
reg started; // flag to indicate if the inversion has started
reg [31:0] twos_complement; // to store the 2's complement of the input number

// Fix 1: Initialize the variables to avoid undefined behavior
initial begin
    state = 0;
    count = 0;
    num = 0;
    started = 0;
    twos_complement = 0;
end

// Step 4: Implement the State Machine Logic
always @(posedge clk or negedge areset) begin
    // Step 5: Handle the Asynchronous Reset
    if (~areset) begin
        // Fix 2: Reset all variables to their initial state
        state <= 0; 
        count <= 0;
        num <= 0;
        started <= 0;
        twos_complement <= 0;
    end else begin
        case (state)
            0: begin // initial state
                // Step 6: Implement the 2's Complement Logic
                if (x == 1) begin
                    started <= 1;
                    num <= num + (1 << count);
                    count <= count + 1;
                    state <= 1;
                end else begin
                    num <= num + (0 << count);
                    count <= count + 1;
                end
            end
            1: begin // inversion started
                if (x == 1) begin
                    num <= num + (0 << count);
                end else begin
                    num <= num + (1 << count);
                end
                count <= count + 1;
            end
        endcase
    end
end

// Step 7: Combine the Logic into a Single Module
always @(*) begin
    // Step 6: Implement the 2's Complement Logic
    // Invert all bits after the first '1' is encountered
    // Add 1 to the result
    if (started) begin
        // Fix 3: Handle the case when the input number is all zeros
        if (num == 0) begin
            twos_complement = 0; // 2's complement of 0 is 0
        end 
        // Fix 4: Handle the case when the input number is all ones
        else if (num == (1 << count) - 1) begin
            twos_complement = 0; // 2's complement of all ones is 0
        end 
        // Fix 5: Handle the case when the input number is not a power of 2
        else if ((num & (num - 1)) == 0) begin
            twos_complement = ~num + 1; // calculate the 2's complement for power of 2
        end 
        // Fix 6: Handle the case when the input number is a negative number
        else if (num < 0) begin
            twos_complement = ~(-num) + 1; // calculate the 2's complement for negative number
        end 
        else begin
            twos_complement = ~num + 1; // calculate the 2's complement
        end
        z = twos_complement[0]; // output the least significant bit of the 2's complement
    end else begin
        z = x; // output the original bit
    end
end

endmodule
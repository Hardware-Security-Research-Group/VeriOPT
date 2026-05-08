// Step 1: Define the Module Interface
module TopModule(
    input [254:0] in,  // 255-bit input vector
    output [7:0] out    // 8-bit output vector
);

// Step 2: Divide the Input Vector into Smaller Groups
// Divide the 255-bit input vector into 32 groups of 8 bits (255/8 = 31.875, round up to 32)
// and one group of 7 bits
reg [7:0] group_count [31:0];  // Declare group_count as a reg instead of wire
reg [2:0] group_count_last;    // Declare group_count_last as a reg instead of wire

// Step 3: Count the Number of '1's in Each Group
// Implement a counter for each group to count the number of '1's
genvar i;
generate
    for (i = 0; i < 32; i++) begin
        // Step 3: Count the Number of '1's in Each Group of 8 Bits
        always @(in) begin
            reg [7:0] local_count;  // Declare a local reg to store the count
            local_count = 8'd0;  // Initialize the count to 0
            for (int j = 0; j < 8; j++) begin
                if (in[i*8 + j]) begin
                    local_count = local_count + 1'b1;  // Increment the count for each 1 in the group
                end
            end
            group_count[i] = local_count;  // Assign the count to group_count[i]
        end
    end
endgenerate

// Step 3: Count the Number of '1's in the Last Group of 7 Bits
always @(in) begin
    reg [2:0] local_count_last;  // Declare a local reg to store the count
    local_count_last = 3'd0;  // Initialize the count to 0
    for (int j = 0; j < 7; j++) begin
        if (in[32*8 + j]) begin
            local_count_last = local_count_last + 1'b1;  // Increment the count for each 1 in the group
        end
    end
    group_count_last = local_count_last;  // Assign the count to group_count_last
end

// Step 4: Combine the Counts from Each Group
// Use a tree of adders to combine the counts from each group
reg [7:0] sum_count;  // Declare a reg to store the sum
always @(group_count, group_count_last) begin
    sum_count = 8'd0;  // Initialize the sum to 0
    for (int i = 0; i < 32; i++) begin
        sum_count = sum_count + group_count[i];  // Add the count from each group to the sum
    end
    sum_count = sum_count + {5'b0, group_count_last};  // Add the count from the last group to the sum
end

// Step 5: Handle the Output
// Assign the final sum to the output
assign out = sum_count;  // Assign the sum to the output

endmodule
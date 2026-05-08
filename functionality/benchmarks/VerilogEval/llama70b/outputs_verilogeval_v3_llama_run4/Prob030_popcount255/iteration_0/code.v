// Step 1: Define the Module Interface
module TopModule(
    input [254:0] in,  // 255-bit input vector
    output [7:0] out    // 8-bit output vector
);

// Step 2: Divide the Input Vector into Smaller Groups
// Divide the 255-bit input vector into 32 groups of 8 bits (255/8 = 31.875, round up to 32)
// and one group of 7 bits
wire [7:0] group_count [31:0];  // Count of '1's in each group of 8 bits
wire [2:0] group_count_last;    // Count of '1's in the last group of 7 bits

// Step 3: Count the Number of '1's in Each Group
// Implement a counter for each group to count the number of '1's
genvar i;
generate
    for (i = 0; i < 32; i++) begin
        // Step 3: Count the Number of '1's in Each Group of 8 Bits
        always @(in) begin
            group_count[i] = 8'b0;  // Initialize count to 0
            for (int j = 0; j < 8; j++) begin
                if (in[i*8 + j]) begin
                    group_count[i] = group_count[i] + 1'b1;
                end
            end
        end
    end
endgenerate

// Step 3: Count the Number of '1's in the Last Group of 7 Bits
always @(in) begin
    group_count_last = 3'b0;  // Initialize count to 0
    for (int j = 0; j < 7; j++) begin
        if (in[32*8 + j]) begin
            group_count_last = group_count_last + 1'b1;
        end
    end
end

// Step 4: Combine the Counts from Each Group
// Use a tree of adders to combine the counts from each group
wire [7:0] sum_count [4:0];  // Intermediate sums
assign sum_count[0] = group_count[0] + group_count[1];
assign sum_count[1] = group_count[2] + group_count[3];
assign sum_count[2] = group_count[4] + group_count[5];
assign sum_count[3] = group_count[6] + group_count[7];
assign sum_count[4] = sum_count[0] + sum_count[1] + sum_count[2] + sum_count[3] + group_count[8] + group_count[9] + group_count[10] + group_count[11] + group_count[12] + group_count[13] + group_count[14] + group_count[15] + group_count[16] + group_count[17] + group_count[18] + group_count[19] + group_count[20] + group_count[21] + group_count[22] + group_count[23] + group_count[24] + group_count[25] + group_count[26] + group_count[27] + group_count[28] + group_count[29] + group_count[30] + group_count[31] + {5'b0, group_count_last};

// Step 5: Handle the Output
// Assign the final sum to the output
assign out = sum_count[4];

endmodule
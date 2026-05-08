// Define a module to count the number of '1's in an 8-bit vector
module count_ones_8bit(input [7:0] in, output [3:0] out);
    assign out = {1'b0, in[7]} + {1'b0, in[6]} + {1'b0, in[5]} + {1'b0, in[4]} + 
                  {1'b0, in[3]} + {1'b0, in[2]} + {1'b0, in[1]} + {1'b0, in[0]};
endmodule

// Define a module to add two 4-bit numbers
module add_4bit(input [3:0] a, input [3:0] b, output [3:0] out);
    assign out = a + b;
endmodule

// Define the TopModule
module TopModule(input [254:0] in, output [7:0] out);
    // Step 1: Divide the input vector into smaller chunks
    wire [7:0] chunk_0;
    wire [7:0] chunk_1;
    wire [7:0] chunk_2;
    wire [7:0] chunk_3;
    wire [7:0] chunk_4;
    wire [7:0] chunk_5;
    wire [7:0] chunk_6;
    wire [7:0] chunk_7;
    wire [7:0] chunk_8;
    wire [7:0] chunk_9;
    wire [7:0] chunk_10;
    wire [7:0] chunk_11;
    wire [7:0] chunk_12;
    wire [7:0] chunk_13;
    wire [7:0] chunk_14;
    wire [7:0] chunk_15;
    wire [7:0] chunk_16;
    wire [7:0] chunk_17;
    wire [7:0] chunk_18;
    wire [7:0] chunk_19;
    wire [7:0] chunk_20;
    wire [7:0] chunk_21;
    wire [7:0] chunk_22;
    wire [7:0] chunk_23;
    wire [7:0] chunk_24;
    wire [7:0] chunk_25;
    wire [7:0] chunk_26;
    wire [7:0] chunk_27;
    wire [7:0] chunk_28;
    wire [7:0] chunk_29;
    wire [7:0] chunk_30;
    wire [7:0] chunk_31;

    assign chunk_0  = in[7:0];
    assign chunk_1  = in[15:8];
    assign chunk_2  = in[23:16];
    assign chunk_3  = in[31:24];
    assign chunk_4  = in[39:32];
    assign chunk_5  = in[47:40];
    assign chunk_6  = in[55:48];
    assign chunk_7  = in[63:56];
    assign chunk_8  = in[71:64];
    assign chunk_9  = in[79:72];
    assign chunk_10 = in[87:80];
    assign chunk_11 = in[95:88];
    assign chunk_12 = in[103:96];
    assign chunk_13 = in[111:104];
    assign chunk_14 = in[119:112];
    assign chunk_15 = in[127:120];
    assign chunk_16 = in[135:128];
    assign chunk_17 = in[143:136];
    assign chunk_18 = in[151:144];
    assign chunk_19 = in[159:152];
    assign chunk_20 = in[167:160];
    assign chunk_21 = in[175:168];
    assign chunk_22 = in[183:176];
    assign chunk_23 = in[191:184];
    assign chunk_24 = in[199:192];
    assign chunk_25 = in[207:200];
    assign chunk_26 = in[215:208];
    assign chunk_27 = in[223:216];
    assign chunk_28 = in[231:224];
    assign chunk_29 = in[239:232];
    assign chunk_30 = in[247:240];
    assign chunk_31 = in[254:248];

    // Step 2: Count the number of '1's in each chunk
    wire [3:0] count_0;
    wire [3:0] count_1;
    wire [3:0] count_2;
    wire [3:0] count_3;
    wire [3:0] count_4;
    wire [3:0] count_5;
    wire [3:0] count_6;
    wire [3:0] count_7;
    wire [3:0] count_8;
    wire [3:0] count_9;
    wire [3:0] count_10;
    wire [3:0] count_11;
    wire [3:0] count_12;
    wire [3:0] count_13;
    wire [3:0] count_14;
    wire [3:0] count_15;
    wire [3:0] count_16;
    wire [3:0] count_17;
    wire [3:0] count_18;
    wire [3:0] count_19;
    wire [3:0] count_20;
    wire [3:0] count_21;
    wire [3:0] count_22;
    wire [3:0] count_23;
    wire [3:0] count_24;
    wire [3:0] count_25;
    wire [3:0] count_26;
    wire [3:0] count_27;
    wire [3:0] count_28;
    wire [3:0] count_29;
    wire [3:0] count_30;
    wire [3:0] count_31;

    count_ones_8bit u_count_0 (.in(chunk_0),  .out(count_0));
    count_ones_8bit u_count_1 (.in(chunk_1),  .out(count_1));
    count_ones_8bit u_count_2 (.in(chunk_2),  .out(count_2));
    count_ones_8bit u_count_3 (.in(chunk_3),  .out(count_3));
    count_ones_8bit u_count_4 (.in(chunk_4),  .out(count_4));
    count_ones_8bit u_count_5 (.in(chunk_5),  .out(count_5));
    count_ones_8bit u_count_6 (.in(chunk_6),  .out(count_6));
    count_ones_8bit u_count_7 (.in(chunk_7),  .out(count_7));
    count_ones_8bit u_count_8 (.in(chunk_8),  .out(count_8));
    count_ones_8bit u_count_9 (.in(chunk_9),  .out(count_9));
    count_ones_8bit u_count_10(.in(chunk_10), .out(count_10));
    count_ones_8bit u_count_11(.in(chunk_11), .out(count_11));
    count_ones_8bit u_count_12(.in(chunk_12), .out(count_12));
    count_ones_8bit u_count_13(.in(chunk_13), .out(count_13));
    count_ones_8bit u_count_14(.in(chunk_14), .out(count_14));
    count_ones_8bit u_count_15(.in(chunk_15), .out(count_15));
    count_ones_8bit u_count_16(.in(chunk_16), .out(count_16));
    count_ones_8bit u_count_17(.in(chunk_17), .out(count_17));
    count_ones_8bit u_count_18(.in(chunk_18), .out(count_18));
    count_ones_8bit u_count_19(.in(chunk_19), .out(count_19));
    count_ones_8bit u_count_20(.in(chunk_20), .out(count_20));
    count_ones_8bit u_count_21(.in(chunk_21), .out(count_21));
    count_ones_8bit u_count_22(.in(chunk_22), .out(count_22));
    count_ones_8bit u_count_23(.in(chunk_23), .out(count_23));
    count_ones_8bit u_count_24(.in(chunk_24), .out(count_24));
    count_ones_8bit u_count_25(.in(chunk_25), .out(count_25));
    count_ones_8bit u_count_26(.in(chunk_26), .out(count_26));
    count_ones_8bit u_count_27(.in(chunk_27), .out(count_27));
    count_ones_8bit u_count_28(.in(chunk_28), .out(count_28));
    count_ones_8bit u_count_29(.in(chunk_29), .out(count_29));
    count_ones_8bit u_count_30(.in(chunk_30), .out(count_30));
    count_ones_8bit u_count_31(.in(chunk_31), .out(count_31));

    // Step 3: Sum up the counts from each chunk
    wire [3:0] sum_1;
    wire [3:0] sum_2;
    wire [3:0] sum_3;
    wire [3:0] sum_4;
    wire [3:0] sum_5;
    wire [3:0] sum_6;
    wire [3:0] sum_7;
    wire [3:0] sum_8;
    wire [3:0] sum_9;
    wire [3:0] sum_10;
    wire [3:0] sum_11;
    wire [3:0] sum_12;
    wire [3:0] sum_13;
    wire [3:0] sum_14;
    wire [3:0] sum_15;
    wire [3:0] sum_16;

    add_4bit u_sum_1 (.a(count_0), .b(count_1), .out(sum_1));
    add_4bit u_sum_2 (.a(sum_1), .b(count_2), .out(sum_2));
    add_4bit u_sum_3 (.a(sum_2), .b(count_3), .out(sum_3));
    add_4bit u_sum_4 (.a(sum_3), .b(count_4), .out(sum_4));
    add_4bit u_sum_5 (.a(sum_4), .b(count_5), .out(sum_5));
    add_4bit u_sum_6 (.a(sum_5), .b(count_6), .out(sum_6));
    add_4bit u_sum_7 (.a(sum_6), .b(count_7), .out(sum_7));
    add_4bit u_sum_8 (.a(sum_7), .b(count_8), .out(sum_8));
    add_4bit u_sum_9 (.a(sum_8), .b(count_9), .out(sum_9));
    add_4bit u_sum_10(.a(sum_9), .b(count_10), .out(sum_10));
    add_4bit u_sum_11(.a(sum_10), .b(count_11), .out(sum_11));
    add_4bit u_sum_12(.a(sum_11), .b(count_12), .out(sum_12));
    add_4bit u_sum_13(.a(sum_12), .b(count_13), .out(sum_13));
    add_4bit u_sum_14(.a(sum_13), .b(count_14), .out(sum_14));
    add_4bit u_sum_15(.a(sum_14), .b(count_15), .out(sum_15));
    add_4bit u_sum_16(.a(sum_15), .b(count_16), .out(sum_16));

    add_4bit u_sum_17(.a(sum_16), .b(count_17), .out(sum_1));
    add_4bit u_sum_18(.a(sum_1), .b(count_18), .out(sum_2));
    add_4bit u_sum_19(.a(sum_2), .b(count_19), .out(sum_3));
    add_4bit u_sum_20(.a(sum_3), .b(count_20), .out(sum_4));
    add_4bit u_sum_21(.a(sum_4), .b(count_21), .out(sum_5));
    add_4bit u_sum_22(.a(sum_5), .b(count_22), .out(sum_6));
    add_4bit u_sum_23(.a(sum_6), .b(count_23), .out(sum_7));
    add_4bit u_sum_24(.a(sum_7), .b(count_24), .out(sum_8));
    add_4bit u_sum_25(.a(sum_8), .b(count_25), .out(sum_9));
    add_4bit u_sum_26(.a(sum_9), .b(count_26), .out(sum_10));
    add_4bit u_sum_27(.a(sum_10), .b(count_27), .out(sum_11));
    add_4bit u_sum_28(.a(sum_11), .b(count_28), .out(sum_12));
    add_4bit u_sum_29(.a(sum_12), .b(count_29), .out(sum_13));
    add_4bit u_sum_30(.a(sum_13), .b(count_30), .out(sum_14));
    add_4bit u_sum_31(.a(sum_14), .b(count_31), .out(sum_15));

    // Step 4: Output the final count
    assign out = sum_15;
endmodule
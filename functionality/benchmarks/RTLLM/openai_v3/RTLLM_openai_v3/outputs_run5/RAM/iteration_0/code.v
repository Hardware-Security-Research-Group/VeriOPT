module RAM (
    input clk,               // Clock signal
    input rst_n,             // Active-low reset signal
    input write_en,          // Write enable signal
    input [2:0] write_addr,  // Write address (3 bits for DEPTH = 8)
    input [5:0] write_data,  // Data to be written (WIDTH = 6 bits)
    input read_en,           // Read enable signal
    input [2:0] read_addr,   // Read address (3 bits for DEPTH = 8)
    output reg [5:0] read_data // Output data read from RAM
);

    // Step 2: RAM Array Initialization
    // Define a 2D register array RAM with depth 8 and width 6
    reg [5:0] RAM [0:7]; // DEPTH = 8, WIDTH = 6

    // Step 3: Write Operation
    // Always block triggered on the positive edge of clk or negative edge of rst_n
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Substep 3a: On reset, initialize all RAM locations to 6'b000000
            integer i;
            for (i = 0; i < 8; i = i + 1) begin
                RAM[i] <= 6'b000000;
            end
        end else if (write_en) begin
            // Substep 3b: Write data to RAM at write_addr if write_en is active
            RAM[write_addr] <= write_data;
        end
    end

    // Step 4: Read Operation
    // Always block triggered on the positive edge of clk or negative edge of rst_n
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Substep 4a: On reset, clear read_data to 6'b000000
            read_data <= 6'b000000;
        end else if (read_en) begin
            // Substep 4b: Assign data from RAM at read_addr to read_data if read_en is active
            read_data <= RAM[read_addr];
        end else begin
            // Substep 4c: Optionally, maintain or clear read_data when read_en is not active
            read_data <= 6'b000000;
        end
    end

endmodule
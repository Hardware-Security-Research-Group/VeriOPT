// Define the module with the specified input and output ports
module RAM (
    input clk,               // Clock signal
    input rst_n,             // Active-low reset signal
    input write_en,          // Write enable signal
    input [2:0] write_addr,  // Write address, 3 bits to address 8 locations
    input [5:0] write_data,  // Data to be written, 6 bits wide
    input read_en,           // Read enable signal
    input [2:0] read_addr,   // Read address, 3 bits to address 8 locations
    output reg [5:0] read_data // Data read from RAM, 6 bits wide
);

    // Define the RAM array with DEPTH of 8 and WIDTH of 6
    reg [5:0] RAM [0:7];

    // Step 3: Write Operation
    // Always block for write operation, triggered on posedge of clk or negedge of rst_n
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Clear all memory locations to zero
            integer i;
            for (i = 0; i < 8; i = i + 1) begin
                RAM[i] <= 6'b000000;
            end
        end else if (write_en) begin
            // Write condition: Write data to RAM at specified address
            RAM[write_addr] <= write_data;
        end
    end

    // Step 4: Read Operation
    // Always block for read operation, triggered on posedge of clk or negedge of rst_n
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Clear read_data to zero
            read_data <= 6'b000000;
        end else if (read_en) begin
            // Read condition: Read data from RAM at specified address
            read_data <= RAM[read_addr];
        end else begin
            // No Read condition: Clear read_data to zero if read_en is not active
            read_data <= 6'b000000;
        end
    end

endmodule
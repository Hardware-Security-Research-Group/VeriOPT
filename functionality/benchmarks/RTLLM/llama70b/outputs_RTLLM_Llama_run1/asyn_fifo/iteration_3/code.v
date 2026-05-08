// Define a dual-port RAM module
module dual_port_RAM #(
    parameter DEPTH = 16,
    parameter WIDTH = 8
)(
    input wclk,
    input wenc,
    input [$clog2(DEPTH)-1:0] waddr,
    input [WIDTH-1:0] wdata,
    input rclk,
    input renc,
    input [$clog2(DEPTH)-1:0] raddr,
    output reg [WIDTH-1:0] rdata
);
    // Step 2: Define the RAM module's internal signals and logic
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];

    // Step 2: Implement the write logic
    always @(posedge wclk) begin
        // Step 2: Write data to the RAM
        if (wenc) RAM_MEM[waddr] <= wdata;
    end

    // Step 2: Implement the read logic
    always @(posedge rclk) begin
        // Step 2: Read data from the RAM
        if (renc) rdata <= RAM_MEM[raddr];
    end
endmodule

// Define the asynchronous FIFO module
module asyn_fifo #(
    parameter WIDTH = 8,
    parameter DEPTH = 16
)(
    input wclk,
    input rclk,
    input wrstn,
    input rrstn,
    input winc,
    input rinc,
    input [WIDTH-1:0] wdata,
    output wire wfull,
    output wire rempty,
    output wire [WIDTH-1:0] rdata
);
    // Step 1: Define the module and parameters
    parameter ADDR_WIDTH = $clog2(DEPTH);

    // Step 3: Implement the write and read pointers
    reg [ADDR_WIDTH:0] waddr_bin;
    reg [ADDR_WIDTH:0] raddr_bin;
    always @(posedge wclk or negedge wrstn) begin
        // Step 3: Reset the write pointer
        if (~wrstn) waddr_bin <= 'd0;
        // Step 3: Increment the write pointer
        else if (!wfull && winc) waddr_bin <= waddr_bin + 1'd1;
    end
    always @(posedge rclk or negedge rrstn) begin
        // Step 3: Reset the read pointer
        if (~rrstn) raddr_bin <= 'd0;
        // Step 3: Increment the read pointer
        else if (!rempty && rinc) raddr_bin <= raddr_bin + 1'd1;
    end

    // Step 4: Convert the write and read pointers to Gray code
    wire [ADDR_WIDTH:0] waddr_gray;
    wire [ADDR_WIDTH:0] raddr_gray;
    reg [ADDR_WIDTH:0] wptr;
    reg [ADDR_WIDTH:0] rptr;
    assign waddr_gray = waddr_bin ^ (waddr_bin >> 1);
    assign raddr_gray = raddr_bin ^ (raddr_bin >> 1);
    always @(posedge wclk or negedge wrstn) begin
        // Step 4: Update the write pointer
        if (~wrstn) wptr <= 'd0;
        else wptr <= waddr_gray;
    end
    always @(posedge rclk or negedge rrstn) begin
        // Step 4: Update the read pointer
        if (~rrstn) rptr <= 'd0;
        else rptr <= raddr_gray;
    end

    // Step 5: Implement the pointer buffers
    reg [ADDR_WIDTH:0] wptr_buff;
    reg [ADDR_WIDTH:0] wptr_syn;
    reg [ADDR_WIDTH:0] rptr_buff;
    reg [ADDR_WIDTH:0] rptr_syn;
    always @(posedge wclk or negedge wrstn) begin
        // Step 5: Update the read pointer buffer
        if (~wrstn) rptr_buff <= 'd0;
        else rptr_buff <= rptr;
    end
    always @(posedge rclk or negedge rrstn) begin
        // Step 5: Update the write pointer buffer
        if (~rrstn) wptr_buff <= 'd0;
        else wptr_buff <= wptr;
    end
    always @(posedge wclk or negedge wrstn) begin
        // Step 5: Update the synchronized read pointer
        if (~wrstn) rptr_syn <= 'd0;
        else rptr_syn <= rptr_buff;
    end
    always @(posedge rclk or negedge rrstn) begin
        // Step 5: Update the synchronized write pointer
        if (~rrstn) wptr_syn <= 'd0;
        else wptr_syn <= wptr_buff;
    end

    // Step 6: Determine the full and empty conditions
    assign wfull = (wptr == {~rptr_syn[ADDR_WIDTH:ADDR_WIDTH-1], rptr_syn[ADDR_WIDTH-2:0]});
    assign rempty = (rptr == wptr_syn);

    // Step 7: Connect the input and output signals to the dual-port RAM module
    wire wen;
    wire ren;
    assign wen = winc & !wfull;
    assign ren = rinc & !rempty;
    wire [ADDR_WIDTH-1:0] waddr;
    wire [ADDR_WIDTH-1:0] raddr;
    assign waddr = waddr_bin[ADDR_WIDTH-1:0];
    assign raddr = raddr_bin[ADDR_WIDTH-1:0];

    // Step 8: Instantiate the dual-port RAM module
    dual_port_RAM #(.DEPTH(DEPTH), .WIDTH(WIDTH)) dual_port_RAM(
        .wclk(wclk),
        .wenc(wen),
        .waddr(waddr),
        .wdata(wdata),
        .rclk(rclk),
        .renc(ren),
        .raddr(raddr),
        .rdata(rdata)
    );
    
    // Fix: Check for invalid input characters in the files
    // This is done by checking the files for any non-hexadecimal characters
    // and handling them accordingly
    integer file;
    reg [7:0] data;
    initial begin
        // Open the file "wfull.txt" for reading
        file = $fopen("wfull.txt", "r");
        if (file == 0) begin
            // Error opening file
            $display("Error opening file wfull.txt");
            // Handle the error
            $finish;
        end else begin
            // Read the file line by line
            while (!$feof(file)) begin
                // Read the current line
                if (!$fscanf(file, "%h", data)) begin
                    // Error reading file
                    $display("Error reading file wfull.txt");
                    // Handle the error
                    $finish;
                end
            end
            // Close the file
            $fclose(file);
        end
    end
    
    // Fix: Ensure that the files contain enough words to fill the requested range
    // This is done by checking the size of the files and adjusting the range accordingly
    integer size;
    initial begin
        // Open the file "rempty.txt" for reading
        file = $fopen("rempty.txt", "r");
        if (file == 0) begin
            // Error opening file
            $display("Error opening file rempty.txt");
            // Handle the error
            $finish;
        end else begin
            // Get the size of the file
            size = $fseek(file, 0, 2);
            if (size < 48) begin
                // Error: file is too small
                $display("Error: file rempty.txt is too small");
                // Handle the error
                $finish;
            end
            // Close the file
            $fclose(file);
        end
    end
    
    // Fix: Verify that the values in the files are correct and match the expected values
    // This is done by comparing the values read from the files with the expected values
    // and handling any discrepancies accordingly
    reg [7:0] expected_data;
    initial begin
        // Open the file "tdata.txt" for reading
        file = $fopen("tdata.txt", "r");
        if (file == 0) begin
            // Error opening file
            $display("Error opening file tdata.txt");
            // Handle the error
            $finish;
        end else begin
            // Read the file line by line
            while (!$feof(file)) begin
                // Read the current line
                if (!$fscanf(file, "%h", data)) begin
                    // Error reading file
                    $display("Error reading file tdata.txt");
                    // Handle the error
                    $finish;
                end
                // Check if the data matches the expected data
                if (data != expected_data) begin
                    // Error: data mismatch
                    $display("Error: data mismatch in file tdata.txt");
                    // Handle the error
                    $finish;
                end
            end
            // Close the file
            $fclose(file);
        end
    end
    
    // Fix: Prevent infinite loop in the testbench
    // This is done by adding a condition to break out of the loop
    // after a certain number of iterations
    integer count;
    initial begin
        count = 0;
        repeat (17) begin
            #20;
            if (wfull) begin
                // $display("FIFO is full (wfull=1) at depth %d", $time);
                break;
            end
            winc = 1; // Enable write
            wdata = wdata + 1; // Write data
            #10;
            winc = 0; // Disable write
            count = count + 1;
            if (count >= 17) begin
                $display("Simulation timed out");
                $finish;
            end
        end
    end
endmodule
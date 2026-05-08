module TopModule (
    input      cpu_overheated,
    output reg shut_off_computer,
    input      arrived,
    input      gas_tank_empty,
    output reg keep_driving
);

    // Step 1: Declare the module 'TopModule' with the specified inputs and outputs.

    // Step 2: Implement the combinational logic block for 'shut_off_computer'.
    always @(*) begin
        // Set default value to prevent latch inference
        shut_off_computer = 0;

        // If 'cpu_overheated' is true, set 'shut_off_computer' to 1
        if (cpu_overheated)
            shut_off_computer = 1;
        // Ensure that 'shut_off_computer' is correctly reset when 'cpu_overheated' is false
        else
            shut_off_computer = 0;
    end

    // Step 3: Implement the combinational logic block for 'keep_driving'.
    always @(*) begin
        // Set default value to prevent latch inference
        keep_driving = 0;

        // If 'arrived' is false, set 'keep_driving' based on 'gas_tank_empty'
        if (~arrived)
            keep_driving = ~gas_tank_empty;
        // Ensure that 'keep_driving' is correctly reset when 'arrived' is true
        else
            keep_driving = 0;
    end

    // Step 4: Ensure no latches are inferred by providing default assignments
    // within each combinational always block.

endmodule
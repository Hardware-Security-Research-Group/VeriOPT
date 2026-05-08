module TopModule (
    input      cpu_overheated,
    output reg shut_off_computer,
    input      arrived,
    input      gas_tank_empty,
    output reg keep_driving
);

    // Step 2: Default Output Values
    // Initialize outputs to known default states
    always @(*) begin
        // Default value for shut_off_computer
        shut_off_computer = 0;
    end

    // Step 3: Condition Handling for shut_off_computer
    always @(*) begin
        if (cpu_overheated) begin
            shut_off_computer = 1;
        end
    end

    // Step 2: Default Output Values for keep_driving
    always @(*) begin
        // Default value for keep_driving
        keep_driving = 0;
    end

    // Step 3: Condition Handling for keep_driving
    always @(*) begin
        if (~arrived) begin
            keep_driving = ~gas_tank_empty;
        end
    end

endmodule
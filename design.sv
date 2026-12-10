
module digital_controller_tb;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    wire output_y;

    integer i;
    reg expected_output;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin

        $display("Reset Enable A B | Expected Observed");

        for (i = 0; i < 16; i = i + 1) begin

            {reset, enable, input_a, input_b} = i;

            expected_output = (~reset) & enable & input_a & input_b;

            #10;

            $display("%b %b %b %b | %b %b",
                reset, enable, input_a, input_b,
                expected_output, output_y);

            if (output_y !== expected_output)
                $display("FAIL");
            else
                $display("PASS");

        end

        // T01: Normal binary input
        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1;
        #10;
        if (output_y === 1'b1)
            $display("T01 Normal: PASS");
        else
            $display("T01 Normal: FAIL");

        // T02: Unknown input
        input_b = 1'bx;
        #10;
        if (output_y === 1'bx)
            $display("T02 Unknown input: PASS");
        else
            $display("T02 Unknown input: FAIL");

        // T03: Unknown reset
        reset = 1'bx;
        input_b = 1;
        #10;
        if (output_y === 1'bx)
            $display("T03 Unknown reset: PASS");
        else
            $display("T03 Unknown reset: FAIL");

        $finish;

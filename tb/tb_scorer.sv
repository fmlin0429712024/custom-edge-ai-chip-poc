// Feeds vectors back to back and compares every result with the reference model.
module tb_scorer;
    logic clk = 0, rst_n = 0, in_valid = 0;
    logic [7:0] s0, s1, s2, w0, w1, w2;
    logic out_valid;
    logic [7:0] score;
    logic [55:0] mem [0:1023];
    integer n = 0, i, errors = 0, fd;

    scorer dut (.*);
    always #5 clk = ~clk;

    initial begin
        fd = $fopen("vectors/vectors.hex", "r");
        if (fd == 0) $fatal(1, "cannot open vectors file");
        while (n < 1024 && $fscanf(fd, "%h", mem[n]) == 1) n = n + 1;
        $fclose(fd);
        if (n == 0) $fatal(1, "no vectors loaded");

        repeat (2) @(negedge clk);
        if (out_valid !== 1'b0) $fatal(1, "out_valid not cleared by reset");
        rst_n = 1;

        for (i = 0; i < n; i = i + 1) begin
            {s0, s1, s2, w0, w1, w2} = mem[i][55:8];
            in_valid = 1;
            @(negedge clk);
            if (out_valid !== 1'b1 || score !== mem[i][7:0]) begin
                errors = errors + 1;
                $display("FAIL vector %0d: expected %0d, got %0d (valid=%b)",
                         i, mem[i][7:0], score, out_valid);
            end
        end

        in_valid = 0;
        @(negedge clk);
        if (out_valid !== 1'b0) begin errors = errors + 1; $display("FAIL: out_valid stayed high"); end

        if (errors) $fatal(1, "%0d failures out of %0d vectors", errors, n);
        $display("PASS: %0d vectors", n);
        $finish;
    end
endmodule

`timescale 1ns/1ps

module alu_tb;
    localparam int WIDTH = 8;

    logic [WIDTH-1:0] a, b;
    logic [2:0]       op;
    logic [WIDTH-1:0] result;
    logic             zero, carry, negative, overflow;

    int errors = 0;

    alu #(.WIDTH(WIDTH)) dut (
        .a(a),
        .b(b),
        .op(op),
        .result(result),
        .zero(zero),
        .carry(carry),
        .negative(negative),
        .overflow(overflow)
    );

    task automatic check_case(
        input logic [WIDTH-1:0] ta,
        input logic [WIDTH-1:0] tb,
        input logic [2:0]       top,
        input logic [WIDTH-1:0] exp_res,
        input logic             exp_zero,
        input logic             exp_carry,
        input logic             exp_neg,
        input logic             exp_ovf,
        input string            name
    );
        begin
            a = ta;
            b = tb;
            op = top;
            #10;
            if (result !== exp_res || zero !== exp_zero || carry !== exp_carry ||
                negative !== exp_neg || overflow !== exp_ovf) begin
                $display("FAIL [%s]: a=%h b=%h op=%b -> res=%h(exp %h) z=%b c=%b n=%b v=%b",
                         name, a, b, op, result, exp_res, zero, carry, negative, overflow);
                errors++;
            end else begin
                $display("PASS [%s]: res=%h z=%b c=%b n=%b v=%b", name, result, zero, carry, negative, overflow);
            end
        end
    endtask

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, alu_tb);

        check_case(8'h0A, 8'h05, 3'b000, 8'h0F, 1'b0, 1'b0, 1'b0, 1'b0, "ADD_10_5");
        check_case(8'h0A, 8'h0A, 3'b001, 8'h00, 1'b1, 1'b0, 1'b0, 1'b0, "SUB_ZERO");
        check_case(8'hFF, 8'h01, 3'b000, 8'h00, 1'b1, 1'b1, 1'b0, 1'b0, "ADD_CARRY");
        check_case(8'h7F, 8'h01, 3'b000, 8'h80, 1'b0, 1'b0, 1'b1, 1'b1, "ADD_OVF");
        check_case(8'hF0, 8'h0F, 3'b010, 8'h00, 1'b1, 1'b0, 1'b0, 1'b0, "AND");
        check_case(8'hA0, 8'h05, 3'b011, 8'hA5, 1'b0, 1'b0, 1'b1, 1'b0, "OR");
        check_case(8'hFF, 8'hFF, 3'b100, 8'h00, 1'b1, 1'b0, 1'b0, 1'b0, "XOR");
        check_case(8'h80, 8'h00, 3'b111, 8'hC0, 1'b0, 1'b0, 1'b1, 1'b0, "SRA_NEG");

        if (errors == 0)
            $display("ALL TESTS PASSED!");
        else
            $display("TOTAL ERRORS: %0d", errors);

        $finish;
    end
endmodule
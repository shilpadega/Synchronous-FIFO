`timescale 1ns/1ps

module synchronous_fifo_tb;

reg clk;
reg reset;
reg wr_en;
reg rd_en;
reg [7:0] data_in;

wire [7:0] data_out;
wire full;
wire empty;

synchronous_fifo uut(
    .clk(clk),
    .reset(reset),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);

always #5 clk = ~clk;

initial begin

    clk = 0;
    reset = 1;
    wr_en = 0;
    rd_en = 0;
    data_in = 0;

    $dumpfile("dump.vcd");
    $dumpvars(0, synchronous_fifo_tb);

    #10 reset = 0;

    // Write data
    repeat(4)
    begin
        @(posedge clk);
        wr_en = 1;
        data_in = data_in + 8'h11;
    end

    @(posedge clk);
    wr_en = 0;

    // Read data
    repeat(4)
    begin
        @(posedge clk);
        rd_en = 1;
    end

    @(posedge clk);
    rd_en = 0;

    #20;
    $finish;

end

initial begin
    $monitor("Time=%0t WR=%b RD=%b DataIn=%h DataOut=%h Full=%b Empty=%b",
             $time, wr_en, rd_en, data_in, data_out, full, empty);
end

endmodule
`timescale 1ns / 1ps

module elevator_tb();

reg clk,rst,emergency,floor_req_valid;
reg [3:0]floor_req;

wire moving_up,moving_down,door_open;
wire [3:0]current_floor;

elevator uut(.clk(clk),.rst(rst),.emergency(emergency),.floor_req(floor_req),.floor_req_valid(floor_req_valid),
             .current_floor(current_floor),.moving_up(moving_up),.moving_down(moving_down),.door_open(door_open));

always #10 clk=~clk;

initial 
    begin
        clk = 0;
        rst = 1;
        emergency = 0;
        floor_req_valid = 0;
        floor_req = 0;

        #40;
        rst = 0;
        #20;

        @(posedge clk);
        floor_req = 4'd3;
        floor_req_valid = 1;
        @(posedge clk);
        floor_req_valid = 0;
        
        #200; 

        @(posedge clk);
        floor_req = 4'd5;
        floor_req_valid = 1;
        @(posedge clk);
        floor_req = 4'd1;
        floor_req_valid = 1;
        @(posedge clk);
        floor_req_valid = 0;

        #400;

        @(posedge clk);
        floor_req = 4'd7;
        floor_req_valid = 1;
        @(posedge clk);
        floor_req = 4'd2;
        floor_req_valid = 1;
        @(posedge clk);
        floor_req_valid = 0;

        #400;

        @(posedge clk);
        floor_req = 4'd6;
        floor_req_valid = 1;
        @(posedge clk);
        floor_req_valid = 0;

        #40;
        
        @(posedge clk);
        emergency = 1;

        #80;

        @(posedge clk);
        emergency = 0;

        #200;

        $finish;
    end
endmodule

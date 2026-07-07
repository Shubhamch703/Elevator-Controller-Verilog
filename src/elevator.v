`timescale 1ns / 1ps

module elevator(
    input clk, rst, emergency, floor_req_valid,
    input [3:0] floor_req,
    output reg moving_up, moving_down, door_open,
    output reg [3:0] current_floor
);

parameter IDLE=3'b000, UP=3'b001, DOWN=3'b010, OPEN=3'b100, EMERGENCY=3'b111;

reg [2:0] state;
reg [1:0] count;
reg [3:0] target_floor;
reg [3:0] queue[0:7];
reg [3:0] rear;
reg [3:0] front;
reg has_target; 

always @(posedge clk) 
    begin
        if (rst) 
            begin
                moving_up<=0;
                moving_down<=0;
                door_open<=0;
                current_floor<=0;
                count<=0;
                front<=4'd0;
                rear<=4'd0;
                target_floor<=4'd0;
                has_target<=0;
                state<=IDLE;
            end 
        else 
            begin
                if (floor_req_valid) 
                    begin
                        queue[rear]<=floor_req;
                        rear<=(rear+1)%8;
                    end
                if (front!=rear && !has_target) 
                    begin
                        target_floor<=queue[front];
                        front<=(front + 1)%8; 
                        has_target<=1;
                    end
        
                case (state)
                    IDLE: 
                        begin
                            moving_up   <= 0;
                            moving_down <= 0;
                            door_open   <= 0;       
                            count       <= 0;
                            
                            if (emergency) 
                                begin
                                    state <= EMERGENCY;
                                end 
                            else if (has_target) 
                                begin
                                    if (target_floor>current_floor) 
                                        begin
                                            moving_up<=1;
                                            state<=UP;
                                        end 
                                    else if (target_floor<current_floor) 
                                        begin
                                            moving_down<=1;
                                            state<=DOWN;
                                        end 
                                    else 
                                        begin
                                            has_target<=0;
                                            state<= OPEN;
                                        end
                                end
                        end
        
                    UP: 
                        begin
                            if (emergency) 
                                begin
                                    moving_up<=0;
                                    state<=EMERGENCY;
                                end 
                            else if (target_floor > current_floor) 
                                begin
                                    moving_up<=1;
                                    current_floor<=current_floor+1;
                                end 
                            else if (target_floor == current_floor) 
                                begin
                                    moving_up<=0;
                                    has_target<=0; 
                                    state<=OPEN;
                                end
                        end
        
                    DOWN: 
                        begin
                            if (emergency) 
                                begin
                                    moving_down<=0;
                                    state<=EMERGENCY;
                                end 
                            else if (target_floor<current_floor) 
                                begin
                                    moving_down<=1;
                                    current_floor<=current_floor-1;
                                end 
                            else if (target_floor==current_floor) 
                                begin
                                    moving_down<=0;
                                    has_target<=0; 
                                    state<=OPEN;
                                end
                        end
        
                    OPEN: 
                        begin
                            moving_up   <= 0;
                            moving_down <= 0;
                            if (count == 3) 
                                begin
                                    count     <= 0;
                                    door_open <= 0;
                                    state     <= IDLE;
                                end 
                            else 
                                begin
                                    door_open <= 1;
                                    count     <= count + 1;
                                end
                        end
        
                    EMERGENCY: 
                        begin
                            if (!emergency) 
                                begin
                                    state <= IDLE;
                                end 
                            else 
                                begin
                                    door_open <= 1;
                                    moving_up <= 0;
                                    moving_down <= 0;
                                end
                        end
        
                    default: state <= IDLE;
                endcase
            end
    end

endmodule
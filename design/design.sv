module traffic_light(
    input logic clk,
    input logic rst,

    output logic red,
    output logic yellow,
    output logic green
);

typedef enum logic [1:0]
{
    RED_STATE    = 2'b00,
    GREEN_STATE  = 2'b01,
    YELLOW_STATE = 2'b10
} state_t;

state_t state;

logic [3:0] timer;

always_ff @(posedge clk)
begin

    if(rst)
    begin
        state <= RED_STATE;
        timer <= 0;
    end

    else
    begin

        case(state)

            RED_STATE:
            begin
                if(timer == 9)
                begin
                    state <= GREEN_STATE;
                    timer <= 0;
                end
                else
                    timer <= timer + 1;
            end

            GREEN_STATE:
            begin
                if(timer == 7)
                begin
                    state <= YELLOW_STATE;                    timer <= 0;
                end
                else
                    timer <= timer + 1;
            end

            YELLOW_STATE:
            begin
                if(timer == 2)
                begin
                    state <= RED_STATE;
                    timer <= 0;
                end
                else
                    timer <= timer + 1;
            end

        endcase

    end

end

always_comb
begin

    red    = 0;
    green  = 0;
    yellow = 0;

    case(state)

        RED_STATE:
            red = 1;

        GREEN_STATE:
            green = 1;

        YELLOW_STATE:
            yellow = 1;

    endcase

end

endmodule// Code your design here

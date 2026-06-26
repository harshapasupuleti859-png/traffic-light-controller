covergroup traffic_cov @(posedge clk);

coverpoint red
{
    bins red_seen = {1};
}

coverpoint green
{
    bins green_seen = {1};
}

coverpoint yellow
{
    bins yellow_seen = {1};
}

endgroup

traffic_cov tc = new();
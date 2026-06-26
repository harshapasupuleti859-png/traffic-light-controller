property one_light_active;

@(posedge clk)

(red + green + yellow) == 1;

endproperty

assert property(one_light_active)
else
  $error("More than one light active!");property reset_property;

@(posedge clk)

rst |-> red;

endproperty

assert property(reset_property)
else
    $error("Reset failed");
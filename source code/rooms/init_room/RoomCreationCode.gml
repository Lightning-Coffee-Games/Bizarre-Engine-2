///		Bizarre Engine 2 init

be_init();
instance_create_depth(0, 0, BE_DELTA_TIME_DATA_DEPTH,	BE_DELTA_TIME);
instance_create_depth(0, 0, BE_DISPLAY_DATA_DEPTH,		BE_DISPLAY_DATA);
instance_create_depth(0, 0, BE_TRANSITION_DEPTH,		BE_TRANSITION);
instance_create_depth(0, 0, BE_BASE_DEPTH,				BE_EXCEPTION);
instance_create_depth(0, 0, BE_BASE_DEPTH,				BE_AUDIO);

///
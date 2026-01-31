var layer_id_a = layer_get_id("World_A");
var layer_id_b = layer_get_id("World_B");
	
if (!instance_exists(oPlayer))
	return ;

if (oPlayer.mask_on == true)
{
	layer_set_visible(layer_id_a, false);
	layer_set_visible(layer_id_b, true);
}

else if (oPlayer.mask_on == false)
{
	layer_set_visible(layer_id_a, true);
	layer_set_visible(layer_id_b, false);
}
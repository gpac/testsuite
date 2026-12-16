#test HEIC grid image generation from a tiled HEVC stream and merge back

test_begin "item-hevc-grid"
if [ $test_skip != 1 ] ; then

#split the tiled source, drop the cropped last column/row tiles and mux the remaining
#35 uniform 512x512 tiles as a 3584x2560 grid image
do_test "$GPAC -i $EXTERNAL_MEDIA_DIR/item/tiled.hevc:#ItemID=1 @ reframer:frames=1 @ hevcsplit @ reframer @ -o $TEMP_DIR/uni_grid.heic" "grid-create"
do_hash_test "$TEMP_DIR/uni_grid.heic" "grid-create"

#merge the grid tiles back into a single 3584x2560 HEVC stream
do_test "$GPAC -i $TEMP_DIR/uni_grid.heic hevcmerge -o $TEMP_DIR/uni_merged.heic" "grid-merge"
do_hash_test "$TEMP_DIR/uni_merged.heic" "grid-merge"

test_end
fi

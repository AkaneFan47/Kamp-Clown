shopOpen = false
global.shop = false;

selected = 0;

items = ds_list_create()

ds_list_add(items, "apple", 10, "Apples")
ds_list_add(items, "apple2", 15, "Apples lol")
ds_list_add(items, "apple2", 50, "Apples lollll")

itemCount = ds_list_size(items)


//GUI
guiWidth = display_get_gui_width()
guiHeight = display_get_gui_height()

menuWidth = guiWidth * 0.3;
menuMargin = guiWidth * 0.1;

previewWidth = (guiWidth - (menuWidth + menuMargin));
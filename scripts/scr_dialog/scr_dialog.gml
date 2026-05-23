function start_dialog(_texts,_face){
	obj_dialog_manager.texts=_texts;

obj_dialog_manager.face=_face;
obj_dialog_manager.dialog_active=true;

}
function start_dialog_cutscene(){
obj_dialog_manager.dialog_active=true;
}
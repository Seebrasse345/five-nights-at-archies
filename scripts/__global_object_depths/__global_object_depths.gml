function __global_object_depths() {
	// Initialise the global array that allows the lookup of the depth of a given object
	// GM2.0 does not have a depth on objects so on import from 1.x a global array is created
	// NOTE: MacroExpansion is used to insert the array initialisation at import time
	gml_pragma( "global", "__global_object_depths()");

	// insert the generated arrays here
	global.__objectDepths[0] = -1000; // oFadeIn_Creator
	global.__objectDepths[1] = -1000; // oFadeIn
	global.__objectDepths[2] = -1000; // oFadeToNextRoom
	global.__objectDepths[3] = -1000; // oScreenFlashCreator
	global.__objectDepths[4] = -1000; // oScreenFlash
	global.__objectDepths[5] = 0; // oMM_Background
	global.__objectDepths[6] = -1; // oMM_Overlay
	global.__objectDepths[7] = -3; // oMM_Static
	global.__objectDepths[8] = -4; // oMM_StaticBar_Small
	global.__objectDepths[9] = -4; // oMM_StaticBar_Large
	global.__objectDepths[10] = -1000; // oMM_StaticBar_Barrier
	global.__objectDepths[11] = -1; // oMM_NewGame
	global.__objectDepths[12] = -1; // oMM_NewGame_Not
	global.__objectDepths[13] = -1; // oMM_Archie_Menu
	global.__objectDepths[14] = 0; // oM_WarningScreen
	global.__objectDepths[15] = 0; // oM_Newspaper
	global.__objectDepths[16] = 0; // oM_Night1_Screen
	global.__objectDepths[17] = -3; // oC_Computer_Screen
	global.__objectDepths[18] = 0; // oG_Office
	global.__objectDepths[19] = -1; // oG_LightButton1
	global.__objectDepths[20] = -2; // oG_Darkness1
	global.__objectDepths[21] = -1; // oG_DoorButton_Off1
	global.__objectDepths[22] = -1; // oG_DoorButton_On1
	global.__objectDepths[23] = -3; // oG_Door_Open1
	global.__objectDepths[24] = -3; // oG_Door_Closed1
	global.__objectDepths[25] = -3; // oG_Door_Opening1
	global.__objectDepths[26] = -3; // oG_Door_Closing1
	global.__objectDepths[27] = -1; // oG_LightButton2
	global.__objectDepths[28] = -2; // oG_Darkness2
	global.__objectDepths[29] = -1; // sG_DoorButton_Off2
	global.__objectDepths[30] = -1; // oG_DoorButton_On2
	global.__objectDepths[31] = -3; // oG_Door_Open2
	global.__objectDepths[32] = -3; // oG_Door_Closed2
	global.__objectDepths[33] = -3; // oG_Door_Opening2
	global.__objectDepths[34] = -3; // oG_Door_Closing2
	global.__objectDepths[35] = 0; // oC_CamScreen
	global.__objectDepths[36] = -1002; // oC_CamBar_Off
	global.__objectDepths[37] = -1002; // oC_CamBar_On
	global.__objectDepths[38] = -1002; // oC_CamBar_Still
	global.__objectDepths[39] = -1000; // oC_CamFlip_Up
	global.__objectDepths[40] = -1000; // oC_CamFlip_Down
	global.__objectDepths[41] = -1; // oC_CameraFlash
	global.__objectDepths[42] = -2; // oC_CamStatic
	global.__objectDepths[43] = -3; // oC_CamFrame
	global.__objectDepths[44] = -4; // oC_CamMap
	global.__objectDepths[45] = -5; // oC_Cam1_Button_No
	global.__objectDepths[46] = -5; // oC_Cam1_Button_Archie
	global.__objectDepths[47] = -5; // oC_Cam2_Button_No
	global.__objectDepths[48] = -5; // oC_Cam2_Button_Archie
	global.__objectDepths[49] = -5; // oC_Cam3_Button_No
	global.__objectDepths[50] = -5; // oC_Cam3_Button_Archie
	global.__objectDepths[51] = -5; // oC_Cam4_Button_No
	global.__objectDepths[52] = -5; // oC_Cam5_Button_No
	global.__objectDepths[53] = -5; // oC_Cam6_Button_No
	global.__objectDepths[54] = -5; // oC_Cam7_Button_No
	global.__objectDepths[55] = -5; // oC_Cam8a_Button_No
	global.__objectDepths[56] = -5; // oC_Cam8a_Button_Archie
	global.__objectDepths[57] = -5; // oC_Cam8b_Button_No
	global.__objectDepths[58] = -5; // oC_Cam9_Button_No
	global.__objectDepths[59] = -5; // oC_Cam10_Button_No
	global.__objectDepths[60] = -1; // oArchieDoor
	global.__objectDepths[61] = -1; // oSwiftyDoor
	global.__objectDepths[62] = -1; // oGreenyDoor


	global.__objectNames[0] = "oFadeIn_Creator";
	global.__objectNames[1] = "oFadeIn";
	global.__objectNames[2] = "oFadeToNextRoom";
	global.__objectNames[3] = "oScreenFlashCreator";
	global.__objectNames[4] = "oScreenFlash";
	global.__objectNames[5] = "oMM_Background";
	global.__objectNames[6] = "oMM_Overlay";
	global.__objectNames[7] = "oMM_Static";
	global.__objectNames[8] = "oMM_StaticBar_Small";
	global.__objectNames[9] = "oMM_StaticBar_Large";
	global.__objectNames[10] = "oMM_StaticBar_Barrier";
	global.__objectNames[11] = "oMM_NewGame";
	global.__objectNames[12] = "oMM_NewGame_Not";
	global.__objectNames[13] = "oMM_Archie_Menu";
	global.__objectNames[14] = "oM_WarningScreen";
	global.__objectNames[15] = "oM_Newspaper";
	global.__objectNames[16] = "oM_Night1_Screen";
	global.__objectNames[17] = "oC_Computer_Screen";
	global.__objectNames[18] = "oG_Office";
	global.__objectNames[19] = "oG_LightButton1";
	global.__objectNames[20] = "oG_Darkness1";
	global.__objectNames[21] = "oG_DoorButton_Off1";
	global.__objectNames[22] = "oG_DoorButton_On1";
	global.__objectNames[23] = "oG_Door_Open1";
	global.__objectNames[24] = "oG_Door_Closed1";
	global.__objectNames[25] = "oG_Door_Opening1";
	global.__objectNames[26] = "oG_Door_Closing1";
	global.__objectNames[27] = "oG_LightButton2";
	global.__objectNames[28] = "oG_Darkness2";
	global.__objectNames[29] = "sG_DoorButton_Off2";
	global.__objectNames[30] = "oG_DoorButton_On2";
	global.__objectNames[31] = "oG_Door_Open2";
	global.__objectNames[32] = "oG_Door_Closed2";
	global.__objectNames[33] = "oG_Door_Opening2";
	global.__objectNames[34] = "oG_Door_Closing2";
	global.__objectNames[35] = "oC_CamScreen";
	global.__objectNames[36] = "oC_CamBar_Off";
	global.__objectNames[37] = "oC_CamBar_On";
	global.__objectNames[38] = "oC_CamBar_Still";
	global.__objectNames[39] = "oC_CamFlip_Up";
	global.__objectNames[40] = "oC_CamFlip_Down";
	global.__objectNames[41] = "oC_CameraFlash";
	global.__objectNames[42] = "oC_CamStatic";
	global.__objectNames[43] = "oC_CamFrame";
	global.__objectNames[44] = "oC_CamMap";
	global.__objectNames[45] = "oC_Cam1_Button_No";
	global.__objectNames[46] = "oC_Cam1_Button_Archie";
	global.__objectNames[47] = "oC_Cam2_Button_No";
	global.__objectNames[48] = "oC_Cam2_Button_Archie";
	global.__objectNames[49] = "oC_Cam3_Button_No";
	global.__objectNames[50] = "oC_Cam3_Button_Archie";
	global.__objectNames[51] = "oC_Cam4_Button_No";
	global.__objectNames[52] = "oC_Cam5_Button_No";
	global.__objectNames[53] = "oC_Cam6_Button_No";
	global.__objectNames[54] = "oC_Cam7_Button_No";
	global.__objectNames[55] = "oC_Cam8a_Button_No";
	global.__objectNames[56] = "oC_Cam8a_Button_Archie";
	global.__objectNames[57] = "oC_Cam8b_Button_No";
	global.__objectNames[58] = "oC_Cam9_Button_No";
	global.__objectNames[59] = "oC_Cam10_Button_No";
	global.__objectNames[60] = "oArchieDoor";
	global.__objectNames[61] = "oSwiftyDoor";
	global.__objectNames[62] = "oGreenyDoor";


	// create another array that has the correct entries
	var len = array_length_1d(global.__objectDepths);
	global.__objectID2Depth = [];
	for( var i=0; i<len; ++i ) {
		var objID = asset_get_index( global.__objectNames[i] );
		if (objID >= 0) {
			global.__objectID2Depth[ objID ] = global.__objectDepths[i];
		} // end if
	} // end for


}

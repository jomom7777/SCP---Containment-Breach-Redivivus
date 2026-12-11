// SCP - Containment Breach: REDIVIVUS
// Using SCP - Containment Breach Community Preservation Project API Early Access
// Developed by K2NETIC
// licensed under CC BY-SA 3.0 Unported (assets) and GNU AGPL v3.0 (code), view ../LICENSE for more info

using namespace CB;
using namespace B3D; 
using namespace Steam; // unused as of now (rich presence?)

// // // // // // // // // // // // // // // // // // // // // // // // // // // // // // // // // // // // // /

Achievement Achv005;
Achievement Achv330;
Achievement AchvKuru;

void Hook_Initialize() {
	Achv005 = Achievement::Create("Ornate", true);
	Achv330 = Achievement::Create("Take Two", true);
	Achv005 = Achievement::Create("Cannibal", false);
}

//int Hook_CanUseDoor(Door d, bool showMsg, bool playSFX) {
 //   // The key is secretly also SCP-005!
  //  if (Player::SelectedItem != null && Player::SelectedItem.Template.Name == "scp005") {
  //      return 1;
 //   }
//    return 0;
//}

//bool Hook_Use914(CB::Item item, CB::SCP914::Setting setting, float x, float y, float z) {
//    if (item.Template.Name.Substring(0, 3) == "key6" && setting == CB::SCP914::Setting::VeryFine) {
 //       Item::Create("scp005", x, y, z);
 //       item.Remove();
 //       return true;
//    }
//    return false;
//}

advdebug = true

bool Hook_DrawLoading(int percentage, bool isShortLoading) {
	if (advdebug == true) {
    	B3D::Text(0, 0, "CB-RED is installed and main.as is working.", 5, 5);
	}
}

bool Hook_ExecuteConsoleCommand(string cmd) {
    if (cmd == "ping") {
        Console::CreateMessage("Pong!");
        return true;
    }
	if (cmd == "!advanceddebug") {
		advdebug = true;
		Console::CreateMessage("enabled debug");
		return true;
	}
    return false;
}

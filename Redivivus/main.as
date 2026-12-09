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

int Hook_CanUseDoor(Door d, bool showMsg, bool playSFX) {
    // The key is secretly also SCP-005!
    if (Player::SelectedItem != null && Player::SelectedItem.Template.Name == "scp005") {
        return 1;
    }
    return 0;
}

bool Hook_Use914(CB::Item item, CB::SCP914::Setting setting, float x, float y, float z) {
    if (item.Template.Name.Substring(0, 3) == "key6" && setting == CB::SCP914::Setting::VeryFine) {
        Item::Create("scp005", x, y, z);
        item.Remove();
        return true;
    }
    return false;
}



bool Hook_LoadEntities() {

}

bool Hook_DrawLoading(int percentage, bool isShortLoading) {
    B3D::Text(0, 0, "CB-RED is installed and main.as is working.", 5, 5);
    return false;
}// SCP - Containment Breach: REDIVIVUS
// Using SCP - Containment Breach Community Preservation Project API Early Access
// Developed by K2NETIC
// licensed under CC BY-SA 3.0 Unported (assets) and GNU AGPL v3.0 (code), view ../../LICENSE for more info

using namespace CB;
using namespace B3D; 
using namespace Steam; // unused as of now (rich presence?)

/ // // // // // // // // // // // // // // // // // // // // // // // // // // // // // // // // // // // // /

Achievement Achv005;
Achievement Achv330;
Achievement AchvKuru;

void Hook_Initialize() {
	Achv005 = Achievement::Create("Ornate", true);
	Achv330 = Achievement::Create("Take Two", true);
	Achv005 = Achievement::Create("Cannibal", false);
}

int Hook_CanUseDoor(Door d, bool showMsg, bool playSFX) {
    // The key is secretly also SCP-005!
    if (Player::SelectedItem != null && Player::SelectedItem.Template.Name == "scp005") {
        return 1;
    }
    return 0;
}

bool Hook_Use914(CB::Item item, CB::SCP914::Setting setting, float x, float y, float z) {
    if (item.Template.Name.Substring(0, 3) == "key6" && setting == CB::SCP914::Setting::VeryFine) {
        Item::Create("scp005", x, y, z);
        item.Remove();
        return true;
    }
    return false;
}

bool Hook_LoadEntities() {
// halloween
	BonePickUp = CB::Sound::Load("SFX\\Halloween\\BonePickUp.ogg");
	LollipopEat = CB::Sound::Load("SFX\\Halloween\\LollipopEat.ogg");
	LollipopTeleport = CB::Sound::Load("SFX\\Halloween\\LollipopTeleport.ogg");
	deathwhistle = CB::Sound::Load("SFX\\Halloween\\deathwhistle.ogg");

	EndingB1.ogg = CB::Sound::Load("SFX\\Ending\\EndingB1.ogg"); // restoring cut content?

	Confetti = B3D::Texture::Create("GFX\\bd\\Confetti.png");
	Confetti1 = B3D::Texture::Create("GFX\\bd\\Confetti1.png");
	Confetti2 = B3D::Texture::Create("GFX\\bd\\Confetti2.png");
	Confetti3 = B3D::Texture::Create("GFX\\bd\\Confetti3.png");
	Confetti4 = B3D::Texture::Create("GFX\\bd\\Confetti4.png");
	Confetti5 = B3D::Texture::Create("GFX\\bd\\Confetti5.png");

	PumpkinOverlay = B3D::Texture::Create("GFX\\Halloween\\PumpkinOverlay.png");
	PumpkinOverlaySCP = B3D::Texture::Create("GFX\\Halloween\\PumpkinOverlaySCP.png")
	blinkmortal = B3D::Texture::Create("GFX\\Halloween\\blinkmortal.pd");
	handsymbol_stump = B3D::Texture::Create("GFX\\Halloween\\handsymbol_stump.SCALE");
	handsymbol_stump2 = B3D::Texture::Create("GFX\\Halloween\\handsymbol_stump.png");

	106bones = B3D::Texture::Create("GFX\\npcs\\Halloween\\106bones.png")
	860_diffuse = B3D::Texture::Create("GFX\\npcs\\Halloween\\860_diffuse.png");;
	860_leaf = B3D::Texture::Create("GFX\\npcs\\Halloween\\860_leaf.png");
	SCP066Eyes = B3D::Texture::Create("GFX\\npcs\\Halloween\\SCP066Eyes.png");
	SCP066jelly = B3D::Texture::Create("GFX\\npcs\\Halloween\\SCP066jelly.png");
	jell066 = B3D::Mesh::Create("GFX\\npcs\\Halloween\\jell066.b3d");
	oldmaneyes = B3D::Texture::Create("GFX\\npcs\\Halloween\\oldmaneyes.png");
	pumpkinmonster = B3D::Mesh::Create("GFX\\npcs\\Halloween\\pumpkinmonster.b3d");
	skinned106 = B3D::Mesh::Create("GFX\\npcs\\Halloween\\skinned106.b3d");
}

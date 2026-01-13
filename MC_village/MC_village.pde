//block png website: https://mcasset.cloud/1.21/assets/minecraft/textures/block
//fun : crystal thing on roof or smth hangin from the roof
// mushrooms randomly scatter
// checklist: random mushroom at random location, random trees at random location, background in the house


PImage oakPlank;
PImage cherryLog;
PImage sprucePlank;
PImage spruceLog;
PImage spruceTrapdoor;
PImage deepslateBrick;
PImage barrel;
PImage topDoor;
PImage bottomDoor;
PImage glass;
PImage grassFloor;
PImage oakTrapdoor;
PImage lantern;
PImage enderHead;

//flower grow on ground
PImage blueFlower;
//flower on house
PImage cherrySapling;
PImage roseBush;
PImage orangeFlower;
PImage whiteFlower;
PImage allium;
PImage purpleFlower;
int x;
int y;

PImage bed;



PImage[] housePlantType;
int r;

// other plants
PImage beetroot;
PImage carrot;
PImage berry;
PImage azalea;
PImage mushroom;
PImage potato;
PImage grass;
PImage azure;

PImage [] groundPlantType;
int cx;
int cy;


PImage oakLeaf;
PImage flowerLeaf;
PImage cherryLeaf;

PImage [] treeLeafType;


PImage vine;


PImage painting1;
PImage painting2;
PImage painting3;
PImage painting4;
PImage [] paintingType;

PImage star1;
PImage star2;
PImage star3;
PImage star4;
PImage [] starType;

//-------

int s = 40;

void setup() {
  size(1700, 1000);
  oakPlank = loadImage("oak_planks.png");
  spruceLog = loadImage("spruce_log.png");
  sprucePlank = loadImage ("spruce_planks.png");
  spruceTrapdoor = loadImage ("spruce_trapdoor.png");
  oakTrapdoor = loadImage ("oak_trapdoor.png");
  deepslateBrick = loadImage ("deepslate_bricks.png");
  topDoor = loadImage ("spruce_door_top.png");
  bottomDoor = loadImage ("spruce_door_bottom.png");
  barrel = loadImage ("barrel_side.png");
  cherryLog = loadImage ("cherrylog.png");
  flowerLeaf = loadImage ("flowering_azalea_leaves.png");
  glass = loadImage ("glass.png");
  grassFloor = loadImage ("grass_block_side.png");
  blueFlower = loadImage ("cornflower.png");
  lantern = loadImage ("lantern.png");
  oakLeaf = loadImage ("oakleaf.png");
  enderHead = loadImage ("enderhead.png");
  cherrySapling = loadImage ("cherry_sapling.png");
  roseBush = loadImage ("rose_bush_top.png");
  allium = loadImage ("allium.png");
  orangeFlower = loadImage ("orange_tulip.png");
  whiteFlower = loadImage ("azure_bluet.png");
  purpleFlower = loadImage ("lilac_top.png");
  berry = loadImage ("sweet_berry_bush_stage3.png");
  beetroot = loadImage ("beetroots_stage3.png");
  carrot = loadImage ("carrots_stage3.png");
  azalea = loadImage ("azalea_plant.png");
  mushroom =  loadImage ("crimson_fungus.png");
  potato = loadImage ("potatoes_stage3.png");
  grassFloor = loadImage ("green_concrete_powder.png");
  grass = loadImage ("Tall_Grass.png");
  azure = loadImage ("azure_bluet.png");
  vine = loadImage("cave_vines_lit.png");
  cherryLeaf = loadImage ("cherry_leaves.png");
  bed = loadImage ("bed.png");

  //paintings
  painting1 = loadImage ("Void_29_JE1_BE1.png");
  painting2 = loadImage ("Wither_29_JE1_BE1.png");
  painting3 = loadImage ("MCpainting1.png");
  painting4 = loadImage ("MCpainting2.png");

  //stars
  star1 =  loadImage ("star1.png");
  star2 =  loadImage ("star2.png");
  star3 =  loadImage ("star3.png");
  star4 =  loadImage ("star4.png");

  drawPicture (width/2, height/2);
}





void drawBackground (int x, int y) {
  background (#030690);
  while (x <= width) {
    image (grassFloor, x, y, s, s );
    y = y+40;
    if (y >= height) {
      image (grassFloor, x, y, s, s);
      x = x+40;
      y = height/2;
    }
  }
  for (int i = 0; i < 70; i = i + 1) {// i is just a variable within the {}, just a "number of times" in this case; (starts, range, increase/decrease thing)
   pushMatrix ();
   rotate (int (random (-PI/2, PI/2)));
    drawStar (int(random(0, 1701)), int(random(0, 450)));
     popMatrix ();
  }
}


void drawPicture (int x, int y) {
  drawBackground (0, height/2);

  for (int i = 0; i < 100; i = i + 1) {// i is just a variable within the {}, just a "number of times" in this case; (starts, range, increase/decrease thing)
    drawGroundPlant (int(random(0, 1701)), int(random(500, 1001)));
  }


 
drawHouse (int(random(0, 1400)), int(random(500, 680))); 
drawHouse (int(random(0, 1400)), int(random(680, 850)));
drawHouse (int(random(0, 1400)), int(random(870, 1001)));


  for (int i=0; i<4; i = i +1) {
    drawTree (int(random(100, 1600)), int(random(300, 800)));
  }
}

void drawHouse (int x, int y) {
  pushMatrix ();
  translate (x, y);
  drawDoor (0, 0);
  drawInnerWall (0, 0);
  drawInterior (0, 0);
  drawWindow (0, 0);
  drawWall (0, 0);
  drawHousePlant(0, 0);
  popMatrix();
}

void drawStar (int x, int y) {
  starType = new PImage [4];

  starType [0] = star1;
  starType [1] = star2;
  starType [2] = star3;
  starType [3] = star4;

  r = int (random(0, 4));
  image (starType[r], x, y, int(random(1, 30)), int(random(1, 30)));
}


void drawTree (int x, int y) {
  pushMatrix ();
  translate (x, y); //location not perm
  drawTreetrunk (int(random(40, 120)), int(random(160, 280)));
  for (int i=0; i<70; i = i +1) {
    drawTreeLeaf (int(random(0, 200)), int(random(0, 150)));
  }
  popMatrix();
}


void drawTreeLeaf (int x, int y) {
  image(cherryLeaf, x, y, s, s);
}

void drawTreetrunk (int x, int y) {
  while (y >= 120 && y <= 320) {
    image (cherryLog, x, y, s, s);
    y = y - 40;
  }
}




//house parts functions
void drawDoor (int x, int y) {
  image (bottomDoor, x, y+40, s, s);
  image (topDoor, x, y, s, s);
}

void drawWindow (int x, int y) {
  int wx = x + 80;
  int wy = y - 40;

  while (wx <= x+120) {
    image (glass, wx, wy, s, s );
    wy = wy+40;
    if (wy >= y+40) {
      image (glass, wx, wy, s, s);
      wx = wx+40;
      wy = y - 40;
    }
  }
}


void drawInterior (int x, int y) { ///fix painting!!!!!!!
  image (bed, x+60, y-60, 120, 160);

  paintingType = new PImage[4]; // this amount plants in total below

  paintingType[0] = painting1; // starts from 0
  paintingType[1] = painting2;
  paintingType[2] = painting3;
  paintingType[3] = painting4;


  r = int(random(0, 4));   // pick 0 to 3 (4 not included); whole number
  image(paintingType[r], x+85, y-35, 75, 75);
}

void drawInnerWall (int x, int y) {// same as the window
  int wx = x + 80;
  int wy = y - 40;

  while (wx <= x+120) {
    image (sprucePlank, wx, wy, s, s );
    wy = wy+40;
    if (wy >= y+40) {
      image (sprucePlank, wx, wy, s, s);
      wx = wx+40;
      wy = y - 40;
    }
  }
}




void drawHousePlant(int x, int y) {//on the house
  housePlantType = new PImage[7]; // this amount plants in total below

  housePlantType[0] = blueFlower; // starts from 0
  housePlantType[1] = cherrySapling;
  housePlantType[2] = roseBush;
  housePlantType[3] = orangeFlower;
  housePlantType[4] = allium;
  housePlantType [5] =  whiteFlower;
  housePlantType [6] = purpleFlower;

  r = int(random(0, 7));   // pick 0 to 6 (7 not included); whole number
  image(housePlantType[r], x-40, y, s, s);
}




void drawGroundPlant (int x, int y) {
  groundPlantType = new PImage[7];

  groundPlantType [0] = beetroot;
  groundPlantType [1] = carrot;
  groundPlantType [2] = berry;
  groundPlantType [3] = grass;
  groundPlantType [4] = mushroom;
  groundPlantType [5] = potato;
  groundPlantType [6] = azure;


  r = int(random(0, 7));   // pick 0 to 6 (7 not included); whole number
  image(groundPlantType[r], x, y, s, s);
}



void drawWall (int x, int y) {
  image (spruceLog, x-40, y, s, s );
  image (spruceLog, x-40, y-40, s, s);
  image (spruceLog, x-40, y+40, s, s );
  image (grassFloor, x-40, y+40, s, s );
  image (oakTrapdoor, x-40, y+40, s, s );
  //a pillar
  image (spruceLog, x+40, y, s, s );
  image (spruceLog, x+40, y-40, s, s);
  image (spruceLog, x+40, y+40, s, s );


  image (spruceLog, x+160, y, s, s );
  image (spruceLog, x+160, y-40, s, s);
  image (spruceLog, x+160, y+40, s, s );

  image (lantern, x+40, y, s, s );

  image (glass, x, y-40, s, s);

  //image (oakLeaf, x+20, y+10, 80, 80);
  //image (oakLeaf, x+20+40, y+10, 80, 80 );
  //image (oakLeaf, x+20+80, y+10, 80, 80 );
  //image (oakLeaf, x+20+120, y+10, 80, 80 );



  image(deepslateBrick, x-40, y-80, s, s );
  image(deepslateBrick, x, y-80, s, s );
  image(deepslateBrick, x+40, y-80, s, s );
  image(deepslateBrick, x+80, y-80, s, s );
  image(deepslateBrick, x+ 120, y-80, s, s );
  image(deepslateBrick, x+160, y-80, s, s );
}

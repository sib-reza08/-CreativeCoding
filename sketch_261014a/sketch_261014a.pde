// the data i will be collecing is what my mood is during 3 different points in a day, so during 1 day i collect 3 differnt data points.


int numStars = 1000; // instead of looping thousand times, instead i will set a specific amount and assign it to a variable so i can control the speed
float[] starX = new float[numStars]; // stores x position of each star so they can move/twinkle
float[] starY = new float[numStars]; // stores y position of each star so they can be placed as a point
float[] starSpeedX = new float[numStars]; // very slow sideways drift for each star
float[] starSpeedY = new float[numStars]; // very slow up/down drift for each star
float[] starPhase = new float[numStars]; // offsets each star's twinkle timing so they don't all blink together
float[] starSize = new float[numStars]; // slight size variation across stars
//Constellations moodLines; // the variable i will use for the lines, (the weight and transparency)
int moodStarCount; // a global variable that will be called later on to calculate the total amount of depicted mood stars on screen to be then printed out when a key is pressed.

// colour key for my moods, stored as a 3d array: [colour][0 = mood range, 1 = rgb colour][values]
int[][][] moodKey = {
  { {1, 4},  {255, 0, 0} },    // moods 1-4 are red
  { {5, 7},  {255, 191, 0} },  // moods 5-7 are amber
  { {8, 10}, {0, 255, 0} }     // moods 8-10 are green
};


String[] Day = {"Day 1", "Day 2","Day 3","Day 4","Day 5","Day 6","Day 7","Day 8","Day 9","Day 10","Day 11","Day 12","Day 13","Day 14","Day 15","Day 16","Day 17","Day 18","Day 19","Day 20","Day 21","Day 22",
                "Day 23","Day 24","Day 25","Day 26","Day 27","Day 28","Day 29", "Day 30", "Day 31", "Day 32", "Day 33", "Day 34"};
                
String[] dayTime = {"Morning", "Midday", "Evening"};


int[][] moodData = { {7,6,8}, {4,3,2}, {5,6,4}, {7,8,9}, {6,5,4}, {1,5,6}, {10,8,7}, {6,5,8},
                     {7,5,4}, {6,5,1}, {8,9,1}, {5,3,5}, {4,6,7}, {8,5,4}, {5,5,4}, {5,6,7},
                     {9,5,7}, {5,6,6}, {5,6,4}, {8,2,1}, {6,7,8}, {9,6,5}, {5,6,6}, {6,6,6},
                     {5,5,10}, {10,9,8}, {9,9,9}, {7,8,9}, {7,10,8}, {6,10,7}, {6,8,1},
                     {2,5,6}, {7,5,4}, {2,3,5} };
                     
int[][] moodStar = new int[34][3]; // This will store which star represents each day/time mood reading
int[] starMood = new int[numStars]; // the mood value a star will represent
 

void setup() {
  size(1440, 900);
  surface.setLocation(200,50); // this will set my sketch window when i run my code to always open in the center of the screen (on my screen at home, idk about screens elsewhere...)
  background(0); //sets the background to black
  
  buildConstellations(); // initial canvas set up
  //moodLines =  new Constellations(100, 1); // transparency of line is at 100, so not that transparent, and not that opaque, and the line will be 1 pixel thick, so its not that fat.

}
void draw() {
  // runs the code at 60 frames a second... hopefully
  
  background(0); // clears previous frame so moving/twinkling stars don't leave trails
  //moodLines.display(); // displays the lines.
  drawAnimatedStars(); // updates and draws the slower twinkling stars every frame, for now the function does not exist, but i will create it now
}
void buildConstellations() { // this will create my random stars as a background, which will glow aswell for a nice spacey effecet
   for (int i=0; i < numStars; i++) { // will hopefully make the 1000 random stars pop up on screen as a background
      starX[i] = random(width); // choses a random point with a value of 0 till the width set
      starY[i] = random(height);  // choses a random point with a value of 0 till the height set
      starSpeedX[i] = random(-0.01, 0.01); // makes the stars move left and right super super slowly
      starSpeedY[i] = random(-0.01, 0.01); // makes the stars move up and down super super slowly
      starPhase[i] = random(TWO_PI); // this will randomly choose a twinkle cycle for the star
      starSize[i] = random(1, 1); // this will make the stars look distant 
  
 }
 
   
   for (int i = 0; i < numStars; i++) starMood[i] = 0; // this will reset all stars to a value of 0, meaning its not a mood star no more
   
   for (int d = 0  ; d < moodData.length; d++) {  // this will loop through the data values in the moodData array 34 times, since it has 34 elements
       for (int t = 0; t < dayTime.length; t++) { // will loop through the dayTime values 3 times, as it has 3 elements only
           int s = int(random(numStars)); // chooses a random star
           while (starMood[s] != 0) s = int(random(numStars)); // this will loop if the random star it chose is already is already taken. 
           moodStar[d][t] = s; // assigns the data to a star
           starMood[s] = moodData[d][t]; // assigns the star to a mood value
       
       }

   }
   
   moodStarCount = 0; // calling the variable here and setting it to 0
     for (int i = 0; i < numStars; i++) {
       if (starMood[i] != 0) { // this will check to see if the starMood value is is equal to 0 or not, if its not, then it is a star mood, and our variable before will increase by 1.
        moodStarCount++; 
      
     }
   }
}



void drawAnimatedStars() {
  noStroke(); // keeps stars clean without outlines

  for (int i = 0; i < numStars; i++) {
    // this will move star very slowly and wrap around to the other side incase the stars fly off the screen never to be seen again
    starX[i] += starSpeedX[i]; // the speed of the star moving left and right
    starY[i] += starSpeedY[i]; // the speed of the star moving up and down
    if (starX[i] < 0) starX[i] = width;
    if (starX[i] > width) starX[i] = 0;
    if (starY[i] < 0) starY[i] = height;
    if (starY[i] > height) starY[i] = 0;

    // this will create a slow gentle twinkle with no outer glowing
    float twinkle = 0.5 + 0.5 * sin(frameCount * 0.015 + starPhase[i]); // slower sine wave between 0 and 1
    float currentSize = starSize[i] * (0.85 + 0.25 * twinkle);
    float coreAlpha = map(twinkle, 0, 1, 90, 255); // smooth brightness change

    if (starMood[i] == 0) {
      fill(255, coreAlpha);
    } 
    
    else {
      int m = starMood[i]; // the stars mood value from 1-10
      for (int k = 0; k < moodKey.length; k++) {  // will check the colours
        if (m >= moodKey[k][0][0] && m <= moodKey[k][0][1]) { // will check to see if the mood value is in range of 1-10
          fill(moodKey[k][1][0], moodKey[k][1][1], moodKey[k][1][2]); // will use the colours 
          
    
        }
      }
    }
    ellipse(starX[i], starY[i], currentSize, currentSize);             
       
   }
 }


//class Constellations { // the class that will join my points together to form a constellation.

//  int lineAlpha; // this will store how see-through the lines will be
//  float lineWeight; // how thick the line will be
  
//  Constellations(int a, float w) { // you can call this a constructor for the lines, it will run when the constellation is made. (constructor is a type of function that has no return type)
//    lineAlpha = a; // assign the variables to this so we can call them later on much simpler
//    lineWeight = w;
    
//  }
  
//  void display() { // this function will draw the lines hopefully joining the mood stars in order.
//    stroke(255, lineAlpha);
//    strokeWeight(lineWeight);
    
//    int prev = -1; // the minus 1 means no previous star yet, will be used to check if previous stars need joining or not
    
//    for (int d = 0; d < moodData.length; d++) { // will loop through each day, the same loop that was used to assign the colours to the stars in the buildConstellatoins function
//       for (int t = 0; t < dayTime.length; t++) { // loops through the morning, midday, and evening things
//         int s = moodStar[d][t]; // the star for this reading
//         if (prev != -1) {
//           line(starX[prev], starY[prev], starX[s], starY[s]); // joins the previous stars to this star for that constellation effect
//         }
//         prev = s; // this star now becomes the previous star for the nect line
//       }
//    }
//    noStroke(); // turns outlines back off so the stars dont get them
//  }
//}
         
        
  

  
void keyPressed() {
   if (key == 'r' || key == 'R') {
      background(0); // so a bunch of dots dont show up when i press r, (found out the hard way)
      buildConstellations(); // Re-randomizes all star positions on demand for a cooler effect
   } else if (key == 's' || key == 'S') {
      saveFrame("random_mood_constellation.png");
    } else if (key == 'c' || key == 'C') {
      println("Mood stars on Screen: " + moodStarCount);
  }
  
} 
  
  

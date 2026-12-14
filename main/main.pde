// player score
int score = 0;
int totalShotsRemaining = 2;
boolean gameOver = false;
boolean goalScored = false;
// variables for net
float netWidth = 500;
float netHeight = 180;
float netLeft = 150;
float netRight = 650;
float netTop= 20;
float netBottom = 200;

// var for ball
float shotBallOpacity = 255; // main ball opacity
PVector ballPos;
PVector defaultBallPos;
boolean canShoot = true; // can the player shoot
int shotInterval = 60 * 2; // (frame rate * seconds) var to set ball to default
PVector scoreBallDistApart;
PVector scoreBallPos; // left most shown position
PVector defaultScorePos;
float[] scoreBallOpacity = {255, 255, 255};

// score cards (sc) + goalCards (gc) -> same img array different var
PVector scSize;
PVector scPos;
float[] scOpacity = {0, 0, 0}; // base 0 for the score cards
int scVarient;
PImage[] sc;
float gcOpacity;
PVector gcSize;
PVector gcPos;
//var for goalie
float rdnmVarient;
PVector goaliePos;
PImage[] goalieVarients;
int goalieWidth = 60; //
int goalieHeight = 120;

//classes
SoccerBall[] scoreBalls; // the score for player missed/shown
ScoreCards[] scCards;
SoccerNet net;
SoccerBall ball;
Goalie goalie;

// Misc Variables

PVector targetLocation; //where ball should move
boolean hasTarget = false;
void setup() {
  size(800, 400);

  targetLocation = new PVector();
  // vectors
  // ball
  ballPos = new PVector(400, 300);          // ball
  defaultBallPos = new PVector(400, 300);
  //score ball
  scoreBallPos = new PVector(50, 360);
  defaultScorePos = new PVector(50, 360);
  scoreBallDistApart = new PVector(50, 0);
  //goalie
  goaliePos = new PVector(380, 150);
  // sc: -- size = w, h
  scSize = new PVector(120, 80);
  scPos = new PVector(400, 100); // middle of screen

  //arrays

  scoreBalls = new SoccerBall[3];
  scCards = new ScoreCards[3];
  // images
  goalieVarients = new PImage[5];
  sc = new PImage[3];
  /*
   goalie image key
   animation   |   # |
   -------------------------
   goalie Idle       |  0  |
   goalie high left  |  1  |
   goalie low left   |  2  |
   goalie high right |  3  |
   goalie low right  |  4  |
   
   */
  // load each score varient
  for (int i = 0; i < sc.length; i++) {
    sc[i] = loadImage("SC"+i+".png");
  }
  //load each goalie varient
  for (int i = 0; i < goalieVarients.length; i++) {
    goalieVarients[i] = loadImage("goalie" + i + ".png");
  }





  //init classes
  net = new SoccerNet(netLeft, netRight, netTop, netBottom, netWidth, netHeight);
  ball = new SoccerBall(ballPos, defaultBallPos, shotBallOpacity);
  goalie = new Goalie(goaliePos, goalieVarients, goalieWidth, goalieHeight);

  for (int i = 0; i < scoreBalls.length; i++) { // load scoreballs
    scoreBalls[i] = new SoccerBall(scoreBallPos, defaultScorePos, scoreBallOpacity[i]);
    scoreBallPos.add(scoreBallDistApart);
  }
  for (int i = 0; i < sc.length; i++) {

    scCards[i] = new ScoreCards(sc, scPos, scSize);
  }
}





void draw() {
  background(#A5F5FF); // sky colour
  fill(#5AAF5B);
  noStroke();
  rect(0, 200, 800, 400); //grass


  // draw the net;
  net.drawNet();

  // draw the ball;

  ball.drawBall();
  ball.moveBall(targetLocation);
  // draw goalie
  goalie.drawGoalie();
  // draw scoreballs

  for (int i = 0; i< scoreBalls.length; i++) {
    scoreBalls[i].drawBall();
  }
  for (int i = 0; i< scCards.length; i++) {
    scCards[i].setVarient(i);
    scCards[i].displayCard();
  }
  //set ball and goalie pos/size back to og after shot unless no shots left

  //if (hasTarget){


  if (!canShoot && totalShotsRemaining >= 0) {
    if (frameCount % shotInterval == 0) { //after certain # of time
      ball.setDefaultPos();
      goalie.resetGoalie();
      goalie.setVarient(0);
      goalieHeight = 120;
      goalieWidth = 60;
      canShoot = true;

      scCards[0].setOpacity(0);
      ball.reset();
    }
  } else if (totalShotsRemaining < 0) { // end of game
    if (frameCount % shotInterval == 0) { //after certain # of time
      gameOver = true;
      ball.setDefaultPos();
      goalie.resetGoalie();
      goalie.setVarient(0);
      goalieHeight = 120;
      goalieWidth = 60;
      ball.changeOpacity(0);
      scCards[0].setOpacity(0);
      ball.moveBall(defaultBallPos);
      ball.reset();
    }
  }

  hasTarget=false;
  //}
  if (goalScored) {
    scCards[0].setOpacity(255);
    score++;
    goalScored = false;
  }
  if (gameOver == true) {

    if (score > 1) { // win

      scCards[1].setOpacity(255);
      scCards[1].setWidthAndHeight(120, 50);
    } else {  // lose
      scCards[2].setWidthAndHeight(120, 40);
      scCards[2].setOpacity(255);
    }
  }
}




void mousePressed() {
  // checks if player can shoot
  if (canShoot && !gameOver) {
    targetLocation.set(mouseX, mouseY);
    hasTarget = true;

    ball.moveBall(targetLocation); //move ball location to mouse location
    ball.setMovement(true);


    canShoot = false; // stop shooting

<<<<<<< HEAD
     //check if mouse is within net range
    if (mouseX > netLeft+2 && mouseX < netRight+2 && mouseY > netTop+2 && mouseY < netBottom-2) {
=======



    if (mouseX > netLeft+2 && mouseX < netRight+2 && mouseY > netTop+2 && mouseY < netBottom-2) { //check if mouse is within net range
>>>>>>> ball-Animations

      if (goalie.goalSaved()) { // goalie saved the ball

        if (mouseX < width/2) { // ball on left side of net

          if (mouseY < netHeight/2) { // top left


            goalieWidth = 120; //  new width
            goalieHeight = 120; //  new heigh
            goalie.setVarient(1); //set to top varient
            goalie.moveGoalie(mouseX+60, mouseY+15);
          } else { // bottom left

            goalie.setVarient(2); // bottom left varient
            goalieWidth = 120; //  width
            goalieHeight = 80; //  height
            goalie.moveGoalie(mouseX+60, mouseY);
          }
        } else { // right side

          if (mouseY < netHeight/2) { // ball top right

            goalieWidth = 120; // set new width
            goalieHeight = 120; // set new heigh
            goalie.setVarient(3); //set to top right varient
            goalie.moveGoalie(mouseX-60, mouseY+15);
          } else { // not top right

            goalie.setVarient(4); // bottom right
            goalieWidth = 120; // new width
            goalieHeight = 80; // new height
            goalie.moveGoalie(mouseX-60, mouseY);
          }
        }

        println("saved");
      } else { // player scored
<<<<<<< HEAD
<<<<<<< HEAD
        goalie.diveRandom(netLeft, netRight, netTop, netBottom, ballPos);
        scCards[0].setOpacity(255);
        score++;
        
=======
        goalScored = true;
>>>>>>> ball-Animations
=======
        goalScored = true;
>>>>>>> ball-Animations
      }
    } else { //missed the net
      println("missed");
    }
    // REMOVE SCORE BALL
    scoreBalls[totalShotsRemaining].changeOpacity(0);
    totalShotsRemaining--;
    println(totalShotsRemaining);
  } else if (gameOver) {
    resetGame();
  }
}
void resetGame() {

  score = 0;
  totalShotsRemaining = 2;
  gameOver = false;
  goalScored = false;
  canShoot = true;
  hasTarget = false;


  targetLocation.set(defaultBallPos);
  ball.setDefaultPos();
  ball.reset();
  ball.setMovement(false);
  ball.changeOpacity(255);


  goalie.resetGoalie();
  goalie.setVarient(0);
  goalieWidth = 60;
  goalieHeight = 120;


  for (int i = 0; i < scoreBalls.length; i++) {
    scoreBalls[i].changeOpacity(255);
  }


  for (int i = 0; i < scCards.length; i++) {
    scCards[i].setOpacity(0);
  }
}

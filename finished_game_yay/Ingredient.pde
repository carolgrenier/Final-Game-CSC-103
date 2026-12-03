class Ingredient {
  int x, y, speed;
  String name;

  Ingredient() {
    reset();
  }

  void reset() {
    x = int(random(20, width - 20));
    y = 0;
    speed = int(random(3, 7));
    name = names[int(random(names.length))];
  }

  void move() {
    y += speed;
    if (y > height) {
      reset();
    }
  }

  void render() {
    

    if (name.equals("pickles")) {

      imageMode(CENTER);
      pickles.moveing(x, y, 100, 100);
    }
    if (name.equals("bun")) {

      imageMode(CENTER);
      bun.moveing(x, y, 180, 180);
    }
       if (name.equals("chese")) {

      imageMode(CENTER);
      chese.moveing(x, y, 180, 180);
    }
      if (name.equals("meat")) {

      imageMode(CENTER);
      meat.moveing(x, y, 180, 180);
    }
    if (name.equals("sock")) {

      imageMode(CENTER);
      sock.moveing(x, y, 100, 100);
    }
    if (name.equals("lettuce")) {

      imageMode(CENTER);
      lettuce.moveing(x, y, 100, 100);
    }
  }

  boolean hit(Player p) {
    // catchSound.amp(0.5);
    //  catchSound.play();

    /// return x > p.x && x < p.x + p.w
    ////   && y + 20 > p.y ;


    if (x > p.x && x < p.x + p.w
      && y + 20 > p.y) {
      catchSound.amp(0.5);
      catchSound.play();

      // if you collide with the correct ingredient
      if (name.equals(goal[goalIndex])){
        print("yay");
        if (goalIndex < goal.length-1) {
          goalIndex++;
          // score goes up
          success=success+20;
        }
        else {
          gameState = 2;
          
        }
      }
      else {
        print("sad");
         // score goes down
         success=success-5;
      }
      
      if(name.equals("sock")){
       success=success-5;
      }
      
      if(stackCount<stack.length){
      stack[stackCount]=name;
      stackCount++;
      }
      
      success = constrain(success, 0, 100);

      return true;
    }

    return false;
  }
}

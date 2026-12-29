# The game

![the loading screen](imagenes/pantalla_carga.png)

You run a **stagecoach** across the Old West, from post to post. There are two men on it: the **driver** holds the reins and the **gunman** shoots from the roof. Bandits attack on foot and on horseback, and the road is full of potholes.

There are **four stages**, each longer than the last. At the end of each one is the [staging post](THE-ENDING.html), where the horses are changed.

![a game](imagenes/partida.gif)

*Played with the keys.*

## The keys

| | |
|---|---|
| Up and down | **Q** and **A** |
| Left and right | **O** and **P** |
| Shoot, or lie down | **SPACE** |
| Change seats | **C**, only when one man is left |

**Do not touch H**: [it hangs the game](SECRETS-AND-BUGS.html).

In the menu, **0** starts. **1** is for one player and **2** for two. Either way it asks for keyboard or joystick; you confirm with **RETURN**, which the screen calls ENTER.

![the menu](imagenes/menu.gif)

- **One player:** both men obey you at once. Push right, and the coach goes right and the rifle points right.
- **Two players:** player 1 starts as the driver and player 2 as the gunman. There is only one joystick routine, so one of you uses the keyboard and the other the joystick. On our emulator that is the one in **port 2**.

## The reins

![the coach, the horses and the two men](imagenes/diligencia.png)

The coach moves in all four directions, between the houses and the bottom edge. It never speeds up or slows down: the road always goes by at the same pace.

![driving the coach](imagenes/lleva_el_coche.gif)

*No enemies: the memory has been changed so nobody else turns up.*

## The rifle

The gunman aims in **eight directions**. Swinging the rifle round takes a few steps.

![the eight directions](imagenes/pistolero.png)

![shooting](imagenes/dispara.gif)

*No enemies: the memory has been changed so nobody else turns up.*

- Each press is **one bullet**. There is no autofire: you have to let go and press again.
- If you **keep fire held down**, the gunman **lies down**. Lying down, bullets miss him and potholes do not throw him off.

![lying down](imagenes/se_tumba.gif)

*No enemies: the memory has been changed so nobody else turns up.*

![a bullet goes over him](imagenes/bala_por_encima.gif)

*An enemy bullet has been placed right below the gunman.*

The driver always gets hit: he cannot lie down.

## The lives

They are the blue numbers at the top. Each player has **seven men**, and every finished stage gives each of them **two more**.

When one dies, **a replacement** climbs out of the coach door, and he is always the driver. If the dead man was the gunman, whoever held the reins picks up the rifle.

![the gunman is killed](imagenes/matan_al_pistolero.gif)

*An enemy bullet has been placed right below the gunman.*

![the driver is killed](imagenes/matan_al_cochero.gif)

*An enemy bullet has been placed right below the driver.*

When a player runs out of men, **his seat stays empty**: with no driver the coach does not obey, and with no gunman nobody shoots. With **C**, the man who is left moves from one seat to the other.

![changing seats with C](imagenes/cambio_con_la_c.gif)

*Player 1 has been left with no lives and a bullet right below him. The gunman takes the reins and the coach obeys again.*

The game ends when nobody is left, or when **the coach falls apart** because of the [potholes](THE-ENEMIES.html).

![everyone is dead](imagenes/os_eliminan.gif)

*Each player has been left with his last man, with bullets placed below them.*

## The points

- **7** for each screen of road.
- **50** for each bandit or rider.

The high score starts at 1,000 points.

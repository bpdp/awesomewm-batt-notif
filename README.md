# awesomewm-batt-notif

Battery notification (low and full) for [Awesome window manager](https://awesomewm.org/).

## Version 

```bash
$ awesome --version
awesome v4.3 (Too long)
 • Compiled against Lua 5.3.6 (running with Lua 5.3)
 • D-Bus support: ✔
 • execinfo support: ✔
 • xcb-randr version: 1.6
 • LGI version: 0.9.2
```

## How to use 

Just append the content of the script ``rc.lua`` in this repo at the end of your ``$HOME/.config/awesome/rc.lua`` script.

## The script in action 

Battery low:

![Battery low notification](images/notif-low.png)

Battery full:

![Battery full notification](images/notif-full.png)

## Notes 

Check your battery location. Mine is `/sys/class/power_supply/BAT1/`. You may need to make changes in ``rc.lua`` according to your battery location.

## License

MIT Licanse

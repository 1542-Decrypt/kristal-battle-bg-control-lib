# Battle Background Control
Battle Background Control is a [Kristal](https://kristal.cc) library that allows you to:
* Change battle background color 
`BattleBGControlLib:changeGridColor({R/255, G/255, B/255}, ease_in_time)`
* Enable warp shader for the background 
`BattleBGControlLib:setDistortion(true/false)`
* Control its speed, amplitude, and scroll speed of the background.
`BattleBGControlLib:setDistortionValues(scroll, amplitude, warp_speed, ease_in_time)`

> [!WARNING]
> Your grid image, namely `ui/battle/background` should always be white, otherwise
> you may get unexpected results from `changeGridColor()`.
>
> I have put an example in `sprites/example`. By default it either takes the image from the Kristal engine or
> from your project repository.

Its pretty small but I thought some might find it useful.
To download the lib, just clone it (for those who dont know 🥀)

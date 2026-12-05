# VerGL/render/MeshColor
back to package **[render](../render.md)**

## **Method Overview:**
- **[MeshColor:getColor](#meshcolorgetcolorindex)**<br>
- **[MeshColor:getNextColor](#meshcolorgetnextcolor)**<br>
- **[MeshColor:getSize](#meshcolorgetsize)**<br>
- **[MeshColor:new](#meshcolornew)**<br>

## MeshColor:new(...)

### Description:
creates a new MeshColor<br>
Pre-made Mesh Colors<br>
- MeshColors.MISSING = MeshColor:new(colors.magenta,colors.gray)<br>
- MeshColors.WHITE = MeshColor:new(colors.white,colors.lightGray)<br>
- MeshColors.MAGENTA = MeshColor:new(colors.magenta,colors.pink,colors.purple)<br>
- MeshColors.BLUE = MeshColor:new(colors.blue,colors.cyan,colors.lightBlue)<br>
- MeshColors.YELLOW = MeshColor:new(colors.yellow,colors.orange)<br>
- MeshColors.GREEN = MeshColor:new(colors.green,colors.lime)<br>
- MeshColors.GRAY = MeshColor:new(colors.gray,colors.lightGray)<br>
- MeshColors.BROWN = MeshColor:new(colors.brown,colors.orange)<br>
- MeshColors.RED = MeshColor:new(colors.red,colors.orange)<br>
- MeshColors.BLACK = MeshColor:new(colors.black,colors.gray)<br>
- MeshColors.RAINBOW = one of every color in the game (way to long for this :P)<br>

### Parameters:
- **(number)** ...: a list of `n` colors<br>

### Returns:
- **(MeshColor)** color: a new decal for a mesh<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will cause issues if the provided color isn't a color value<br>
</p>


## MeshColor:getNextColor()

### Description:
retrieves a color from this MeshColor and wraps back around when it reaches the end<br>

### Returns:
- **(number)** color: the next color in the MeshColor<br>


## MeshColor:getColor(index)

### Description:
gets the color at a certain index in the list of colors<br>

### Parameters:
- **(number)** index: any number (will wrap around the list if number is bigger than `#colors`)<br>

### Returns:
- **(number)** color: the color value at the given position<br>


## MeshColor:getSize()

### Description:
retrieves the size of this MeshColor<br>

### Returns:
- **(number)** size: the amount of colors in this MeshColor<br>

---
back to package **[render](../render.md)**
# VerGL/screen/VerGLBuffer
back to package **[screen](../screen.md)**

## **Method Overview:**
- **[VerGLBuffer:blit](#verglbufferblitxycolortextcoltext)**<br>
- **[VerGLBuffer:flip](#verglbufferflipoutputxy)**<br>
- **[VerGLBuffer:getColor](#verglbuffergetcolor)**<br>
- **[VerGLBuffer:getHeight](#verglbuffergetheight)**<br>
- **[VerGLBuffer:getSize](#verglbuffergetsize)**<br>
- **[VerGLBuffer:getTextColor](#verglbuffergettextcolor)**<br>
- **[VerGLBuffer:getWidth](#verglbuffergetwidth)**<br>
- **[VerGLBuffer:new](#verglbuffernewwidthheightcolortextcolor)**<br>
- **[VerGLBuffer:refresh](#verglbufferrefresh)**<br>
- **[VerGLBuffer:refreshColor](#verglbufferrefreshcolor)**<br>
- **[VerGLBuffer:refreshText](#verglbufferrefreshtext)**<br>
- **[VerGLBuffer:refreshTextColor](#verglbufferrefreshtextcolor)**<br>
- **[VerGLBuffer:setBackgroundColor](#verglbuffersetbackgroundcolorcolor)**<br>
- **[VerGLBuffer:setChar0](#verglbuffersetchar0char)**<br>
- **[VerGLBuffer:setChar1](#verglbuffersetchar1xychar)**<br>
- **[VerGLBuffer:setTextColor](#verglbuffersettextcolorcolor)**<br>
- **[VerGLBuffer:supportsDepth](#verglbuffersupportsdepth)**<br>

## VerGLBuffer:new(width,height,color,textColor)

### Description:
creates a new 2D buffer<br>

### Parameters:
- **(number)** width: the width of the buffer<br>
- **(number)** height: the height of the buffer<br>
- **(number|nil)** color: the default background color, defaults to `colors.black`if not provided<br>
- **(number|nil)** textColor: the default text color, defaults to `colors.white`if not provided<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will crash upon rendering if not not provided with a real color values<br>
</p>


## VerGLBuffer:getWidth()

### Description:
retrieves the width of this buffer<br>

### Returns:
- **(number)** width: the width<br>


## VerGLBuffer:getHeight()

### Description:
retrieves the height of this buffer<br>

### Returns:
- **(number)** width: the height<br>


## VerGLBuffer:getSize()

### Description:
retrieves the size of this buffer<br>

### Returns:
- **(number)** width: the width of this buffer<br>
- **(number)** height: the height of this buffer<br>


## VerGLBuffer:getColor()

### Description:
retrieves the color of this buffer<br>

### Returns:
- **(number)** color: the default background color<br>


## VerGLBuffer:getTextColor()

### Description:
retrieves the text color of this buffer<br>

### Returns:
- **(number)** textColor: the default text color<br>


## VerGLBuffer:setBackgroundColor(color)

### Description:
sets the color of this buffer<br>

### Parameters:
- **(number)** color: the new default background color<br>


## VerGLBuffer:setTextColor(color)

### Description:
sets the text color of this buffer<br>

### Parameters:
- **(number)** color: the new default text color<br>


## VerGLBuffer:setChar0(char)

### Description:
sets a character for every pixel<br>

### Parameters:
- **(string)** char: the character you want to cover the buffer with<br>


## VerGLBuffer:setChar1(x,y,char)

### Description:
sets a character for a specific pixel<br>

### Parameters:
- **(number)** x: the X coordinate to put the char at (screen coords)<br>
- **(number)** y: the Y coordinate to put the char at (screen coords)<br>
- **(string)** char: the character you want to put in the buffer<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    x and y have to be in the buffer otherwise it will return<br>
</p>


## VerGLBuffer:supportsDepth()

### Description:
tells you if this buffer supports depth<br>

### Returns:
- **(boolean)** is3D: `false`, i mean its a 2D buffer why would it ever support depth<br>


## VerGLBuffer:refreshColor()

### Description:
sets the background color of all pixels to the default background color<br>


## VerGLBuffer:refreshTextColor()

### Description:
sets the text color of all pixels to the default text color<br>


## VerGLBuffer:refreshText()

### Description:
sets the text of all pixels to a space<br>


## VerGLBuffer:refresh()

### Description:
resets all pixels in the buffer to their original form<br>


## VerGLBuffer:blit(x,y,color,textCol,text)

### Description:
sets a pixel to a desired state<br>

### Parameters:
- **(number)** x: the X coordinate of the pixel you want to write to (screen coords)<br>
- **(number)** y: the Y coordinate of the pixel you want to write to (screen coords)<br>
- **(number)** color: the color you want to set the pixel to<br>
- **(number)** textCol: the color you want to set the pixel's text to<br>
- **(string)** text: a string that will be written to as many pixels as required, uses bold wrapping (will wrap if there isn't enough space)<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    call is skipped if x or y is not in the buffer<br>
</p>


## VerGLBuffer:flip(output, x, y)

### Description:
renders the buffer to the screen<br>

### Parameters:
- **(table)** output: the output peripheral to render to (must be like `term`)<br>
- **(number)** x: the X coord of the point where the buffer starts to render (screen coords)<br>
- **(number)** y: the Y coord of the point where the buffer starts to render (screen coords)<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will throw if the provided output peripheral is not like `term`<br>
</p>

---
back to package **[screen](../screen.md)**
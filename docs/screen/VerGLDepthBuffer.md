# VerGL/screen/VerGLDepthBuffer
back to package **[screen](../screen.md)**

## **Method Overview:**
- **[VerGLDepthBuffer:blit](#vergldepthbufferblitxycolortextcoltextpointz)**<br>
- **[VerGLDepthBuffer:flip](#vergldepthbufferflipoutputxy)**<br>
- **[VerGLDepthBuffer:getColor](#vergldepthbuffergetcolor)**<br>
- **[VerGLDepthBuffer:getDefaultZ](#vergldepthbuffergetdefaultz)**<br>
- **[VerGLDepthBuffer:getHeight](#vergldepthbuffergetheight)**<br>
- **[VerGLDepthBuffer:getSize](#vergldepthbuffergetsize)**<br>
- **[VerGLDepthBuffer:getTextColor](#vergldepthbuffergettextcolor)**<br>
- **[VerGLDepthBuffer:getWidth](#vergldepthbuffergetwidth)**<br>
- **[VerGLDepthBuffer:getZFar](#vergldepthbuffergetzfar)**<br>
- **[VerGLDepthBuffer:new](#vergldepthbuffernewwidthheightzfardefaultzcolortextcolor)**<br>
- **[VerGLDepthBuffer:refresh](#vergldepthbufferrefresh)**<br>
- **[VerGLDepthBuffer:refreshColor](#vergldepthbufferrefreshcolor)**<br>
- **[VerGLDepthBuffer:refreshText](#vergldepthbufferrefreshtext)**<br>
- **[VerGLDepthBuffer:refreshTextColor](#vergldepthbufferrefreshtextcolor)**<br>
- **[VerGLDepthBuffer:setBackgroundColor](#vergldepthbuffersetbackgroundcolorcolor)**<br>
- **[VerGLDepthBuffer:setChar0](#vergldepthbuffersetchar0char)**<br>
- **[VerGLDepthBuffer:setChar1](#vergldepthbuffersetchar1xycharpointz)**<br>
- **[VerGLDepthBuffer:setTextColor](#vergldepthbuffersettextcolorcolor)**<br>
- **[VerGLDepthBuffer:supportsDepth](#vergldepthbuffersupportsdepth)**<br>

## VerGLDepthBuffer:new(width,height,zFar,defaultZ,color,textColor)

### Description:
creates a new 3D buffer<br>

### Parameters:
- **(number)** width: the width of the buffer<br>
- **(number)** height: the height of the buffer<br>
- **(number)** zFar: this is the far clipping plane (original z point for every pixel)<br>
- **(number)** defaultZ: a Z coordinate assign if a `blit` operation is not provided with one<br>
- **(number|nil)** color: the default background color, defaults to `colors.black`if not provided<br>
- **(number|nil)** textColor: the default text color, defaults to `colors.white`if not provided<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will crash upon rendering if not not provided with a real color values<br>
</p>


## VerGLDepthBuffer:getWidth()

### Description:
retrieves the width of this buffer<br>

### Returns:
- **(number)** width: the width<br>


## VerGLDepthBuffer:getHeight()

### Description:
retrieves the height of this buffer<br>

### Returns:
- **(number)** width: the height<br>


## VerGLDepthBuffer:getSize()

### Description:
retrieves the size of this buffer<br>

### Returns:
- **(number)** width: the width of this buffer<br>
- **(number)** height: the height of this buffer<br>


## VerGLDepthBuffer:getColor()

### Description:
retrieves the color of this buffer<br>

### Returns:
- **(number)** color: the default background color<br>


## VerGLDepthBuffer:getTextColor()

### Description:
retrieves the text color of this buffer<br>

### Returns:
- **(number)** textColor: the default text color<br>


## VerGLDepthBuffer:getZFar()

### Description:
retrieves the far clipping plane<br>

### Returns:
- **(number)** zFar: the original depth of every pixel<br>


## VerGLDepthBuffer:getDefaultZ()

### Description:
retrieves the default z distance of pixels<br>

### Returns:
- **(number)** defaultZ: the z point used for `blit` calls that don't define one<br>

### See Also:
- **[VerGLDepthBuffer:blit](#blit)**: the way to write to this buffer<br>


## VerGLDepthBuffer:setBackgroundColor(color)

### Description:
sets the color of this buffer<br>

### Parameters:
- **(number)** color: the new default background color<br>


## VerGLDepthBuffer:setTextColor(color)

### Description:
sets the text color of this buffer<br>

### Parameters:
- **(number)** color: the new default text color<br>


## VerGLDepthBuffer:setChar0(char)

### Description:
sets a character for every pixel<br>

### Parameters:
- **(string)** char: the character you want to cover the buffer with<br>


## VerGLDepthBuffer:setChar1(x,y,char,pointZ)

### Description:
sets a character for a specific pixel<br>

### Parameters:
- **(number)** x: the X coordinate to put the char at (screen coords)<br>
- **(number)** y: the Y coordinate to put the char at (screen coords)<br>
- **(string)** char: the character you want to put in the buffer<br>
- **(number|nil)** pointZ: used for accomplishing depth perception, will use `defaultZ` if not provided (to enable 2D assets in 3D space)<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    x and y have to be in the buffer otherwise it will return<br>
</p>


## VerGLDepthBuffer:supportsDepth()

### Description:
tells you if this buffer supports depth<br>

### Returns:
- **(boolean)** is3D: `true`, i mean its a 3D buffer of course it supports depth, that's its only purpose<br>


## VerGLDepthBuffer:refreshColor()

### Description:
sets the background color of all pixels to the default background color<br>


## VerGLDepthBuffer:refreshTextColor()

### Description:
sets the text color of all pixels to the default text color<br>


## VerGLDepthBuffer:refreshText()

### Description:
sets the text of all pixels to a space<br>


## VerGLDepthBuffer:refresh()

### Description:
resets all pixels in the buffer to their original form<br>


## VerGLDepthBuffer:blit(x,y,color,textCol,text,pointZ)

### Description:
sets a pixel to a desired state<br>

### Parameters:
- **(number)** x: the X coordinate of the pixel you want to write to (screen coords)<br>
- **(number)** y: the Y coordinate of the pixel you want to write to (screen coords)<br>
- **(number)** color: the color you want to set the pixel to<br>
- **(number)** textCol: the color you want to set the pixel's text to<br>
- **(string)** text: a string that will be written to as many pixels as required, uses bold wrapping (will wrap if there isn't enough space)<br>
- **(number|nil)** pointZ: used for accomplishing depth perception, will use `defaultZ` if not provided (to enable 2D assets in 3D space)<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    call is skipped if x or y is not in the buffer<br>
</p>


## VerGLDepthBuffer:flip(output, x, y)

### Description:
renders the buffer to the screen<br>

### Parameters:
- **(table)** output: the output peripheral to render to (must be like `term`)<br>
- **(number)** x: the X coord of the point where the buffer starts to render (screen coords)<br>
- **(number)** y: the Y coord of the point where the buffer starts to render (screen coords)<br>

---
back to package **[screen](../screen.md)**
# VerGL/screen/VerGLWindow
back to package **[screen](../screen.md)**

## **Method Overview:**
- **[VerGLWindow:changeBuffer](#verglwindowchangebufferwidthheightcolortextcolor)**<br>
- **[VerGLWindow:changeBuffer3D](#verglwindowchangebuffer3dwidthheightzfardefaultzcolortextcolor)**<br>
- **[VerGLWindow:flipBuffer](#verglwindowflipbuffer)**<br>
- **[VerGLWindow:getBuffer](#verglwindowgetbuffer)**<br>
- **[VerGLWindow:getHeight](#verglwindowgetheight)**<br>
- **[VerGLWindow:getSize](#verglwindowgetsize)**<br>
- **[VerGLWindow:getWidth](#verglwindowgetwidth)**<br>
- **[VerGLWindow:getX](#verglwindowgetx)**<br>
- **[VerGLWindow:getY](#verglwindowgety)**<br>
- **[VerGLWindow:new](#verglwindownewxywidthheightoutputcolortextcolor)**<br>
- **[VerGLWindow:new3D](#verglwindownew3dxywidthheightzfardefaultzoutputcolortextcolor)**<br>
- **[VerGLWindow:refreshBuffer](#verglwindowrefreshbuffer)**<br>
- **[VerGLWindow:setBuffer](#verglwindowsetbufferbuffer)**<br>
- **[VerGLWindow:setPos](#verglwindowsetposxy)**<br>
- **[VerGLWindow:supportsDepth](#verglwindowsupportsdepth)**<br>
- **[VerGLWindow:toVerGLCoords](#verglwindowtoverglcoordsxinyin)**<br>

## VerGLWindow:new(x, y, width, height, output, color, textColor)

### Description:
creates a new VerGLWindow which tells VerGL where the buffer should be and where to output it<br>

### Parameters:
- **(number)** x: the X coordinate of the window's origin (upper left corner)<br>
- **(number)** y: the the Y coordinate of the window's origin (upper left corner)<br>
- **(number)** width: the width of the window<br>
- **(number)** height: the height of the window<br>
- **(table|nil)** output: the peripheral the window should render to (has to be align with `term.redirect` call), defaults to `term` if not provided<br>
- **(number|nil)** color: the default background color of the rendered window, defaults to `colors.black` if not provided<br>
- **(number|nil)** textColor: the default text color of the rendered window, defaults to `colors.white` if not provided<br>

### Returns:
- **(VerGLWindow)** window: a window made for 2D rendering<br>

### See Also:
- **[VerGLBuffer](VerGLBuffer)**: the buffer used here<br>


## VerGLWindow:new3D(x, y, width, height, zFar, defaultZ, output, color, textColor)

### Description:
creates a new VerGLWindow which tells VerGL where the buffer should be and where to output it<br>

### Parameters:
- **(number)** x: the X coordinate of the window's origin (upper left corner)<br>
- **(number)** y: the the Y coordinate of the window's origin (upper left corner)<br>
- **(number)** width: the width of the window<br>
- **(number)** height: the height of the window<br>
- **(number)** zFar: this is the far clipping plane (original z point for every pixel)<br>
- **(number)** defaultZ: a Z coordinate assign if a `blit` operation is not provided with one<br>
- **(table|nil)** output: the peripheral the window should render to (has to be align with `term.redirect`), defaults to `term` if not provided<br>
- **(number|nil)** color: the default background color of the rendered window, defaults to `colors.black` if not provided<br>
- **(number|nil)** textColor: the default text color of the rendered window, defaults to `colors.white` if not provided<br>

### See Also:
- **[VerGLDepthBuffer](VerGLDepthBuffer)**: the 3D buffer used here<br>


## VerGLWindow:getWidth()

### Description:
gets the width of this window<br>

### Returns:
- **(number)** width: the current width of this window<br>


## VerGLWindow:getHeight()

### Description:
gets the height of this window<br>

### Returns:
- **(number)** height: the current height of this window<br>


## VerGLWindow:getSize()

### Description:
gets the size of this window<br>

### Returns:
- **(number)** width: the current width of this window<br>
- **(number)** height: the current height of this window<br>


## VerGLWindow:getX()

### Description:
gets the X coord of this window<br>

### Returns:
- **(number)** x: this window's x coord<br>


## VerGLWindow:getY()

### Description:
gets the X coord of this window<br>

### Returns:
- **(number)** y: this window's x coord<br>


## VerGLWindow:setPos(x, y)

### Description:
sets the position of this window<br>

### Parameters:
- **(number)** x: the new X coord of this window<br>
- **(number)** y: the new X coord of this window<br>


## VerGLWindow:getBuffer()

### Description:
retrieves the buffer of this VerGLWindow<br>

### Returns:
- **(VerGLBuffer|VerGLDepthBuffer|BufferObject)** buffer: this window's buffer<br>

### See Also:
- **[VerGLBuffer](VerGLBuffer)**: the default screen buffer of VerGL<br>
- **[VerGLDepthBuffer](VerGLDepthBuffer)**: VerGL's default 3D screen buffer<br>


## VerGLWindow:setBuffer(buffer)

### Description:
sets the buffer of this VerGLWindow<br>

### Parameters:
- **(VerGLBuffer|VerGLDepthBuffer|BufferObject)** buffer: the new buffer of this window (has to be align with `term.redirect`)<br>

### See Also:
- **[VerGLBuffer](VerGLBuffer)**: the default screen buffer of VerGL<br>
- **[VerGLDepthBuffer](VerGLDepthBuffer)**: VerGL's default 3D screen buffer<br>


## VerGLWindow:changeBuffer(width, height, color, textColor)

### Description:
sets the new buffer of this VerGLWindow<br>

### Parameters:
- **(number)** width: the new width of the window<br>
- **(number)** height: the new height of this window<br>
- **(number)** color: the new background color of this window, defaults to `colors.black` if not provided<br>
- **(number)** textColor: the new text color of this window, defaults to `colors.white` if not provided<br>

### See Also:
- **[VerGLWindow:changeBuffer3D](#changeBuffer3D)**: called if the current buffer supports depth<br>
- **[VerGLBuffer](VerGLBuffer)**: the default screen buffer of VerGL<br>


## VerGLWindow:changeBuffer3D(width, height, zFar, defaultZ, color, textColor)

### Description:
sets the new buffer of this VerGLWindow<br>

### Parameters:
- **(number)** width: the new width of the window<br>
- **(number)** height: the new height of this window<br>
- **(number)** zFar: this is the far clipping plane (original z point for every pixel)<br>
- **(number)** defaultZ: a Z coordinate assign if a `blit` operation is not provided with one<br>
- **(number)** color: the new background color of this window, defaults to `colors.black` if not provided<br>
- **(number)** textColor: the new text color of this window, defaults to `colors.white` if not provided<br>


## VerGLWindow:toVerGLCoords(xIn,yIn)

### Description:
converts screen coords to this window's VerGL coords<br>

### Parameters:
- **(number)** xIn: the X coord on screen<br>
- **(number)** yIn: the Y coord on screen<br>

### Returns:
- **(number)** VerGLX: the corresponding X coord in this window<br>
- **(number)** VerGLY: the corresponding Y coord in this window<br>


## VerGLWindow:supportsDepth()

### Description:
tells you if this buffer is a 3D buffer<br>

### Returns:
- **(boolean)** is3D: `true` if the buffer supports Z comparison<br>


## VerGLWindow:refreshBuffer()

### Description:
resets the window's buffer for the next frame<br>


## VerGLWindow:flipBuffer()

### Description:
renders the window to the screen<br>

---
back to package **[screen](../screen.md)**
# VerGL/render/ColorMatrix
back to package **[render](../render.md)**

## **Method Overview:**
- **[ColorMatrix:fromJson](#colormatrixfromjsonjsontbl)**<br>
- **[ColorMatrix:getHeight](#colormatrixgetheight)**<br>
- **[ColorMatrix:getMatrix](#colormatrixgetmatrix)**<br>
- **[ColorMatrix:getSize](#colormatrixgetsize)**<br>
- **[ColorMatrix:getWidth](#colormatrixgetwidth)**<br>
- **[ColorMatrix:loadImg](#colormatrixloadimgsrcmatrixwidthmatrixheight)**<br>
- **[ColorMatrix:merge](#colormatrixmergecolmtxxy)**<br>
- **[ColorMatrix:new0](#colormatrixnew0)**<br>
- **[ColorMatrix:new1](#colormatrixnew1matrixwidthheight)**<br>
- **[ColorMatrix:new2](#colormatrixnew2colorwidthheight)**<br>
- **[ColorMatrix:setHeight](#colormatrixsetheightheight)**<br>
- **[ColorMatrix:setMatrix0](#colormatrixsetmatrix0mtx)**<br>
- **[ColorMatrix:setMatrix1](#colormatrixsetmatrix1mtxwidthheight)**<br>
- **[ColorMatrix:setSize](#colormatrixsetsizewidthheight)**<br>
- **[ColorMatrix:setWidth](#colormatrixsetwidthwidth)**<br>
- **[ColorMatrix:slice](#colormatrixslicexywidthheight)**<br>
- **[ColorMatrix:toJson](#colormatrixtojsoniscompactindents)**<br>

## ColorMatrix:new0()

### Description:
this method creates a new ColorMatrix object<br>

### Returns:
- **(ColorMatrix)** colorMatrixObj: an empty ColorMatrix object<br>


## ColorMatrix:new1(matrix,width,height)

### Description:
this method creates a new ColorMatrix object<br>

### Parameters:
- **(table)** matrix: a matrix consisting of color values<br>
- **(number)** width: this is the width of the given matrix<br>
- **(number)** height: this is the height of the given matrix<br>

### Returns:
- **(ColorMatrix)** colorMatrixObj: a ColorMatrix object containing the given matrix<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    the width and height should accord to the matrix's size to render properly<br>
</p>


## ColorMatrix:new2(color,width,height)

### Description:
this method creates a ColorMatrix consisting of one straight color<br>

### Parameters:
- **(number)** color: the color you want the matrix to be<br>
- **(number)** width: the width of the ColorMatrix<br>
- **(number)** height: the height of the ColorMatrix<br>

### Returns:
- **(ColorMatrix)** colorMatrixObj: a ColorMatrix consisting of the given color<br>


## ColorMatrix:loadImg(src, matrixWidth, matrixHeight)

### Description:
this method loads and nfp<br>

### Parameters:
- **(string)** src: the absolute path of the nfp<br>
- **(number|nil)** matrixWidth: the width of the matrix (will be increased if needed)<br>
- **(number|nil)** matrixHeight: the height of the matrix (will be increased if needed)<br>


## ColorMatrix:setMatrix0(mtx)

### Description:
this method lets you set the matrix<br>

### Parameters:
- **(table)** mtx: a matrix consisting of color values<br>


## ColorMatrix:setMatrix1(mtx,width,height)

### Description:
this method lets you set the matrix and size<br>

### Parameters:
- **(table)** mtx: a matrix consisting of color values<br>
- **(number)** width: this is the width of the given matrix<br>
- **(number)** height: this is the height of the given matrix<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    the width and height should accord to the matrix's size to render properly<br>
</p>


## ColorMatrix:setWidth(width)

### Description:
this method lets you set the width<br>

### Parameters:
- **(number)** width: the new width<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    the width should be larger or the same as of the matrix to render properly<br>
</p>


## ColorMatrix:getWidth()

### Description:
this method retrieves the width<br>

### Returns:
- **(number)** width: the width of the matrix<br>


## ColorMatrix:setHeight(height)

### Description:
this method lets you set the height<br>

### Parameters:
- **(number)** height: the new height<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    the height should be larger or the same as of the matrix to render properly<br>
</p>


## ColorMatrix:getHeight()

### Description:
this method retrieves the height<br>

### Returns:
- **(number)** height: the height of the matrix<br>


## ColorMatrix:setSize(width,height)

### Description:
this method lets you set the size<br>

### Parameters:
- **(number)** width: this is the width of the matrix<br>
- **(number)** height: this is the height of the matrix<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    the width and height should accord to the matrix's size to render properly<br>
</p>


## ColorMatrix:getSize()

### Description:
this method retrieves the size<br>

### Returns:
- **(number)** width: the width of the matrix<br>
- **(number)** height: the height of the matrix<br>


## ColorMatrix:slice(x,y,width,height)

### Description:
this method lets you cut a smaller ColorMatrix out of the given one<br>

### Parameters:
- **(number)** x: the x in the matrix of where to start (negatives allowed)<br>
- **(number)** y: the y in the matrix of where to start (negatives allowed)<br>
- **(number)** width: the width of the cutout matrix<br>
- **(number)** height: the height of the cutout matrix<br>

### Returns:
- **(ColorMatrix)** cutout: the cutout ColorMatrix<br>


## ColorMatrix:merge(colMtx,x,y)

### Description:
this method allows you to merge two ColorMatrices together<br>

### Parameters:
- **(ColorMatrix)** colMtx: this is the other matrix<br>
- **(number)** x: the x at which it should merge into this one<br>
- **(number)** y: the y at which it should merge into this one<br>

### Returns:
- **(ColorMatrix)** mergedColorMatrix: the resulting ColorMatrix<br>


## ColorMatrix:getMatrix()

### Description:
this method retrieves the underlying matrix<br>

### Returns:
- **(table)** matrix: the matrix with color values<br>


## ColorMatrix:toJson(isCompact,indents)

### Description:
this method serializes a ColorMatrix into json text<br>

### Parameters:
- **(boolean)** isCompact: if `true` then the output will be as compact as possible<br>
- **(number)** indents: number of indents used for readable formatting when not compact<br>

### Returns:
- **(string)** json: this is the ColorMatrix serialized in json format<br>


## ColorMatrix:fromJson(jsonTbl)

### Description:
this method reconstructs a ColorMatrix from json data<br>

### Parameters:
- **(table)** jsonTbl: this is the unsterilized table from textutils.unserialiseJSON()<br>

### Returns:
- **(ColorMatrix)** colorMatrixObj: this is the json data reconstructed into a ColorMatrix object<br>

---
back to package **[render](../render.md)**
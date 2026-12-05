# VerGL/math/Matrix4x4
back to package **[math](../math.md)**

## **Method Overview:**
- **[Matrix4x4:get](#matrix4x4getxy)**<br>
- **[Matrix4x4:multiply](#matrix4x4multiplyxyzw)**<br>
- **[Matrix4x4:multiplyMatrix](#matrix4x4multiplymatrixother)**<br>
- **[Matrix4x4:new](#matrix4x4new)**<br>
- **[Matrix4x4:newProjMat0](#matrix4x4newprojmat0aspectfovradznearzfar)**<br>
- **[Matrix4x4:newProjMat1](#matrix4x4newprojmat1aspectfovdegznearzfar)**<br>
- **[Matrix4x4:newProjMat2](#matrix4x4newprojmat2widthheightfovradznearzfar)**<br>
- **[Matrix4x4:newProjMat3](#matrix4x4newprojmat3widthheightfovdegznearzfar)**<br>
- **[Matrix4x4:set](#matrix4x4setxyvalue)**<br>

## Matrix4x4:new()

### Description:
creates a new empty matrix<br>

### Returns:
- **(Matrix4x4)** matrix: a 4 by 4 matrix with every coordinate pair from (0|0) to (3|3) being 0<br>


## Matrix4x4:newProjMat0(aspect,fovRad,zNear,zFar)

### Description:
creates a new projection matrix<br>

### Parameters:
- **(number)** aspect: the width to height ratio<br>
- **(number)** fovRad: the horizontal field of view in radiants (most use `1.57079632679 = 90°`)<br>
- **(number)** zNear: the position of the close clipping plane/canvas<br>
- **(number)** zFar: the position of the far clipping plane<br>

### Returns:
- **(Matrix4x4)** projMat: a matrix used for projection<br>


## Matrix4x4:newProjMat1(aspect,fovDeg,zNear,zFar)

### Description:
creates a new projection matrix<br>

### Parameters:
- **(number)** aspect: the width to height ratio<br>
- **(number)** fovDeg: the horizontal field of view in degrees (most use `90°`)<br>
- **(number)** zNear: the position of the close clipping plane/canvas<br>
- **(number)** zFar: the position of the far clipping plane<br>

### Returns:
- **(Matrix4x4)** projMat: a matrix used for projection<br>


## Matrix4x4:newProjMat2(width,height,fovRad,zNear,zFar)

### Description:
creates a new projection matrix<br>

### Parameters:
- **(number)** width: the width of your screen/canvas<br>
- **(number)** height: the height of your screen/canvas<br>
- **(number)** fovRad: the horizontal field of view in radiants (most use `1.57079632679 = 90°`)<br>
- **(number)** zNear: the position of the close clipping plane/canvas<br>
- **(number)** zFar: the position of the far clipping plane<br>

### Returns:
- **(Matrix4x4)** projMat: a matrix used for projection<br>


## Matrix4x4:newProjMat3(width,height,fovDeg,zNear,zFar)

### Description:
creates a new projection matrix<br>

### Parameters:
- **(number)** width: the width of your screen/canvas<br>
- **(number)** height: the height of your screen/canvas<br>
- **(number)** fovDeg: the horizontal field of view in degrees (most use `90°`)<br>
- **(number)** zNear: the position of the close clipping plane/canvas<br>
- **(number)** zFar: the position of the far clipping plane<br>

### Returns:
- **(Matrix4x4)** projMat: a matrix used for projection<br>


## Matrix4x4:set(x,y,value)

### Description:
sets a field in the matrix at the given coordinate<br>

### Parameters:
- **(number)** x: the mathematical x coordinate in the matrix (will be clamped to a value betweene 0 and 3)<br>
- **(number)** y: the mathematical y coordinate in the matrix (will be clamped to a value betweene 0 and 3)<br>
- **(number)** value: the value you want the field to have<br>


## Matrix4x4:get(x,y)

### Description:
retrieves a field in the matrix at the given coordinate<br>

### Parameters:
- **(number)** x: the mathematical x coordinate in the matrix (will be clamped to a value betweene 0 and 3)<br>
- **(number)** y: the mathematical y coordinate in the matrix (will be clamped to a value betweene 0 and 3)<br>

### Returns:
- **(number)** value: the value that field has<br>


## Matrix4x4:multiply(x,y,z,w)

### Description:
does a matrix multiplication with the given values<br>

### Parameters:
- **(number)** x: the number to multiply the 1st row with<br>
- **(number)** y: the number to multiply the 2nd row with<br>
- **(number)** z: the number to multiply the 3th row with<br>
- **(number)** w: the number to multiply the 4th row with<br>

### Returns:
- **(table)** result: a table with `[1]` result of `x`, `[2]` result of `y`, `[3]` result of `z` and `[4]` result of `w`<br>


## Matrix4x4:multiplyMatrix(other)

### Description:
does a matrix multiplication with another Matrix4x4<br>

### Parameters:
- **(Matrix4x4)** other: the other matrix<br>

### Returns:
- **(Matrix4x4)** matrix: the resulting matrix<br>

---
back to package **[math](../math.md)**
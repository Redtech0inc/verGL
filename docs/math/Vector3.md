# VerGL/math/Vector3
back to package **[math](../math.md)**

## **Method Overview:**
- **[Vector3.new](#vector3newxyz)**<br>
- **[Vector3:add](#vector3addvec)**<br>
- **[Vector3:ceil](#vector3ceil)**<br>
- **[Vector3:copy](#vector3copy)**<br>
- **[Vector3:cross](#vector3crossvec)**<br>
- **[Vector3:distance](#vector3distancevec)**<br>
- **[Vector3:distanceSqr](#vector3distancesqrvec)**<br>
- **[Vector3:div](#vector3divvec)**<br>
- **[Vector3:dot](#vector3dotvec)**<br>
- **[Vector3:equals](#vector3equalsvec)**<br>
- **[Vector3:floor](#vector3floor)**<br>
- **[Vector3:length](#vector3length)**<br>
- **[Vector3:lengthSqr](#vector3lengthsqr)**<br>
- **[Vector3:mul](#vector3mulvec)**<br>
- **[Vector3:normalize](#vector3normalize)**<br>
- **[Vector3:sub](#vector3subvec)**<br>
- **[Vector3:toVector2](#vector3tovector2)**<br>
- **[Vector3:tostring](#vector3tostring)**<br>
- **[Vector3:totable](#vector3totable)**<br>
- **[Vector3:unm](#vector3unm)**<br>

## Vector3.new(x,y,z)

### Description:
creates a new Vector3 object<br>

### Parameters:
- **(number|nil)** x: the x coordinate of this vector, 0 by default<br>
- **(number|nil)** y: the y coordinate of this vector, 0 by default<br>
- **(number|nil)** z: the z coordinate of this vector, 0 by default<br>

### Returns:
- **(Vector3)** vec: the vector representing the three given coordinates<br>


## Vector3:add(vec)

### Description:
adds a Vector3 or number to this Vector3<br>

### Parameters:
- **(Vector3|number)** vec: if given a Vector3 adds vec.x to self.x, vec.y to self.y and vec.z to self.z, if given a number adds the number to self.x, self.y and self.z<br>

### Returns:
- **(Vector3)** result: a new vector that reflects the result of this operation<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will throw if given value isn't a number or Vector3<br>
</p>


## Vector3:sub(vec)

### Description:
subtracts a Vector2 or number from this Vector3<br>

### Parameters:
- **(Vector3|number)** vec: if given a Vector3 subtracts vec.x from self.x, vec.y from self.y and vec.z from self.z, if given a number subtracts the number from self.x, self.y and self.z<br>

### Returns:
- **(Vector3)** result: a new vector that reflects the result of this operation<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will throw if given value isn't a number or Vector3<br>
</p>


## Vector3:mul(vec)

### Description:
multiplies a Vector3 or number with this Vector3<br>

### Parameters:
- **(Vector3|number)** vec: if given a Vector3 multiplies vec.x with self.x, vec.y with self.y and vec.z with self.z, if given a number multiplies the number with self.x, self.y and self.z<br>

### Returns:
- **(Vector3)** result: a new vector that reflects the result of this operation<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will throw if given value isn't a number or Vector3<br>
</p>


## Vector3:div(vec)

### Description:
divides this Vector3 by a Vector3 or number <br>

### Parameters:
- **(Vector3|number)** vec: if given a Vector3 divides self.x by vec.x, self.y by vec.y and self.z by vec.z, if given a number divides self.x, self.y and self.z by that number<br>

### Returns:
- **(Vector3)** result: a new vector that reflects the result of this operation<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will throw if given value isn't a number or Vector3<br>
</p>


## Vector3:unm()

### Description:
reverses the singing of this Vector3<br>

### Returns:
- **(Vector3)** result: the same vector multiplied by -1<br>


## Vector3:tostring()

### Description:
gives a string representation of this Vector3<br>

### Returns:
- **(String)** text: a string with format `{x,y}`<br>


## Vector3:equals(vec)

### Description:
compares if two Vector3s are equal<br>

### Parameters:
- **(Vector3)** vec: the other vector you want to check equality for<br>

### Returns:
- **(boolean)** result: `true` if vec.x equals self.x, vec.y equals self.y and vec.z equals self.z<br>


## Vector3:lengthSqr()

### Description:
retrieves length of the vector<br>

### Returns:
- **(number)** result: the pythagorean theorem applied<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    can be inaccurate because `math.sqrt` is not applied at the end useful for fast crude measurements<br>
</p>


## Vector3:length()

### Description:
retrieves length of the vector<br>

### Returns:
- **(number)** result: the pythagorean theorem applied with the square root retrieved at the end<br>


## Vector3:normalize()

### Description:
normalizes this Vector3<br>

### Returns:
- **(Vector3)** normVec: a vector whose length is 1<br>


## Vector3:dot(vec)

### Description:
dots this Vector3 with another Vector3<br>

### Parameters:
- **(Vector3)** vec: the other Vector3<br>

### Returns:
- **(number)** result: the scaled alignment of vec along this Vector3<br>


## Vector3:cross(vec)

### Description:
calculates the 3D cross product with another Vector3<br>

### Parameters:
- **(Vector3)** vec: the other Vector3<br>

### Returns:
- **(Vector3)** result: a vector perpendicular to both input Vector3s, whose magnitude equals the parallelogram's area<br>


## Vector3:distanceSqr(vec)

### Description:
finds the distance between two Vector3s<br>

### Parameters:
- **(Vector3)** vec: the vector you want to measure the distance to<br>

### Returns:
- **(number)** result: the squared distance between the two Vector3s<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    `math.sqrt` is not applied at the end, useful for fast crude measurements<br>
</p>


## Vector3:distance(vec)

### Description:
finds the distance between two Vector3s<br>

### Parameters:
- **(Vector3)** vec: the vector you want to measure the distance to<br>

### Returns:
- **(number)** result: the distance between the two Vector3s<br>


## Vector3:floor()

### Description:
applies `math.floor()` to this Vector3<br>

### Returns:
- **(Vector3)** result: a vector only consisting of integers<br>


## Vector3:ceil()

### Description:
applies `math.ceil()` to this Vector3<br>

### Returns:
- **(Vector3)** result: a vector only consisting of integers<br>


## Vector3:copy()

### Description:
creates a separate copy of this Vector3<br>

### Returns:
- **(Vector3)** copy: a copy, with the same values, that is disconnected from its template<br>


## Vector3:toVector2()

### Description:
turns this Vector3 into a Vector2<br>

### Returns:
- **(Vector2)** vec2: the same vector without z<br>

### See Also:
- **[Vector2](Vector2)**: a 2 dimensional vector class<br>


## Vector3:totable()

### Description:
turns this Vector3 into a table<br>

### Returns:
- **(table)** vecTbl: a table with `[1]` being x, `[2]` being y and `[3]` being z<br>

---
back to package **[math](../math.md)**
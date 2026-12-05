# VerGL/math/Vector2
back to package **[math](../math.md)**

## **Method Overview:**
- **[Vector2.new](#vector2newxy)**<br>
- **[Vector2:add](#vector2addvec)**<br>
- **[Vector2:ceil](#vector2ceil)**<br>
- **[Vector2:copy](#vector2copy)**<br>
- **[Vector2:cross](#vector2crossvec)**<br>
- **[Vector2:distance](#vector2distancevec)**<br>
- **[Vector2:distanceSqr](#vector2distancesqrvec)**<br>
- **[Vector2:div](#vector2divvec)**<br>
- **[Vector2:dot](#vector2dotvec)**<br>
- **[Vector2:equals](#vector2equalsvec)**<br>
- **[Vector2:floor](#vector2floor)**<br>
- **[Vector2:length](#vector2length)**<br>
- **[Vector2:lengthSqr](#vector2lengthsqr)**<br>
- **[Vector2:mul](#vector2mulvec)**<br>
- **[Vector2:normalize](#vector2normalize)**<br>
- **[Vector2:sub](#vector2subvec)**<br>
- **[Vector2:toVector3](#vector2tovector3)**<br>
- **[Vector2:tostring](#vector2tostring)**<br>
- **[Vector2:totable](#vector2totable)**<br>
- **[Vector2:unm](#vector2unm)**<br>

## Vector2.new(x,y)

### Description:
creates a new Vector2 object<br>

### Parameters:
- **(number|nil)** x: the x coordinate of this vector, 0 by default<br>
- **(number|nil)** y: the y coordinate of this vector, 0 by default<br>

### Returns:
- **(Vector2)** vec: the vector representing the two given coordinates<br>


## Vector2:add(vec)

### Description:
adds a Vector2 or number to this Vector2<br>

### Parameters:
- **(Vector2|number)** vec: if given a Vector2 adds vec.x to self.x and vec.y to self.y, if given a number adds the number to self.x and self.y<br>

### Returns:
- **(Vector2)** result: a new vector that reflects the result of this operation<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will throw if given value isn't a number or Vector2<br>
</p>


## Vector2:sub(vec)

### Description:
subtracts a Vector2 or number from this Vector2<br>

### Parameters:
- **(Vector2|number)** vec: if given a Vector2 subtracts vec.x from self.x and vec.y from self.y, if given a number subtracts the number from self.x and self.y<br>

### Returns:
- **(Vector2)** result: a new vector that reflects the result of this operation<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will throw if given value isn't a number or Vector2<br>
</p>


## Vector2:mul(vec)

### Description:
multiplies a Vector2 or number with this Vector2<br>

### Parameters:
- **(Vector2|number)** vec: if given a Vector2 multiplies vec.x with self.x and vec.y with self.y, if given a number multiplies the number with self.x and self.y<br>

### Returns:
- **(Vector2)** result: a new vector that reflects the result of this operation<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will throw if given value isn't a number or Vector2<br>
</p>


## Vector2:div(vec)

### Description:
divides this Vector2 by a Vector2 or number <br>

### Parameters:
- **(Vector2|number)** vec: if given a Vector2 divides self.x by vec.x and self.y by vec.y, if given a number divides self.x and self.y by that number<br>

### Returns:
- **(Vector2)** result: a new vector that reflects the result of this operation<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will throw if given value isn't a number or Vector2<br>
</p>


## Vector2:unm()

### Description:
reverses the singing of this Vector2<br>

### Returns:
- **(Vector2)** result: the same vector multiplied by -1<br>


## Vector2:tostring()

### Description:
gives a string representation of this Vector2<br>

### Returns:
- **(String)** text: a string with format `{x,y}`<br>


## Vector2:equals(vec)

### Description:
compares if two Vector2s are equal<br>

### Parameters:
- **(Vector2)** vec: the other vector you want to check equality for<br>

### Returns:
- **(boolean)** result: `true` if vec.x equals self.x and vec.y equals self.y<br>


## Vector2:lengthSqr()

### Description:
retrieves length of the vector<br>

### Returns:
- **(number)** result: the pythagorean theorem applied<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    can be inaccurate because `math.sqrt` is not applied at the end useful for fast crude measurements<br>
</p>


## Vector2:length()

### Description:
retrieves length of the vector<br>

### Returns:
- **(number)** result: the pythagorean theorem applied with the square root retrieved at the end<br>


## Vector2:normalize()

### Description:
normalizes this Vector2<br>

### Returns:
- **(Vector2)** normVec: a vector whose length is 1<br>


## Vector2:dot(vec)

### Description:
dots this Vector2 with another Vector2<br>

### Parameters:
- **(Vector2)** vec: the other Vector2<br>

### Returns:
- **(number)** result: the scaled alignment of vec along this Vector2<br>


## Vector2:cross(vec)

### Description:
calculates the 2D cross product with another Vector2<br>

### Parameters:
- **(Vector2)** vec: the other Vector2<br>

### Returns:
- **(number)** result: the signed area of the parallelogram formed by both Vector2s<br>


## Vector2:distanceSqr(vec)

### Description:
finds the distance between two Vector2s<br>

### Parameters:
- **(Vector2)** vec: the vector you want to measure the distance to<br>

### Returns:
- **(number)** result: the squared distance between the two Vector2s<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    `math.sqrt` is not applied at the end, useful for fast crude measurements<br>
</p>


## Vector2:distance(vec)

### Description:
finds the distance between two Vector2s<br>

### Parameters:
- **(Vector2)** vec: the vector you want to measure the distance to<br>

### Returns:
- **(number)** result: the distance between the two Vector2s<br>


## Vector2:floor()

### Description:
applies `math.floor()` to this Vector2<br>

### Returns:
- **(Vector2)** result: a vector only consisting of integers<br>


## Vector2:ceil()

### Description:
applies `math.ceil()` to this Vector2<br>

### Returns:
- **(Vector2)** result: a vector only consisting of integers<br>


## Vector2:copy()

### Description:
creates a separate copy of this Vector2<br>

### Returns:
- **(Vector2)** copy: a copy, with the same values, that is disconnected from its template<br>


## Vector2:toVector3()

### Description:
turns this Vector2 into a Vector3 object<br>

### Returns:
- **(Vector3)** vec3: the same vector with 0 for its z coordinate<br>

### See Also:
- **[Vector3](Vector3)**: a 3 dimensional vector class<br>


## Vector2:totable()

### Description:
turns this Vector2 into a table<br>

### Returns:
- **(table)** vecTbl: a table with `[1]` being x and `[2]` being y<br>

---
back to package **[math](../math.md)**
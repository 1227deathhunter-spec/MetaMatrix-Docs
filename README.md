# MetaMatrix

### *A high-performance ROBLOX matrix engine.*

---

## Installation

1. To begin, search for **“MetaMatrix”** in Roblox Studio under plugins, or [visit this link](link).
2. Once installed, open the plugin.
3. Then, click the **“Install MetaMatrix”** button.
4. To begin using the library, create a script, and require `game.ReplicatedStorage.MetaMatrix.Matrix`.

> **Already installed?** Delete the `MetaMatrix` folder at the path mentioned above. Then, click install. You will need to do this for any updates.

---

## Usage Guide

Once you have required the engine, you may begin using it. This section covers all functions and usage of the engine. This guide assumes you have required the engine as:

```lua
local Matrix = require(game.ReplicatedStorage.MetaMatrix:WaitForChild("Matrix"))
```

---

### Matrix Creation

To create a matrix, call `Matrix.new`, and assign it to a variable. See the example below.

```lua
local MyMatrix = Matrix.new(4, 4, false, true, 1, 1)
```

As you can see, there are six parameters. We will cover these below.

1. ***Rows*** (seen above as `4`) - the number of rows the Matrix should contain. Cannot be changed later. Must be a number.
2. ***Columns*** (seen above as `4`) - the number of columns the Matrix should contain. Cannot be changed later. Must be a number.
3. ***Parallel*** (seen above as `false`) - determines whether or not the matrix should run multiplication in parallel, using actors. Must be a Boolean. MetaMatrix defaults to one actor, so you will need to manually change it. To do so, see [Change Actor Count](#change-actor-count) below.
4. ***Alloc*** (seen above as `true`) - determines whether or not the matrix should be auto-allocated with numbers. If `false`, the next two parameters are optional, and every element in the matrix is set to `0`. Must be a Boolean.
5. ***StartVal*** (seen above as `1`) - the starting value to begin allocating the matrix with. This number will always be found at Row 1, Column 1. Must be a number.
6. ***StepOffset*** (seen above as `1`) - the value to step by when allocating the matrix. Must be a number. For example, if the StartVal is `1`, and the StepOffset is `1`, the element in Row 1 Column 2 will be `2`.

---

### Matrix Addition & Subtraction

Matrix addition, as well as subtraction, is quite simple. Say you have two matrices, **A** and **B**, and they both look like the matrix below:

$$
\begin{bmatrix}
1 & 2 \\
3 & 4
\end{bmatrix}
$$

To get the result, you must assign the operation to a variable. See the code segment below.

```lua
local C = A + B
```

**C** would be a matrix of 2 rows, 2 columns:

$$
C = A + B = \begin{bmatrix}
2 & 4 \\
6 & 8
\end{bmatrix}
$$

The resulting matrix always inherits the parallel properties of the first matrix, which is **A** in this case.

Subtraction works the same way:

```lua
local C = A - B
```

$$
C = A - B = \begin{bmatrix}
0 & 0 \\
0 & 0
\end{bmatrix}
$$

It also inherits the same parallel properties as **A**, and is a matrix of 2 rows, 2 columns.

> **Do note**, the rows and columns of both matrices must match in order to perform addition or subtraction.

---

### Matrix Multiplication

Multiplication is performed with the `*` operator, and also works with a plain number (scalar). Say **A** is a matrix of $m \times n$, and **B** is a matrix of $n \times p$:

```lua
local C = A * B
```

**C** would be a matrix of $m \times p$. Each element is calculated as:

$$
C_{ij} = \sum_{k=1}^{n} A_{ik} \cdot B_{kj}
$$

> **Do note**, the columns of the first matrix must match the rows of the second matrix in order to multiply them.

Multiplying by a number scales every element:

```lua
local C = A * 2
```

#### Parallel Multiplication

If either matrix has *Parallel* enabled, and the result has **4096 or more elements**, `A * B` will raise an error. Instead, use the `Multiply` method:

```lua
local C = A:Multiply(B)
```

`Multiply` waits for the actors to finish, so it must be called from a thread that can yield. It cannot be used inside a metamethod or another callback that cannot yield.

To turn parallel multiplication on or off for an existing matrix, use `MulParallel`:

```lua
MyMatrix:MulParallel(true)
```

---

### Change Actor Count

Parallel multiplication is split between actors. To change how many actors MetaMatrix uses, call:

```lua
Matrix.SetWorkerCount(4)
```

Must be a number. This affects every matrix, not just one.

---

### Special Matrices

***Identity Matrix*** - a square matrix with `1` along the diagonal and `0` everywhere else.

```lua
local I = Matrix.CreateIdentity(3, false) -- (size, parallel)
```

$$
I_3 = \begin{bmatrix}
1 & 0 & 0 \\
0 & 1 & 0 \\
0 & 0 & 1
\end{bmatrix}
$$

***Random Matrix*** - a matrix filled with random numbers between a minimum and maximum value.

```lua
local R = Matrix.GenerateRandom(3, 3, 0, 10, false) -- (rows, columns, min, max, parallel)
```

---

### Reading & Writing Elements

```lua
local value = MyMatrix:Get(1, 2) -- (row, column)
MyMatrix:Set(1, 2, 5)            -- (row, column, newValue)
```

Both rows and columns start at `1`. `Get` returns `nil` if the position is outside of the matrix. All three arguments of `Set` must be numbers.

---

### Clone & Zero

To make an identical copy of a matrix, call `Clone`:

```lua
local B = A:Clone()
```

To set every element of a matrix to `0`, call `Zero`. This changes the matrix itself, and returns nothing:

```lua
A:Zero()
```

---

### Transpose

Transposing a matrix swaps its rows and columns. Say **A** is a matrix of $m \times n$:

```lua
local B = A:Transpose()
```

**B** would be a matrix of $n \times m$. Each element is calculated as:

$$
B_{ij} = A_{ji}
$$

For example:

$$
\begin{bmatrix}
1 & 2 \\
3 & 4
\end{bmatrix}^{T}
=
\begin{bmatrix}
1 & 3 \\
2 & 4
\end{bmatrix}
$$

---

### Hadamard Product

The Hadamard product multiplies two matrices element by element, instead of using standard matrix multiplication.

```lua
local C = A:Hadamard(B)
```

Each element is calculated as:

$$
C_{ij} = A_{ij} \cdot B_{ij}
$$

> **Do note**, the rows and columns of both matrices must match in order to use the Hadamard product.

---

### Determinant

To get the determinant of a matrix, call `Determinant`. It returns a number.

```lua
local det = A:Determinant()
```

For a 2×2 matrix, this is:

$$
\det\begin{bmatrix}
a & b \\
c & d
\end{bmatrix}
= ad - bc
$$

> **Do note**, the matrix must be square (same number of rows and columns).

---

### Inverse

To get the inverse of a matrix, call `Inverse`. It returns a new matrix.

```lua
local Inv = A:Inverse()
```

The inverse satisfies:

$$
A \cdot A^{-1} = I
$$

> **Do note**, the matrix must be square.

---

### Printing

Matrices can be turned into a readable string with `tostring`, which is useful for debugging:

```lua
print(tostring(A))
```

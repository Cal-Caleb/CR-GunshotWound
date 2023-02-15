--#region MATH

--- Function to normalize a vector
function math.normalize(vector)
    local length = math.sqrt(vector.x * vector.x + vector.y * vector.y + vector.z * vector.z)
    return {x = vector.x / length, y = vector.y / length, z = vector.z / length}
end

--- Function to calculate the dot product of two vectors
function math.dot(vectorA, vectorB)
    return vectorA.x * vectorB.x + vectorA.y * vectorB.y + vectorA.z * vectorB.z
end

--#endregion
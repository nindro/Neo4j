MATCH (c:Component)
OPTIONAL MATCH (c)<-[:DEPENDS_ON]-(in)
WITH c, count(DISTINCT in) AS fanIn
OPTIONAL MATCH (c)-[:DEPENDS_ON]->(out)
WITH c, fanIn, count(DISTINCT out) AS fanOut
RETURN 
    c.name AS Component, 
    fanIn AS `Fan-in (Ca)`, 
    fanOut AS `Fan-out (Ce)`, 
    CASE 
        WHEN (fanIn + fanOut) = 0 THEN 0 
        ELSE ROUND(toFloat(fanOut) / (fanIn + fanOut), 2) 
    END AS Instability
ORDER BY Instability DESC;
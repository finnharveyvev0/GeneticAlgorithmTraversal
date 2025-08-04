%Bresenhams line algorithm for finding all integer points between two
%points on the map, returns a percentage of path in obstacles 
function penalty = bresenham(x, y, xEnd, yEnd, map)
penaltyPoint = 0;
pointTotal=0;

dx = abs(xEnd-x);
if (x<xEnd)
    sx = 1;
else
    sx = -1;
end

dy = -abs(yEnd - y);
if(y<yEnd)
    sy = 1;
else
    sy = -1;
end

error = dx + dy;

while true 
    %Check if point is in obstacle
    pointTotal=pointTotal+1;
    if ~map(x,y)
        penaltyPoint = penaltyPoint+1;
    end
    if(x==xEnd) && (y==yEnd)
        break
    end
    error2 = 2*error;
    if(error2>=dy)
        if(x==xEnd)
            break
        end
        error = error + dy;
        x = x + sx;
    end
    if(error2<=dx)
        if(y==yEnd)
            break
        end
        error = error + dx;
        y=y+sy;
    end
end
penalty=(penaltyPoint/pointTotal);
end
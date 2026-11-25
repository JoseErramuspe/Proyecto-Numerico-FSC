//Constantes iniciales
g=9.8;
v0=40;
tita0=30;
dt1=0.2;
dt2=0.001;
ro=1.2;
//Condiciones iniciales
x0=0;
y0=0;
v0x=v0*cosd(tita0);
v0y=v0*sind(tita0);
ax=0;
ay=-g;
k=1 //paso k=1 paso 0
x1(1)=x0;
y1(1)=y0;
vx1(1)=v0x;
vy1(1)=v0y;
t1(1)=0;
x2(1)=x0;
y2(1)=y0;
vx2(1)=v0x;
vy2(1)=v0y;
t2(1)=0;

while y1(k)>=0
    //dt=0.2s
    vx1(k+1)=vx1(k)+ax*dt1;
    vy1(k+1)=vy1(k)+ay*dt1;
    x1(k+1)=x1(k)+vx1(k)*dt1;
    y1(k+1)=y1(k)+vy1(k)*dt1;
    t1(k+1)=t1(k)+dt1;
    k=k+1;
end

k=1;
while y2(k)>=0
    //dt=0.001s
    tita=atand(vy2(k)/vx2(k));
    F=ro*%pi*r*r*(vx2(k)*vx2(k)+vy2(k)*vy2(k))/2;
    ax=-F*cosd(tita);
    ay=-g-F*sind(tita);
    vx2(k+1)=vx2(k)+ax*dt2;
    vy2(k+1)=vy2(k)+ay*dt2;
    x2(k+1)=x2(k)+vx2(k)*dt2
    y2(k+1)=y2(k)+vy2(k)*dt2
    t2(k+1)=t2(k)+dt2;
    k=k+1;
end

scf(0);
//plot(x1,y1);
plot(x2,y2);

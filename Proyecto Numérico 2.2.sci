//Constantes iniciales
g=9.8;
v0=40;
tita0=30;
dt1=0.001;
ro=1.2;
m1=0.4;
r1=0.11;
m2=0.03;
r2=0.01;
//Condiciones iniciales
x0=0;
y0=0;
v0x=v0*cosd(tita0);
v0y=v0*sind(tita0);
k=1 //paso k=1 paso 0
x1(1)=x0;
y1(1)=y0;
vx1(1)=v0x;
vy1(1)=v0y;
t1(1)=0;
tita(1)=tita0;
F(1)=ro*%pi*r1*r1*(v0x*v0x+v0y*v0y)/2;
ax(1)=-F(1)*cosd(tita0)/m1;
ay(1)=-g-F(1)*sind(tita0)/m1;
W1=0;


while y1(k)>=0
    // Fuerza de friccion
    v=sqrt(vx1(k)^2+vy1(k)^2);

    // Trabajo de la friccion
    W1=W1-F(k)*v*dt2;
    //dt=0.001s
    vx1(k+1)=vx1(k)+ax(k)*dt1;
    vy1(k+1)=vy1(k)+ay(k)*dt1;
    x1(k+1)=x1(k)+vx1(k)*dt1;
    y1(k+1)=y1(k)+vy1(k)*dt1;
    t1(k+1)=t1(k)+dt1;
    tita(k+1)=atand(vy1(k)/vx1(k));
    F(k+1)=ro*%pi*r1*r1*(vx1(k)*vx1(k)+vy1(k)*vy1(k))/2;
    ax(k+1)=-F(k)*cosd(tita(k))/m1;
    ay(k+1)=-g-F(k)*sind(tita(k))/m1;
    k=k+1;
end

E01=m1*v0^2/2;
EF1=m1*(vx1(k)^2+vy1(k)^2)/2+m1*g*y1(k);

disp(W1,"Trabajo de la friccion de la pelota:");
disp(EF1-E01,"Variacion de energia mecanica de la pelota:");
plot(x1,y1);

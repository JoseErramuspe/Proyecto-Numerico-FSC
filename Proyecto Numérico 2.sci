//Constantes iniciales
g=9.8;
v0=40;
tita0=30;
dt2=0.001;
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
x2(1)=x0;
y2(1)=y0;
vx2(1)=v0x;
vy2(1)=v0y;
t2(1)=0;
tita(1)=tita0;
F(1)=ro*%pi*r2*r2*(v0x*v0x+v0y*v0y)/2;
ax(1)=-F(1)*cosd(tita0)/m2;
ay(1)=-g-F(1)*sind(tita0)/m2;
W2=0;

while y2(k)>=0
    // Fuerza de friccion
    v=sqrt(vx2(k)^2+vy2(k)^2);

    // Trabajo de la friccion
    W2=W2-F(k)*v*dt2;
    //dt=0.001s
    vx2(k+1)=vx2(k)+ax(k)*dt2;
    vy2(k+1)=vy2(k)+ay(k)*dt2;
    x2(k+1)=x2(k)+vx2(k)*dt2;
    y2(k+1)=y2(k)+vy2(k)*dt2;
    t2(k+1)=t2(k)+dt2;
    tita(k+1)=atand(vy2(k)/vx2(k));
    F(k+1)=ro*%pi*r2*r2*(vx2(k)*vx2(k)+vy2(k)*vy2(k))/2;
    ax(k+1)=-F(k)*cosd(tita(k))/m2;
    ay(k+1)=-g-F(k)*sind(tita(k))/m2;
    k=k+1;
end

E02=m2*v0^2/2;
EF2=m2*(vx2(k)^2+vy2(k)^2)/2+m2*g*y2(k);

disp(W2,"Trabajo de la friccion de la piedra:");
disp(EF2-E02,"Variacion de energia mecanica de la piedra:");

plot(x2,y2);

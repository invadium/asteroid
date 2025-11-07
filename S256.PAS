Unit S256;
{модуль для операций с режимом 320*200*256}
{Copyright by Shock (C)2000}

interface
 const
  black  = 0;         {черный}
  red    = 1;         {красный}
  blue   = 63;        {синий}
  green  = 120;       {зеленый}
  yellow = 160;       {желтый}
  white  = 175;       {белый}
  cyan   = 190;       {бирюзовый}
  violet = 40;        {фиолетовый}
  rosy   = 223;       {розовый}
  purple = 30;        {пурпурный}
  grey   = 243;       {серый}
  brown  = 226;       {коричневый}
  millitary = 225;    {военный}
  lightgrey = 250;    {светло-серый}
  darkgrey  = 237;    {темно-серый}
  lightbrow = 227;    {светло-коричневый}
  lightpurple = 228;  {светло-пурпурный}


 type
   Screen_View = array[0..199,0..319] of byte;
   Img = ^Image;
   Image = record
            w,h : integer;
            pict : array[1..64000] of byte;
           end;
 var
   Test : word;
   UserColor : byte;
   View : ^Screen_View;

 procedure SetBIOS_256;
 procedure CloseBIOS_256;
 procedure Screen;
 procedure FillScreen(color : byte);
 procedure Put(x,y : integer; color : byte);
 function  Get(x,y : integer) : byte;
 procedure Line(x1,y1,x2,y2 : integer; color : byte);
 function  BCopy(x,y,h,w : integer) : pointer;
 procedure Paste(x,y : integer; p : pointer);
 procedure PasteSpecial(x,y : integer; cl : byte; p : pointer);
 function  GetRAM(p : pointer; h,w : integer) : pointer;
 procedure FreeRAM(p : pointer; h,w : integer);
 procedure SetColor(col : byte);
 procedure Rectangle(x,y,h,w : integer);
 procedure Filling(xx,yy : integer; color : byte);
 procedure Pulwing(x,y,radius, numb : integer; color : byte);
 function Load(fname : string) : Img;
 procedure LoadTo(fname : string; x,y : integer);


implementation

 Procedure Pallette;
 {установка нужной палитры}
   var
    n,r,g,b  : byte;
   begin
    {изменяем цвет из красного на синий}
     g:=0;
     r:=63;
     b:=0;
     for n:=1 to 64 do
      begin
       asm
        mov bl,n
        mov dh,r
        mov ch,g
        mov cl,b
        mov ah,10h
        mov al,10h
        int 10h
       end;
       b:=b+1;
       r:=r-1;
      end;
     {изменяем цвет из синего на зеленый}
     g:=0;
     r:=0;
     b:=63;
     for n:=65 to 128 do
      begin
       asm
        mov bl,n
        mov dh,r
        mov ch,g
        mov cl,b
        mov ah,10h
        mov al,10h
        int 10h
       end;
       b:=b-1;
       g:=g+1;
      end;
     {добавляем до зеленого красный}
      g:=63;
      r:=0;
      b:=0;
     for n:=129 to 160 do
      begin
       asm
        mov bl,n
        mov dh,r
        mov ch,g
        mov cl,b
        mov ah,10h
        mov al,10h
        int 10h
       end;
       r:=r+2;
      end;
     {добавим синего}
      g:=63;
      r:=63;
      b:=0;
     for n:=161 to 175 do
      begin
       asm
        mov bl,n
        mov dh,r
        mov ch,g
        mov cl,b
        mov ah,10h
        mov al,10h
        int 10h
       end;
       b:=b+4;
     end;
    {уберем красный}
      g:=63;
      r:=63;
      b:=63;
     for n:=175 to 193 do
      begin
       asm
        mov bl,n
        mov dh,r
        mov ch,g
        mov cl,b
        mov ah,10h
        mov al,10h
        int 10h
       end;
       r:=r-3;
     end;
    {перейдем с голубого на красный}
      g:=60;
      r:=0;
      b:=60;
     for n:=193 to 230 do
      begin
       asm
        mov bl,n
        mov dh,r
        mov ch,g
        mov cl,b
        mov ah,10h
        mov al,10h
        int 10h
       end;
       r:=r+2;
       g:=g-2;
       b:=b-1;
     end;
    {военный}
      g:=20;
      r:=20;
      b:=0;
      n:=225;
       asm
        mov bl,n
        mov dh,r
        mov ch,g
        mov cl,b
        mov ah,10h
        mov al,10h
        int 10h
       end;
    {коричневый}
      g:=20;
      r:=50;
      b:=10;
      n:=226;
       asm
        mov bl,n
        mov dh,r
        mov ch,g
        mov cl,b
        mov ah,10h
        mov al,10h
        int 10h
       end;
    {светло-коричневый}
      g:=30;
      r:=60;
      b:=0;
      n:=227;
       asm
        mov bl,n
        mov dh,r
        mov ch,g
        mov cl,b
        mov ah,10h
        mov al,10h
        int 10h
       end;
    {фиолетовый}
      g:=10;
      r:=50;
      b:=50;
      n:=228;
       asm
        mov bl,n
        mov dh,r
        mov ch,g
        mov cl,b
        mov ah,10h
        mov al,10h
        int 10h
       end;
    {никакой}
      g:=50;
      r:=63;
      b:=30;
      n:=229;
       asm
        mov bl,n
        mov dh,r
        mov ch,g
        mov cl,b
        mov ah,10h
        mov al,10h
        int 10h
       end;
   {перейдем с черного на серый}
      g:=0;
      r:=0;
      b:=0;
     for n:=230 to 255 do
      begin
       asm
        mov bl,n
        mov dh,r
        mov ch,g
        mov cl,b
        mov ah,10h
        mov al,10h
        int 10h
       end;
       b:=b+2;
       r:=r+2;
       g:=g+2;
     end;
   end;

  Procedure CloseBIOS_256;
   begin
    Dispose(View);
   end;

  Procedure SetBIOS_256;
  {Устанавливает графический режим}
   begin
     asm
      mov ax,13h
      int 10h
     end;
     New(View);
     Pallette;
   end;

  Procedure Screen; assembler;
  {Выводит буфер на экран}
   asm
    cli
    ;сохраняем регистры
    push cx
    push si
    push di
    push ds
    push es
    ;перевылаем масив
    mov cx,32000
    lds si,View
    mov di,0a000h
    mov es,di
    sub di,di
    rep movsw
    ;востанавливаем регистры
    pop es
    pop ds
    pop di
    pop si
    pop cx
    sti
   end;

  Procedure Put(x,y : integer; color : byte);
  {Вывод пикселa на экран}
   begin
    if (x>=0) and (x<=319) and (y>=0) and (y<=199) then
       View^[y,x]:=color;
   end;

  Function Get(x,y : integer) : byte;
  {Возвращает цвет пикселa}
   begin
    Get:=View^[y,x];
   end;

  procedure FillScreen(color : byte);
  {заполнение экрана нужным цветом}
   var
    a,b : integer;
   begin
    for a:=0 to 319 do
     for b:=0 to 199 do
      Put(a,b,color)
   end;

 function GetRAM(p : pointer; h,w : integer) : pointer;
  var
   Size :word;

  begin
   Size:=h*w+14;
   GetMem(p, Size);
   GetRAM:=p;
  end;

 procedure FreeRAM(p : pointer; h,w : integer);
  var
   Size :word;

  begin
   Size:=(h+1)*(w+1)+4;
   FreeMem(p, Size);
  end;


 function BCopy(x,y,h,w : integer) : pointer;
 {Копирует часть буфера вывода в доп. буфер}
  var
   a,b,i : integer;
   Size : word;
   k : Img;

  begin
   k^.w:=w;
   k^.h:=h;
   i:=1;
   for a:=1 to h+1 do
    for b:=1 to w+1 do
     begin
      k^.pict[i]:=View^[y+a-1, x+b-1];
      inc(i);
     end;

    BCopy:=k;
  end;

 procedure Paste(x,y : integer; p : pointer);
 {вставляет из дополнительного буфера изображение}
  var
   a,b : integer;
   Size : word;
   k : Img;
   i : word;

  begin
   k:=p;
   a:=0;
   b:=0;

   for i:=1 to (k^.w+1)*(k^.h+1) do
    begin
     if (y+b<=199) and (x+a<=319) then
        View^[y+b,x+a]:=k^.pict[i];
     inc(a);
     if a=(k^.w+1) then
      begin
       a:=0;
       inc(b);
      end;
    end;
  end;

 procedure PasteSpecial(x,y : integer; cl : byte; p : pointer);
  {вставляет из дополнительного буфера изображение,
   причем цвет cl интерпретируеться как прозрачный}
  var
   a,b : integer;
   Size : word;
   i : word;
   k : Img;

  begin
   k:=p;
   a:=0;
   b:=0;

   for i:=1 to (k^.w+1)*(k^.h+1) do
    begin
     if (y+b<=199) and (x+a<=319) then
      if k^.pict[i]<>cl then View^[y+b,x+a]:=k^.pict[i];
     inc(a);
     if a=(k^.w+1) then
      begin
       a:=0;
       inc(b);
      end;
    end;

  end;

 Procedure SetColor(col : byte);
  begin
   UserColor:=col;
  end;

 Procedure Line(x1,y1,x2,y2 : integer; color : byte);
 {Программа для рисования линии}
  var
   delta_x, delta_y : integer;
   incx, incy : integer;
   xerr, yerr : integer;
   t, distance : integer;

  begin
   xerr:=0;
   yerr:=0;
   {вычисляем изменения в обоих направлениях}
   delta_x:=x2-x1;
   delta_y:=y2-y1;
   {определение направления шага}
   if delta_x>0 then incx:=1
   else if delta_x=0 then incx:=0
     else incx:=-1;
   if delta_y>0 then incy:=1
   else if delta_y=0 then incy:=0
     else incy:=-1;
   {определяем какое расстояние больше}
   delta_x:=abs(delta_x);
   delta_y:=abs(delta_y);
   if delta_x>delta_y then distance:=delta_x
    else distance:=delta_y;
   {вычерчиваем линию}
   for t:=1 to distance+1 do
    begin
     Put(x1,y1,color);
     xerr:=xerr+delta_x;
     yerr:=yerr+delta_y;
     if xerr>distance then
      begin
       xerr:=xerr-distance;
       x1:=x1+incx;
      end;
     if yerr>distance then
      begin
       yerr:=yerr-distance;
       y1:=y1+incy;
      end;
    end;
  end;

procedure Rectangle(x,y,h,w : integer);
 {рисует прямоугольник}
 begin
  Line(x,y,x,y+h-1,UserColor);
  Line(x,y,x+w-1,y,UserColor);
  Line(x,y+h-1,x+w,y+h-1,UserColor);
  Line(x+w-1,y,x+w,y+h-1,UserColor);
 end;


procedure Filling(xx,yy : integer; color : byte);
 var
  old_color : byte;

 procedure FillPoint_V(x,y : integer); near;
   begin
    Inc(Test);
    {Screen;}
    if (x<=319) and (x>=0) and (y<=199) and (y>=0) then View^[y,x]:=color
     else exit;
    if (View^[y-1,x]=old_color) and (Test<6000) then FillPoint_V(x,y-1);
    if (View^[y+1,x]=old_color) and (Test<6000) then FillPoint_V(x,y+1);
    if (View^[y,x+1]=old_color) and (Test<6000) then FillPoint_V(x+1,y);
    if (View^[y,x-1]=old_color) and (Test<6000) then FillPoint_V(x-1,y);
    Dec(Test);
   end;

 begin
  Test:=0;
  old_color:=Get(xx,yy);
  FillPoint_V(xx,yy);
 end;

procedure Pulwing(x,y,radius, numb : integer; color : byte);
 var
  p : byte;
  dist, xx, yy : integer;

 begin
  p:=0;
  repeat
   xx:=Random(radius)-radius div 2;
   yy:=Random(radius)-radius div 2;
   Dist:=Round(sqrt(sqr(0-xx)+sqr(0-yy)));

   if Dist<=radius div 2 then
     begin
       Put(x+xx,y+yy,color);
       Inc(p);
     end;
  until p=numb;

 end;

 Procedure LoadTo(fname : string; x,y : integer);
   var
     f : file of byte;
     c, dl, dh : byte;
     a,b,mx,my : integer;

  begin
    Assign(f,fname);
    Reset(f);
    Read(f,dl,dh);
    mx:=dl+dh;
    Read(f,dl);
    my:=dl;
    for a:=0 to my do
     for b:=0 to mx do
      Read(f,View^[a+y,b+x]);
    Close(f);
  end;


 function Load(fname : string) : Img;
  var
   Im : Img;
   f : file of byte;
   c, dl, dh : byte;
   a, b, mx, my : integer;
   i : word;

  begin
   Assign(f, fname);
   Reset(f);
   Read(f,dl,dh);
   mx:=dl+dh;
   Read(f,dl);
   my:=dl;
   GetMem(Im,(mx+1)*(my+1)+4);
   Im^.h:=my;
   Im^.w:=mx;
   i:=0;

   for a:=0 to mx do
    for b:=0 to my do
     begin
      Inc(i);
      Read(f, c);
      Im^.Pict[i]:=c;
     end;

   Close(f);
   Load:=Im;
  end;

end.
Program Game;
{Copyrights by Shock (C)2000}
 Uses S256, Crt, Space, Sprites, Mouse, DOS, BText;
 const
  star_color = 160;
  star_color2 =1;
  max_star = 20;
  max_star2 = 40;
  max_laser = 5;
  max_asteroid = 20;
  max_fire =5;

  laser_speed=10;
  stars_volume = 10;
  stars_volume2 = 7;
{  aster_speed = 3;
  speed = 3;}
  stars_speed = 1;
  stars_speed2 = 1;

 type
  Gamer = record
   Name : string;
   Scoore : longint;
  end;
  asteroids = record
   numb : byte;
   ast : array[1..max_asteroid] of TAsteroid;
  end;
  fires = record
   numb : byte;
   f : array[1..max_fire] of TFire;
  end;
  lasers = record
   numb : byte;
   l : array[1..max_laser] of TLaser;
  end;
  star_point = record
    Life : Boolean;
    x,y : integer;
  end;

 var
  seting : text;
  Del_Time : byte;
  speed, aster_speed : byte;
  User : byte;
  destroit, score, time : longint;
  level : word;
  j : integer;
  asteroid, panel, stars : Img;
  ship : ^TTaurus;
  Aster : asteroids;
  Fr : fires;
  Ls : lasers;
  Numb_stars : word;
  Sp : array[1..max_star] of star_point;
  Numb_stars2 : word;
  Sp2 : array[1..max_star] of star_point;
  Password, PLaser, PShield : Boolean;
  PBuffer : string;

 Procedure L(fname : string; x,y : integer);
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

 Procedure Disk;
  begin
   FillScreen(black);
   L('IMAGE\disk.gmb',110,60);
   Screen;
  end;

 Procedure SetConst;
  begin
   case User of
   1: begin
       aster_speed:=1;
       speed := 5;
      end;
   2: begin
       aster_speed:=3;
       speed := 3;
      end;
   3: begin
       aster_speed:=4;
       speed := 3;
      end;
   end;
  end;

 Procedure Init;
  var
   a : integer;

  begin
    Disk;
    SetConst;
    FillScreen(black);
    stars:=Load('IMAGE\stars.gmb');
    panel:=Load('IMAGE\panel.gmb');
    asteroid:=Load('IMAGE\ast_1.gmb');
    fire[1]:=Load('IMAGE\fire_1.gmb');
    fire[2]:=Load('IMAGE\fire_2.gmb');
    fire[3]:=Load('IMAGE\fire_3.gmb');
    fire[4]:=Load('IMAGE\fire_4.gmb');
    laser:=Load('IMAGE\laser.gmb');
    Gameover:=Load('IMAGE\gameover.gmb');
    New(ship);
    Ship^.Init(20,170);
    for a:=1 to max_asteroid do
     begin
       Aster.ast[a].Init(0,0);
       Aster.ast[a].cadr[1]:=asteroid;
     end;
   for a:=1 to max_laser do Ls.l[a].Life:=False;
   for a:=1 to max_fire do Fr.f[a].Life:=False;
   for a:=1 to max_star do Sp[a].Life:=False;
   for a:=1 to max_star2 do Sp2[a].Life:=False;
   Aster.numb:=0;
   Fr.numb:=0;
   {TSound:=False;}
   Numb_Stars:=0;
   Numb_Stars2:=0;
   PLaser:=False;
   PShield:=False;
   Password:=False;
  end;

 Procedure Draw_Status;
  var
   a,b,j : integer;

  begin
   Paste(0,0,panel);
   for j:=1 to ship^.laser do
    for a:=0 to 5 do
     for b:=0 to 3 do
      Put(b+60+j*5,a+7,160);

  if ship^.shield>0 then
   for j:=1 to ship^.shield do
    for a:=0 to 5 do
     for b:=0 to 3 do
      Put(b+227+j*5,a+7,190);

  end;

 Procedure View;
  var
   a : integer;

  begin
   Paste(0,0,stars); {рисуем звезды}
   for a:=1 to max_star2 do
    if Sp2[a].Life=True then Put(Sp2[a].x,Sp2[a].y,star_color2);
   for a:=1 to max_star do
    if Sp[a].Life=True then Put(Sp[a].x,Sp[a].y,star_color);
   Ship^.Screen;
   for a:=1 to max_asteroid do
    if Aster.ast[a].Life=True then Aster.ast[a].Screen;
   for a:=1 to max_fire do
    if Fr.f[a].Life=True then Fr.f[a].Screen;
   for a:=1 to max_laser do
    if Ls.l[a].Life=True then Ls.l[a].Screen;
   Draw_Status;
   Screen;
  end;

 Procedure Asteroid_Rain;
  var
   a : integer;

  begin
   for a:=1 to max_asteroid do
    if Aster.ast[a].Life=True then
     begin
      Aster.ast[a].y:=Aster.ast[a].y+aster_speed;
      if Aster.ast[a].y>190 then
        begin
         Aster.ast[a].Life:=False;
         Dec(Aster.numb);
        end;
     end;
  end;

 Procedure New_Star;
  var
   i,j : integer;

  begin
  if numb_stars<max_star then
    begin
     j:=1;
     while Sp[j].Life=True do Inc(j);
     i:=Random(315);
     Sp[j].x:=i+2;
     Sp[j].y:=20;
     Sp[j].Life:=True;
     Inc(numb_stars);
    end;
  end;

 Procedure New_Star2;
  var
   i,j : integer;

  begin
  if numb_stars2<max_star2 then
    begin
     j:=1;
     while Sp2[j].Life=True do Inc(j);
     i:=Random(315);
     Sp2[j].x:=i+2;
     Sp2[j].y:=20;
     Sp2[j].Life:=True;
     Inc(numb_stars2);
    end;
  end;

 Procedure New_Laser;
   var
    i,j : integer;
   begin
     if ship^.laser>=1 then
       begin
        if TSound then Sound(1200);
        i:=1;
        while Ls.l[i].Life=True do Inc(i);
        ls.l[i].Init(ship^.x+8,ship^.y-2);
        Ls.l[i].Life:=True;
        Inc(Ls.numb);
        {if not PLaser then} Dec(ship^.laser);
       end;
   end;

 Procedure Gaming;
 {Игра}
  var
   G : Boolean; {переменная игры}
   ch : char;
   l : word;
   reload, r : word;
   repair, rp : word;
   st, st2 : word;
   StarMoving : Boolean;
   lb,b : integer;
   ux,uy, lux, luy : integer;

   Procedure Choise;
    begin
      ch:=Readkey;
      if (ch>='a') and (ch<='z') or (ch>='A') and (ch<='Z')
         or (ch=' ') then PBuffer:=PBuffer+ch;
      if ch=#27 then G:=False;
      if ch=#13 then
        begin
          New_Laser;
          if (PBuffer='laser') or (PBuffer='LASER')
           then
            begin
             PLaser:=True;
             Password:=True;
             PBuffer:='';
            end;
          if (PBuffer='god') or (PBuffer='GOD')
           then
            begin
             PShield:=True;
             Password:=True;
             PBuffer:='';
            end;
        end;
      if ch=#0 then
       begin
         ch:=ReadKey;
         case ch of
         #75 : begin
                ship^.SetCord(ship^.x-speed,ship^.y);
               end;
         #77 : begin
                ship^.SetCord(ship^.x+speed,ship^.y);
               end;
         end;
       end;
    end;

    Procedure New_Asteroid;
    {Создание нового астероида}
     var
      i,j : integer;

     begin
      i:=1;
      while Aster.ast[i].Life=True do Inc(i);
      j:=Random(300);
      Aster.ast[i].Init(j,0);
      Aster.ast[i].Life:=True;
      Inc(Aster.numb);
     end;

   Procedure New_Fire(xx,yy : integer);
     var
      i : integer;
     begin
      i:=1;
      while Fr.f[i].Life=True do Inc(i);
      Fr.f[i].Init(xx,yy);
      Fr.f[i].Life:=True;
      Inc(Fr.numb);
     end;

   Procedure Analis;
   {Анализ игоровой ситуации}
    var
     i,j : integer;

    begin
     for j:=1 to max_star do
       if Sp[j].Life=True then
        begin
         Sp[j].y:=Sp[j].y+stars_speed;
         if Sp[j].y>190 then
           begin
            Sp[j].Life:=False;
            Dec(Numb_Stars);
           end;
        end;

    if StarMoving then
      begin
       StarMoving:=False;
       for j:=1 to max_star2 do
         if Sp2[j].Life=True then
          begin
           Sp2[j].y:=Sp2[j].y+stars_speed2;
           if Sp2[j].y>190 then
             begin
              Sp2[j].Life:=False;
              Dec(Numb_Stars2);
             end;
          end;
      end
      else StarMoving:=True;

     {анализ взрывов}
     for j:=1 to max_fire do
      if Fr.f[j].Life=True then Fr.f[j].SetCadr;

     {анализ выстрелов}
     for j:=1 to max_laser do
      if Ls.l[j].Life=True then
        begin
         ls.l[j].y:=ls.l[j].y-laser_speed;
         if ls.l[j].y<12 then
          begin
           Dec(Ls.numb);
           Ls.l[j].Life:=False;
          end;
         for i:=1 to max_asteroid do
          if aster.ast[i].Life=True then
           if (ls.l[j].x>aster.ast[i].x) and (ls.l[j].x<aster.ast[i].x+20) then
            if ls.l[j].y<aster.ast[i].y+20 then
              begin
               Inc(destroit);
               aster.ast[i].Life:=False;
               Ls.l[j].Life:=False;
               Dec(Aster.numb);
               Dec(Ls.numb);
               New_Fire(aster.ast[i].x,aster.ast[i].y);
               score:=score+100;
              end;
        end;

     {Анализ столкновения с астероидами}
     for i:=1 to max_asteroid do
      if aster.ast[i].Life=True then
       if (aster.ast[i].y>160) and (aster.ast[i].y<180)then
        if (aster.ast[i].x>ship^.x-20) and (aster.ast[i].x<ship^.x+20) then
         begin
          aster.ast[i].Life:=False;
          Dec(Aster.numb);
          Dec(ship^.shield);
          New_Fire(aster.ast[i].x,aster.ast[i].y);
         end;
    end;

  Procedure Stand;
   begin
    InitMouse;
    lux:=ship^.x;
    luy:=ship^.y;
    destroit:=0;
    time:=0;
    score:=0;
    level:=14;
    case User of
    1: reload:=35;
    2: reload:=80;
    3: reload:=160;
    end;
    r:=0;
    repair:=1000;
    rp:=0;
    st:=0;
    st2:=0;
    G:=True;
   end;

  begin
   Stand;
   repeat
    repeat
     Ship^.SetCadr;
     Asteroid_Rain;
     Analis;
     Inc(score);
     Inc(time);

     Inc(st);
     if st=stars_volume then
      begin
       New_Star;
       st:=0;
      end;

     Inc(st2);
     if st2=stars_volume2 then
      begin
       New_Star2;
       st2:=0;
      end;

     Inc(r);
     if r>=reload then
      begin
       r:=0;
       if ship^.laser<12 then Inc(ship^.laser);
      end;

     Inc(rp);
     if rp>=repair then
      begin
       rp:=0;
       if ship^.shield<5 then Inc(ship^.shield);
       Dec(level);
       if level<3 then level:=3;
      end;

     l:=Random(level);
     if (l=0) and (Aster.Numb<max_asteroid) then New_Asteroid;
     {mouse}
     lb:=b;
     b:=GetButton;
     if (b=1) and (lb<>b) then New_Laser;
     ux:=GetX div 2;
     uy:=GetY;
     if ux<lux then ship^.SetCord(ux,ship^.y);
     if ux>lux then ship^.SetCord(ux,ship^.y);
     lux:=ux;
     luy:=uy;
     View;
     Delay(Del_Time);
     NoSound;
     if ship^.shield<1 then
       begin
         PasteSpecial(80,40,0,gameover);
         Screen;
         Delay(2500);
       repeat
         repeat until keypressed;
         ch:=ReadKey;
       until ch=#13;
         Exit;
       end;
    until keypressed;
    Choise;
   until G=False;
  end;



 Procedure Info;
  var
   tt : integer;
   f : file of gamer;
   m : array[1..10] of gamer;
   index : array[1..10] of Boolean;
   b : gamer;

    Procedure Op;
     var
      a : integer;

     begin
      Reset(f);
      for a:=1 to 10 do
       Read(f,m[a]);
      Close(f);
     end;

    Procedure ViewRes;
     var
      a : integer;

     begin
      SetCursor(7,0);
      TextBackGround(blue);
      TextColor(13);
      ClrScr;
      GoToXY(12,1);
      Write('Лутшие результаты');
      Rect(3,2,12,34,2);
      Vertical(20,2,12,3);
      for a:=1 to 10 do
       begin
        if Index[a]=True then TextColor(yellow)
         else TextColor(13);
        GoToXY(4,a+2);
        Write(m[a].name);
        GoToXY(21,a+2);
        Write(m[a].scoore);
       end;
      GoToXY(12,24);
      Write('Press any key...');
     end;

    Procedure Rec;
     var
      a : integer;
     begin
       Rewrite(f);
       for a:=1 to 10 do Write(f,m[a]);
       Close(f);
     end;

    Procedure Sort;
     var
      y : Gamer;
      yy : Boolean;
      a,u : integer;

     begin
      for a:=1 to 9 do
       for u:=1 to 9 do
        if m[u].Scoore<m[u+1].Scoore then
         begin
          y:=m[u];
          m[u]:=m[u+1];
          m[u+1]:=y;
          yy:=Index[u];
          Index[u]:=Index[u+1];
          Index[u+1]:=yy;
         end;
     end;

    Procedure Add;

     begin
      if Score>m[1].Scoore then Writeln('Вы достигли лутшего результата !!!')
      else Writeln('У Вас один из лутших результатов !!!');
      Write('Введите Ваше имя : ');
      Readln(b.name);
      b.Scoore:=Score;
      m[10]:=b;
      Index[10]:=True;
      Sort;
      Rec;
     end;

  begin
   for tt:=1 to 10 do Index[tt]:=False;
   case User of
   1: Assign(f,'easy.bst');
   2: Assign(f,'medium.bst');
   3: Assign(f,'hard.bst');
   end;
   TextMode(CO40);
   TextColor(13);
   Op;
   Writeln('Ваш счет : ', Score);
   Writeln('Вы уничтожили ',destroit,' астероидов');
   Writeln('Уровень : ', level-2);
   if Score>m[10].Scoore then Add
   else
    begin
     Repeat until keypressed;
     ReadKey;
    end;
   ViewRes;
   Repeat until keypressed;
   ReadKey;
  end;


  Function SetLevel : byte;
   var
    fon,e,m,h,le,lm,lh : Img;
    cs, active : byte;
    xx,yy, b : integer;

      Procedure DrawCursor(x1,y1 : integer);
       begin
        Line(x1,y1,x1+7,y1+7,190);
        Line(x1,y1,x1+4,y1+7,190);
        Line(x1,y1,x1+7,y1+4,190);
       end;


      Procedure VV;
       begin
         FillScreen(black);
         if active=1 then PasteSpecial(95,30,0,le)
          else PasteSpecial(95,30,0,e);
         if active=2 then PasteSpecial(80,70,0,lm)
          else PasteSpecial(80,70,0,m);
         if active=3 then PasteSpecial(95,110,0,lh)
          else PasteSpecial(95,110,0,h);
         DrawCursor(xx,yy);
         Screen;
       end;

    Procedure SetVisual;
     begin
      if (xx>95) and (xx<195) and
         (yy>30) and (yy<60) then
          begin
            if active<>1 then
             if TSound then
              begin
                Sound(200);
                Delay(100);
                NoSound;
              end;
             active:=1;
          end
      else
      if (xx>80) and (xx<200) and
         (yy>70) and (yy<100) then
          begin
            if active<>2 then
             if TSound then
              begin
                Sound(200);
                Delay(100);
                NoSound;
              end;
             active:=2;
          end
      else
      if (xx>95) and (xx<195) and
         (yy>110) and (yy<140) then
         begin
            if active<>3 then
             if TSound then
              begin
                Sound(200);
                Delay(100);
                NoSound;
              end;
             active:=3;
          end
      else active:=0;
     end;

   begin
    Disk;
    FillScreen(black);
    e:=Load('IMAGE\easy.gmb');
    le:=Load('IMAGE\easy_l.gmb');
    m:=Load('IMAGE\medium.gmb');
    lm:=Load('IMAGE\medium_l.gmb');
    h:=Load('IMAGE\hard.gmb');
    lh:=Load('IMAGE\hard_l.gmb');
    active:=0;
    cs:=0;
   { InitMouse;}

    Repeat
     xx:=GetX div 2;
     yy:=GetY;
     SetVisual;
     b:=GetButton;
     if b=1 then
      begin
       case active of
       1: cs:=1;
       2: cs:=2;
       3: cs:=3;
       end;
      end;
     VV;
    until cs>0;

    FreeMem(e,3755);
    FreeRAM(le,120,30);
    FreeRAM(m,120,30);
    FreeRAM(lm,120,30);
    FreeRAM(h,120,30);
    FreeRAM(lh,120,30);
    SetLevel:=cs;
   end;

Procedure Ggm;
 begin
   Randomize;
   User:=SetLevel;
   Init;
   Gaming;
   CloseBIOS_256;
   {Осврбрждаем память}
    FreeRAM(stars,319,199);
    FreeRAM(asteroid,19,19);
    FreeRAM(fire[1],19,19);
    FreeRAM(fire[2],19,19);
    FreeRAM(fire[3],19,19);
    FreeRAM(fire[4],19,19);
    FreeRAM(panel,319,19);
    FreeRAM(gameover,199,99);
    FreeRAM(laser,3,8);
    FreeRAM(ship^.cadr[1],19,19);
    FreeRAM(ship^.cadr[2],19,19);
    FreeRAM(ship^.cadr[3],19,19);
    FreeRAM(ship^.cadr[4],19,19);
    FreeRAM(ship^.cadr[5],19,19);
    FreeRAM(ship^.cadr[6],19,19);
    FreeRAM(ship^.cadr[7],19,19);
    FreeRAM(ship^.cadr[8],19,19);
    Dispose(ship);

   Info;
 end;


 Procedure Menu;
  var
   Mex : Boolean;
   fon : Img;
   xx,yy,b : integer;
   active : byte;
   m1,m2,m3,m2_a,m2_b : Img;
   am1,am2,am3,am2_a,am2_b : Img;

     Procedure DrawCursor(x1,y1 : integer);
       begin
        Line(x1,y1,x1+7,y1+7,190);
        Line(x1,y1,x1+4,y1+7,190);
        Line(x1,y1,x1+7,y1+4,190);
       end;

    Procedure In_Menu;
     begin
      InitMouse;
      active:=0;
      fon:=Load('IMAGE\galaxy.gmb');
      m1:=Load('IMAGE\m1.gmb');
      m2:=Load('IMAGE\m2.gmb');
      m2_a:=Load('IMAGE\m2_a.gmb');
      m2_b:=Load('IMAGE\m2_b.gmb');
      m3:=Load('IMAGE\m3.gmb');
      am1:=Load('IMAGE\am1.gmb');
      am2:=Load('IMAGE\am2.gmb');
      am2_a:=Load('IMAGE\am2_a.gmb');
      am2_b:=Load('IMAGE\am2_b.gmb');
      am3:=Load('IMAGE\am3.gmb');
     end;

   Procedure Down_Menu;
    begin
     FreeRAM(fon,319,199);
     FreeRAM(m1,200,25);
     FreeRAM(m2,200,25);
     FreeRAM(m2_a,100,25);
     FreeRAM(m2_b,100,25);
     FreeRAM(m3,100,25);
     FreeRAM(am1,200,25);
     FreeRAM(am2,200,25);
     FreeRAM(am2_a,100,25);
     FreeRAM(am2_b,100,25);
     FreeRAM(am3,100,25);
    end;

   Procedure Menu_View;
    begin
     Paste(0,0,fon);
     if active=1 then PasteSpecial(70,40,0,am1)
      else PasteSpecial(70,40,0,m1);
     if active=2 then PasteSpecial(70,70,0,am2)
      else PasteSpecial(70,70,0,m2);
     if active=2 then
      if TSound=True then PasteSpecial(185,70,0,am2_a)
       else PasteSpecial(185,70,0,am2_b)
     else
      if TSound=True then PasteSpecial(185,70,0,m2_a)
       else PasteSpecial(185,70,0,m2_b);
     if active=3 then PasteSpecial(70,100,0,am3)
      else PasteSpecial(70,100,0,m3);

     DrawCursor(xx,yy);
     Screen;
    end;

    Procedure SetActive;
     begin
      if (xx>70) and (xx<200) and
         (yy>40) and (yy<65) then
         begin
         if active<>1 then
          if TSound then
           begin
            Sound(200);
            Delay(50);
            NoSound;
           end;
          active:=1;
         end
      else
      if (xx>70) and (xx<250) and
         (yy>70) and (yy<95) then
         begin
         if active<>2 then
          if TSound then
           begin
            Sound(200);
            Delay(50);
            NoSound;
           end;
          active:=2;
         end
      else
       if (xx>70) and (xx<200) and
         (yy>100) and (yy<125) then
         begin
         if active<>3 then
          if TSound then
           begin
            Sound(200);
            Delay(50);
            NoSound;
           end;
          active:=3;
         end
      else active:=0;

     end;

    Procedure Fd;
     begin
      Down_Menu;
      Ggm; {NewGame}

      SetBIOS_256;
      Disk;
      In_Menu;
      Mex:=False;
     end;

    Procedure Sh;
     begin
      b:=GetButton;
      if b=1 then
       begin
         case active of
         1: Fd;
         2: begin
             if TSound then TSound:=False
                else TSound:=True;
             Delay(200);
            end;
         3: Mex:=True;
         end;
       end;
     end;

  begin
   TSound:=True;
   Assign(seting,'setup.set');
   Reset(seting);
   Read(seting,Del_Time);
   Close(seting);
   SetBIOS_256;
   Disk;
   In_Menu;
   Mex:=False;
   repeat
    xx:=GetX div 2;
    yy:=GetY;
    SetActive;
    Sh;
    Menu_View;
   until Mex=True;
   Down_Menu;
   CloseBIOS_256;
  end;

 begin
  Menu;
 end.
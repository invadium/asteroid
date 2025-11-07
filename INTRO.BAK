Program Intro;
 Uses Crt, S256;
 var
  cadr : array[1..9] of Img;
  shock : Img;
  stars : Img;
  c : byte;
  Way : Boolean;
  Time : word;
  cord : byte;

 Procedure Disk;
  begin
   FillScreen(black);
   LoadTo('IMAGE\disk.gmb',110,60);
   Screen;
  end;

 Procedure Seting;
  var
   s : string;
   i : integer;

  begin
   for i:=1 to 9 do
    begin
     Str(i,s);
     cadr[i]:=Load('IMAGE\aster'+s+'.gmb');
    end;
    stars:=Load('IMAGE\stars.gmb');
    shock:=Load('IMAGE\shock.gmb');
    Way:=True;
    c:=9;
    Time:=0;
    cord:=200;
  end;

 Procedure Shoting;
  var
   i : integer;

  begin
   for i:=1 to 9 do FreeRAM(cadr[i],200,50);
   FreeRAM(stars,319,199);
   FreeRAM(shock,300,30);
  end;

 Procedure Sh;
  begin
   if cord>100 then cord:=cord-2;
   PasteSpecial(30,cord,0,shock);
  end;

 Procedure Scr;
  begin
   Paste(0,0,stars);
   PasteSpecial(40,50,0,cadr[c]);
   if Time>16 then Sh;
   Screen;
   if Way then
    begin
     Dec(c);
     if c=0 then
      begin
       c:=1;
       Way:=False;
      end;
    end
    else
     begin
      Inc(c);
      if c=10 then
       begin
        c:=9;
        Way:=True;
       end;
     end;

   Delay(100);
   Inc(Time);
  end;

 begin
  SetBIOS_256;
  Disk;
  Seting;

  Repeat Scr until keypressed;
  Shoting;
  CloseBIOS_256;
 end.
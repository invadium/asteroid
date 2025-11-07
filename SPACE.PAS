Unit Space;

 interface
  Uses Sprites, S256, Crt;
  type
  TAsteroid = object(TSprite)
   Life : Boolean;
   constructor Init(xx,yy : integer);
  end;

  TTaurus = object(TSprite)
   shield, laser : byte;
   constructor Init(xx,yy : integer);
   procedure SetCord(xx,yy : integer);
  end;

  TFire = object(TSprite)
   Life : Boolean;
   constructor Init(xx,yy : integer);
   procedure SetCadr;
   end;

  TLaser = object(TSprite)
   Life : Boolean;
   constructor Init(xx,yy : integer);
  end;

 var
  fire : array[1..4] of Img;
  laser : Img;
  gameover : Img;
  TSound : Boolean;

 implementation

 {TTaurus}
  constructor TTaurus.Init(xx,yy : integer);
    begin
     shield:=5;
     laser:=12;
     numb:=8;
     c:=1;
     cadr[1]:=Load('Image\taurus_1.gmb');
     cadr[2]:=Load('Image\taurus_1.gmb');
     cadr[3]:=Load('Image\taurus_2.gmb');
     cadr[4]:=Load('Image\taurus_2.gmb');
     cadr[5]:=Load('Image\taurus_3.gmb');
     cadr[6]:=Load('Image\taurus_3.gmb');
     cadr[7]:=Load('Image\taurus_2.gmb');
     cadr[8]:=Load('Image\taurus_2.gmb');
     x:=xx;
     y:=yy;
     lx:=xx;
     ly:=yy;
     h:=19;
     w:=19;
     clear:=0;
     Film:=False;
    end;

  procedure TTaurus.SetCord(xx,yy : integer);
   begin
     lx:=x;
     ly:=y;
     x:=xx;
     y:=yy;
     if x<16 then x:=16;
     if x>299 then x:=299;

   end;

 {TAsteroid}
   constructor TAsteroid.Init(xx,yy : integer);
    begin
     numb:=1;
     c:=1;
     x:=xx;
     y:=yy;
     lx:=xx;
     ly:=yy;
     h:=19;
     w:=19;
     clear:=0;
     Film:=False;
     Life:=False;
    end;

   {TFire}
   constructor TFire.Init(xx,yy : integer);
    begin
     numb:=16;
     c:=1;
     cadr[1]:=fire[1];
     cadr[2]:=fire[1];
     cadr[3]:=fire[2];
     cadr[4]:=fire[2];
     cadr[5]:=fire[3];
     cadr[6]:=fire[4];
     cadr[7]:=fire[4];
     cadr[8]:=fire[4];
     cadr[9]:=fire[3];
     cadr[10]:=fire[3];
     cadr[11]:=fire[2];
     cadr[12]:=fire[2];
     cadr[13]:=fire[3];
     cadr[14]:=fire[3];
     cadr[15]:=fire[4];
     cadr[16]:=fire[4];
     x:=xx;
     y:=yy;
     lx:=xx;
     ly:=yy;
     h:=19;
     w:=19;
     clear:=0;
     Film:=False;
     Life:=True;
    end;

   procedure TFire.SetCadr;
    begin
     if TSound then Sound(1800 div c);
     Inc(c);
     if c=16 then
      begin
        Life:=False;
      end
    end;
 {End TFire}

 {TLaser}
  constructor TLaser.Init(xx,yy : integer);
   begin
     numb:=1;
     c:=1;
     cadr[1]:=laser;
     x:=xx;
     y:=yy;
     lx:=xx;
     ly:=yy;
     h:=19;
     w:=19;
     clear:=0;
     Film:=False;
     Life:=True;
   end;

 end.
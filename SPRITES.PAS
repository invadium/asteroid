Unit Sprites;
{Спрайт - обьект}
 interface
  Uses S256;
  const
   max_cadr = 100;

  type
   TSprite = object
    x,y : integer;                       {Координаты спрайта}
    lx,ly : integer;                     {Прошлые координаты}
    h,w : integer;                       {Ширина и высота спрайта}
    numb : byte;                         {количество кадров спрайта}
    c : byte;                            {номер текущего кадра}
    clear : byte;                        {Байт прозрачного цвета}
    Film : Boolean;                      {Был ли уже показ спрайта}
    cadr : array[1..max_cadr] of pointer;{Массив кадров}
    Buff : pointer;
    procedure SetCord(xx,yy : integer);  {Установка координат спрайта}
    procedure SetCadr;                   {Установка следуйщего кадра}
    procedure Screen;                    {Вывод спрайта на экран}
   end;



 implementation

 {TSprite}
   procedure TSprite.SetCord(xx,yy : integer);
   {Установка координат спрайта}
    begin
     lx:=x;
     ly:=y;
     x:=xx;
     y:=yy;
    end;

   procedure TSprite.SetCadr;
    begin
     if c=numb then c:=1
      else Inc(c);
    end;

   procedure TSprite.Screen;
    begin
    { if Film=False then
      begin
       Buff:=BCopy(x,y,h,w);
       PasteSpecial(x,y,clear,cadr[c]);
       Film:=True;
      end
      else
       begin
        Paste(lx,ly,Buff);
        Buff:=BCopy(x,y,h,w);
        PasteSpecial(x,y,clear,cadr[c]);
       end;}
      PasteSpecial(x,y,clear,cadr[c]);
    end;

 end.
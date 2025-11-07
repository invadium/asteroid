Unit BText;
interface
  Uses Crt;

  procedure Rect(x,y,h,w,t : integer);
  procedure SetCursor(cur1, cur2 : byte);
  procedure Vertical(x,y,h,t : integer);
  procedure Horizontal(x,y,w,t : integer);
  procedure Cross(x,y,t : integer);
  function Dialog(d_name,d1,d2,d3 : string;
                 b1,b2 : string;
                 u : byte) : byte;

implementation

procedure SetCursor(cur1, cur2 : byte); assembler;
  asm
   mov ah, 01
   mov ch,cur1
   mov cl,cur2
   int 10h
  end;

function Dialog(d_name,d1,d2,d3 : string;
                 b1,b2 : string;
                 u : byte) : byte;
  var
   a : integer;
   cr : byte;
   ch : char;
   FF : Boolean;
   bb1, bb2 : string[14];

  begin
  bb1:=b1;
  bb2:=b2;
  cr:=u;
  TextBackGround(Black);
  for a:=1 to 9 do
    begin
      GoToXY(21,7+a);
      Write('                                        ');
    end;

   TextBackGround(LightGray);
  for a:=1 to 8 do
    begin
      GoToXY(20,7+a);
      Write('                                        ');
    end;
   Rect(20,7,9,40,2);
   GoToXY(25,8);
   TextColor(Red);
   Write(d_name);
   TextColor(Blue);
   GoToXY(21,10);
   Write(d1);
   GoToXY(21,11);
   Write(d2);
   GoToXY(21,12);
   Write(d3);
   FF:=False;

   repeat
     GoToXY(27,14);
     if cr=1 then TextColor(yellow);
     Write(bb1);
     if cr=1 then TextColor(blue);
     GoToXY(40,14);
     if cr=2 then TextColor(yellow);
     Write(bb2);
     if cr=2 then TextColor(blue);
     repeat until keypressed;
     ch:=ReadKey;
     if ch=#13 then FF:=True;
     if ch=#27 then
      begin
       cr:=1;
       FF:=True;
      end;
     if ch=#0 then
      begin
       ch:=ReadKey;
       case ch of
       #75: if cr=1 then cr:=2 else cr:=1;
       #77: if cr=1 then cr:=2 else cr:=1;
       end;
      end;
   until FF;

   TextBackGround(blue);
   TextColor(white);
   Dialog:=cr;
  end;


procedure Cross(x,y,t : integer);
 var
  ch : char;
 begin
  case t of
  1: ch:='Å';
  2: ch:='Î';
  3: ch:='×';
  4: ch:='Ø';
  end;
  GoToXY(x,y);
  Write(ch);
 end;

procedure Vertical(x,y,h,t : integer);
{¢ë¢®¤ «¨­¨¨}
 var
  a : integer;
  ch : char;

 begin
  GoToXY(x,y);
  case t of
  1 : Write('Â');
  2 : Write('Ë');
  3 : Write('Ñ');
  4 : Write('Ò');
  end;

  GoToXY(x,y+h-1);
  case t of
  1 : Write('Á');
  2 : Write('Ê');
  3 : Write('Ï');
  4 : Write('Ð');
  end;

  if (t=1) or (t=3) then ch:='³'
   else ch:='º';
  for a:=1 to h-2 do
   begin
    GoToXY(x,y+a);
    Write(ch);
   end;
 end;

procedure Horizontal(x,y,w,t : integer);
{¢ë¢®¤ «¨­¨¨}
 var
  a : integer;
  ch : char;

 begin
  GoToXY(x,y);
  case t of
  1 : Write('Ã');
  2 : Write('Ì');
  3 : Write('Ç');
  4 : Write('Æ');
  end;

  GoToXY(x+w-1,y);
  case t of
  1 : Write('´');
  2 : Write('¹');
  3 : Write('¶');
  4 : Write('µ');
  end;
  if (t=1) or (t=3) then ch:='Ä'
   else ch:='Í';
  for a:=1 to w-2 do
   begin
    GoToXY(x+a,y);
    Write(ch);
   end;
 end;

procedure Rect(x,y,h,w,t : integer);
 {‚ë¢®¤ ª¢ ¤à â  ¢ â¥ªáâ®¢®¬ à¥¦¨¬¥}
  var
   a : integer;
   ch : char;

  begin
   GoToXY(x,y);
   if t=1 then Write('Ú')
    else Write('É');
   GoToXY(x+w-1,y);
   if t=1 then Write('¿')
    else Write('»');
   GoToXY(x,y+h-1);
   if t=1 then Write('À')
    else Write('È');
   GoToXY(x+w-1,y+h-1);
   if t=1 then Write('Ù')
    else Write('¼');
   if t=1 then ch:='Ä'
    else ch:='Í';
   for a:=1 to w-2 do
    begin
     GoToXY(x+a,y);
     Write(ch);
    end;
   for a:=1 to w-2 do
    begin
     GoToXY(x+a,y+h-1);
     Write(ch);
    end;
   if t=1 then ch:='³'
    else ch:='º';
   for a:=1 to h-2 do
    begin
     GoToXY(x,y+a);
     Write(ch);
    end;
   for a:=1 to h-2 do
    begin
     GoToXY(x+w-1,y+a);
     Write(ch);
    end;
  end;


end.
Program Null;
 Uses CRT;
 type
  Gamer = record
   Name : string;
   Scoore : longint;
 end;
 var
  f : file of gamer;
  b : gamer;

 Procedure Rec;
  var
   a : integer;
  begin
   Rewrite(f);
   for a:=1 to 10 do
    Write(f,b);
   Close(f);
  end;

 begin
  ClrScr;
  b.Name:='Noname';
  b.Scoore:=100;
  Assign(f,'easy.bst');
  Rec;
  Assign(f,'medium.bst');
  Rec;
  Assign(f,'hard.bst');
  Rec;
  Writeln('Запись произведена...');
  Repeat until keypressed;
 end.
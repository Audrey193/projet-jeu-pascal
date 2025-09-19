unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls,crt;

type

  { TForm1 }

  TForm1 = class(TForm)
    appre: TLabel;
    Button1: TButton;
    Button2: TButton;
    compteur: TLabel;
    correct: TLabel;
    culture: TButton;
    demarrer: TButton;
    finir: TButton;
    football: TButton;
    Image1: TImage;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    mes: TLabel;
    nouvau: TButton;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Radio: TPanel;
    pays: TButton;
    propa: TRadioButton;
    propb: TRadioButton;
    propc: TRadioButton;
    quest: TLabel;
    rada: TRadioButton;
    rema: TLabel;
    reradc: TRadioButton;
    suivant: TButton;
    Timer1: TTimer;
    valider: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure cultureClick(Sender: TObject);
    procedure demarrerClick(Sender: TObject);
    procedure finirClick(Sender: TObject);
    procedure footballClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure Image1Click(Sender: TObject);
    procedure Image2Click(Sender: TObject);
    procedure nouvauClick(Sender: TObject);
    procedure paysClick(Sender: TObject);
    procedure suivantClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure validerClick(Sender: TObject);
  private
     questionFacile,questionDifficile,AF,BF,CF,AD,BD,CD,reponseFacile,reponseDifficile:array[1..25] of string;
     index: array[1..10] of integer;
     n,score:integer;

  public

  end;

var
  Form1: TForm1;
  TempsRestant:integer;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.paysClick(Sender: TObject);
var i,tr,valeur,j:integer;
begin
  score:=0;
  n:=0;
  //changement de fon d'ecran
  Image1.Picture.LoadFromFile('pay.jpg');
  Image2.Picture.LoadFromFile('pay1.jpg');
  // la visibilité des boutons
  Image4.Visible:=True;
   Panel4.Visible:=False;
   Label3.Visible:=False;
   Label1.Visible:=False;
   Radio.Visible:=False;
   Label2.Visible:=False;
   football.Visible:=False;
   culture.Visible:=False;
   pays.Visible:=False;

   // ALLIMENTATION DES TABLEAUS
       questionFacile[1]:='quelle est la capitale d''Algerie?';
    questionFacile[2]:='quelle est la capitale du Benin?';
    questionFacile[3]:='quelle est la capitale Ghana?';
    questionFacile[4]:='quelle est la capitale de la France?';
    questionFacile[5]:='quelle est la capitale du Japon?';
    questionFacile[6]:='quelle est la capitale du Maroc?';
    questionFacile[7]:='quelle est la capitale d'' Angola?';
    questionFacile[8]:='quelle est la capitale du Gabon?';
    questionFacile[9]:='quelle est la capitale d '' Espagne?';
    questionFacile[10]:='quelle est la capitale d''Grèce?';
    questionFacile[11]:='quelle est la capitale de Guinnée-bissau?';
    questionFacile[12]:='quelle est la capitale de la cote d''ivoire?';
    questionFacile[13]:='quelle est la capitale d''Irak';
    questionFacile[14]:='quelle est la capitale de l'' Inde?';
    questionFacile[15]:='quelle est la capitale d''Israel?';
    questionFacile[16]:='quelle est la capitale d''Italie?';
    questionFacile[17]:='quelle est la capitale d''Egypte?';
    questionFacile[18]:='quelle est la capitale de luxembourg?';
    questionFacile[19]:='quelle est la capitale de l'' ethiopie?';
    questionFacile[20]:='quelle est la capitale de la Libye?';
    questionFacile[21]:='quelle est la capitale de la russie?';
    questionFacile[22]:='quelle est la capitale de la chine?';
    questionFacile[23]:='quelle est la capitale du canada?';
    questionFacile[24]:='quelle est la capitale de l'' afrique du sud?';
    questionFacile[25]:='quelle est la capitale de la turquie?';

    //niveau difficile
questionDifficile[1]:='quelle est la capitale de bulgarie?';
questionDifficile[2]:='quelle est la capitale de la crotie?';
questionDifficile[3]:='quelle est la capitale de djoubouti?';
questionDifficile[4]:='quelle est la capitale de la Hongrie?';
questionDifficile[5]:='quelle est la capitale de jamaique?';
questionDifficile[6]:='quelle est la capitale de jordanie?';
questionDifficile[7]:='quelle est la capitale de lituanie?';
questionDifficile[8]:='quelle est la capitale de koweite?';
questionDifficile[9]:='quelle est la capitale de libéria?';
questionDifficile[10]:='quelle est la capitale de Laos?';
questionDifficile[11]:='quelle est la capitale de la  Malawi?';
questionDifficile[12]:='quelle est la capitale de la madagascar?';
questionDifficile[13]:='quelle est la capitale de la Macedoine du nord ?';
questionDifficile[14]:='quelle est la capitale de l'' irlande?';
questionDifficile[15]:='quel est la capitale de l''iran?';
questionDifficile[16]:='quel est la capitale de la colombie?';
questionDifficile[17]:='quel est la capitale de la chili ?';
questionDifficile[18]:='quel est la capitale de érythrée?';
questionDifficile[19]:='quel est la capitale de l''equateur ?';
questionDifficile[20]:='quel est la capitale de la danemark?';
questionDifficile[21]:='quel est la capitale de l''indonésie?';
questionDifficile[22]:='quel est la capitale de la bosnie-Herzegovine?';
questionDifficile[23]:='quel est la capitale de la bolivie?';
questionDifficile[24]:='quel est la capitale de la cuba ?';
questionDifficile[25]:='quel est la capitale de comores?';

// proposition de reponse niveau facile
AF[1]:='A- Alger';
BF[1]:='B- lome';
CF[1]:='C- Seoul';
AF[2]:='A- Cotonou';
BF[2]:='B- Abomey';
CF[2]:='C- Calavi';
AF[3]:='A- Kumassi';
BF[3]:='B- Accra';
CF[3]:='C- Kétécrasi';
AF[4]:='A- Renes';
BF[4]:='B- Nantes';
CF[4]:='C- Paris';
AF[5]:='A- Tokyo';
BF[5]:='B- Pekin';
CF[5]:='C- Seoul';
AF[6]:='A- Cassanblaka';
BF[6]:='B- Rabat';
CF[6]:='C- Bangkok';
AF[7]:='A- Tirana';
BF[7]:='B- Stokolom';
CF[7]:='C- Luanda';
AF[8]:='A- Nassou';
BF[8]:='B- Banjul';
CF[8]:='C- Librevile';
AF[9]:='A- Barcelona';
BF[9]:='B- Madrid';
CF[9]:='C- Getafe';
AF[10]:='A- Athenes';
BF[10]:='B- Arthur';
CF[10]:='C- zeus';
AF[11]:='A- Conakry';
BF[11]:='B- Bissau';
CF[11]:='C- Bamako';
AF[12]:='A- Abidjan';
BF[12]:='B- caire';
CF[12]:='C- dohi';
AF[13]:='A- Bagdad';
BF[13]:='B- Morococo';
CF[13]:='C- Dublin';
AF[14]:='A- Tokyo';
BF[14]:='B- Pekin';
CF[14]:='C- New Delhi';
AF[15]:='A- Jerusalem';
BF[15]:='B- Golgota';
CF[15]:='C- Tarawa';
AF[16]:='A- Rome';
BF[16]:='B- Banjul';
CF[16]:='C- Tallim';
AF[17]:='A- Teheran';
BF[17]:='B- Suwa';
CF[17]:='C- Caire';
AF[18]:='A- Kington';
BF[18]:='B- Amman';
CF[18]:='C- Luxembourg';
AF[19]:='A- Riyad';
BF[19]:='B- Budapest';
CF[19]:='C- Addis-Abeba';
AF[20]:='A- Jakarta';
BF[20]:='B- Tripoli';
CF[20]:='C- Morovia';
AF[21]:='A- Maseru';
BF[21]:='B- Moscou';
CF[21]:='C- Riga';
AF[22]:='A- Tokyo';
BF[22]:='B- Pekin';
CF[22]:='C- New-Delhi';
AF[23]:='A- Quito';
BF[23]:='B- Otawa';
CF[23]:='C- Rouseau';
AF[24]:='A- Pretoria';
BF[24]:='B- Tbilissi';
CF[24]:='C- Jakarta';
AF[25]:='A- Belmopan';
BF[25]:='B- Sofia';
CF[25]:='C- Ankara';

//proposition de niveau difficile
AD[1]:='A- sofia';
BD[1]:='B- Gitega';
CD[1]:='C- Praia';
AD[2]:='A- San jose';
BD[2]:='B- Zagreb';
CD[2]:='C- Quito';
AD[3]:='A- Amman';
BD[3]:='B- Djibouti';
CD[3]:='C- Tarawa';
AD[4]:='A- Butapest';
BD[4]:='B- Tbilissi';
CD[4]:='C- Banjul';
AD[5]:='A- Beyrouth';
BD[5]:='B- Kingston';
CD[5]:='C- Amman';
AD[6]:='A- Tripoli';
BD[6]:='B- Vaduz';
CD[6]:='C- Nairobi';
AD[7]:='A- Vilnius';
BD[7]:='B- Male';
CD[7]:='C- Valette';
AD[8]:='A- lilongwe';
BD[8]:='B- koweite';
CD[8]:='C- Tripoli';
AD[9]:='A- Morovia';
BD[9]:='B- KUala-lumpur';
CD[9]:='C- Gitega';
AD[10]:='A- Reykjavik';
BD[10]:='B- Nairobi';
CD[10]:='C- Vientiane';
AD[11]:='A- Kuala-lumpur';
BD[11]:='B- Lilongwe';
CD[11]:='C- Tokyo';
AD[12]:='A- Antanarivo';
BD[12]:='B- Tegucigalpa';
CD[12]:='C- Helsinki';
AD[13]:='A- Lilongwe';
BD[13]:='B- Skopje';
CD[13]:='C- Riga';
AD[14]:='A- Dublin';
BD[14]:='B- New delhi';
CD[14]:='C- Jakarta';
AD[15]:='A- Bagdad';
BD[15]:='B- Teheran';
CD[15]:='C- Amman';
AD[16]:='A- San jose';
BD[16]:='B- Quito';
CD[16]:='C- Bogota';
AD[17]:='A- Santiago';
BD[17]:='B- Nicosie';
CD[17]:='C- Zagreb';
AD[18]:='A- Madrid';
BD[18]:='B- Tallin';
CD[18]:='C- asmara';
AD[19]:='A- Roseau';
BD[19]:='B- Quito';
CD[19]:='C- le caire';
AD[20]:='A- copenhangue';
BD[20]:='B- Morinie';
CD[20]:='C- Ottawa';
AD[21]:='A- Kingston';
BD[21]:='B- Jakarta';
CD[21]:='C- Geotrgeton';
AD[22]:='A- Sarajevo';
BD[22]:='B- Sucre';
CD[22]:='C- Belmopan';
AD[23]:='A- Praia';
BD[23]:='B- Sofia';
CD[23]:='C- Sucre';
AD[24]:='A- Quito';
BD[24]:='B- Copenhague';
CD[24]:='C- la Havane';
AD[25]:='A- Asmara';
BD[25]:='B- Havane';
CD[25]:='C- Moroni';

//reponseFacile
reponseFacile[1]:='A';
reponseFacile[2]:='A';
reponseFacile[3]:='B';
reponseFacile[4]:='C';
reponseFacile[5]:='A';
reponseFacile[6]:='B';
reponseFacile[7]:='C';
reponseFacile[8]:='C';
reponseFacile[9]:='B';
reponseFacile[10]:='A';
reponseFacile[11]:='B';
reponseFacile[12]:='A';
reponseFacile[13]:='A';
reponseFacile[14]:='C';
reponseFacile[15]:='A';
reponseFacile[16]:='A';
reponseFacile[17]:='C';
reponseFacile[18]:='C';
reponseFacile[19]:='C';
reponseFacile[20]:='B';
reponseFacile[21]:='B';
reponseFacile[22]:='B';
reponseFacile[23]:='B';
reponseFacile[24]:='A';
reponseFacile[25]:='C';

//reponseDifficille
reponseDifficile[1]:='A';
reponseDifficile[2]:='B';
reponseDifficile[3]:='B';
reponseDifficile[4]:='A';
reponseDifficile[5]:='B';
reponseDifficile[6]:='C';
reponseDifficile[7]:='C';
reponseDifficile[8]:='B';
reponseDifficile[9]:='C';
reponseDifficile[10]:='C';
reponseDifficile[11]:='B';
reponseDifficile[12]:='A';
reponseDifficile[13]:='B';
reponseDifficile[14]:='A';
reponseDifficile[15]:='B';
reponseDifficile[16]:='C';
reponseDifficile[17]:='A';
reponseDifficile[18]:='C';
reponseDifficile[19]:='B';
reponseDifficile[20]:='A';
reponseDifficile[21]:='B';
reponseDifficile[22]:='A';
reponseDifficile[23]:='B';
reponseDifficile[24]:='C';
reponseDifficile[25]:='C';



   // CHOIX ALEATOIRE POUR ALLIMENTER LE TABLEAU INDEX
   randomize;
   for i:=1 to 10 do begin

     valeur:=0;
   while valeur=0 do begin
   valeur:=random(25)+1;
   tr:=0;
   for j:=1 to i-1 do begin
   if valeur=index[j] then
   tr:=1;
   end;
   if tr=0 then
   index[i]:=valeur
   else
   valeur:=0
   end;
   end;
   mes.Visible:=True;
   demarrer.Visible:=True;
   mes.caption:='Bienvenue dans notre jeu pour commencer cliquer sur Demarrer';




end;


procedure TForm1.suivantClick(Sender: TObject);
begin
  n:=n+1;
  Panel2.Visible:=True;
  Panel3.Visible:=True;
  compteur.Visible:=True;
  rema.Visible:=True;
  rema.Caption:=' ';
     TempsRestant:=30;

     propb.Checked:=False;
     rada.Checked:=False;
     reradc.Checked:=False;

     Timer1.Enabled := True; // Démarrer le Timer



   //condition pour l'affichage des questions et propositions
   if n<=5 then begin
      quest.caption:='Question '+IntToStr(n)+': '+questionFacile[index[n]];
      rada.caption:=AF[index[n]];
      propb.caption:=BF[index[n]];
      reradc.caption:=CF[index[n]];
   end
   else begin
       quest.caption:='Question '+IntToStr(n)+': '+questionDifficile[index[n]];
       rada.caption:=AD[index[n]];
       propb.caption:=BD[index[n]];
       reradc.caption:=CD[index[n]];
   end;

   //controle de la visibilité
   Button1.Visible:=False;
   Button2.Visible:=False;
   nouvau.Visible:=False;
   appre.Visible:=False;
   correct.Visible:=False;
   suivant.Visible:=False;
   valider.Visible:=True;
   Radio.Visible:=True;
   quest.Visible:=True;

end;

procedure TForm1.Timer1Timer(Sender: TObject);
begin
  Dec(TempsRestant);  // Décrémentation du temps restant
  compteur.Caption :=IntToStr(TempsRestant) + ' s';

  if TempsRestant <= 0 then
  begin
    Timer1.Enabled := False; // Arrêter le timer
    rema.caption:='Temps écoulé !'; // Afficher un message
    // Ici, tu peux gérer la fin du temps, par exemple passer à la question suivante
  end;
end;

procedure TForm1.validerClick(Sender: TObject);
var choix:string;
begin
  if n<10 then begin
  Button1.Visible:=True;
  Button2.Visible:=True;
  valider.Visible:=False;
  Radio.Visible:=False;
  quest.Visible:=False;
  Panel2.Visible:=False;
  Panel3.Visible:=False;
  suivant.Visible:=True;
  appre.Visible:=True;
  correct.Visible:=True;
  if Timer1.Enabled = False then
  choix:='H'
  else if rada.checked then
  choix:='A'
  else if propb.Checked then
  choix:='B'
  else if reradc.Checked then
  choix:='C'
  else
  choix:=' ';

  (*comparaison du choix avec la réponse'*)
  if choix='H' then  begin
    correct.Visible:=False;
    appre.Font.Color:=clRed;
    appre.Caption:='Temps écoulé ! ';
    end
  else
  if n<=5 then begin
  if choix=reponseFacile[index[n]] then begin
    appre.Caption:='Bravo! Bonne réponse';
    appre.Font.Color:=clGreen;
    correct.Visible:=False;
    score:=score+1;
  end
  else begin
  appre.caption:='Mauvaise réponse!';
  appre.Font.Color:=clRed;
  correct.Caption:='La bonne réponse est: '+reponseFacile[index[n]];
  correct.Font.Color:=clGreen
  end
  end
  else if choix=reponseDifficile[index[n]] then begin
    appre.Caption:='Bravo! Bonne réponse';
    appre.Font.Color:=clGreen;
    correct.Visible:=False;
    score:=score+1;
  end
  else begin
  appre.caption:='Mauvaise réponse!';
  appre.Font.Color:=clRed;
  correct.Caption:='La bonne réponse est: '+reponseDifficile[index[n]];
  correct.Font.Color:=clGreen;
  end;
  end
  // FIN DE PARTIE SI N<10
  else begin
  valider.Visible:=False;
  Radio.Visible:=False;
  quest.Visible:=False;
  compteur.Visible:=False;
  rema.Visible:=False;
  suivant.Visible:=False;
  finir.Visible:=True;
  appre.Visible:=True;
  correct.Visible:=True;
  if Timer1.Enabled = False then
  choix:='H'
  else
  if rada.checked then
  choix:='A'
  else if propb.Checked then
  choix:='B'
  else if reradc.Checked then
  choix:='C'
  else
  choix:=' ';

  (*comparaison du choix avec la réponse'*)
  if choix='H' then  begin
    correct.Visible:=False;
    appre.Font.Color:=clRed;
    appre.Caption:='Temps écoulé ! ';
    end
  else
  if n<=5 then begin
  if choix=reponseFacile[index[n]] then begin
    appre.Caption:='Bravo! Bonne réponse';
    appre.Font.Color:=clGreen;
    correct.Visible:=False;
    score:=score+1;
  end
  else
  begin
  appre.caption:='Mauvaise réponse!';
  appre.Font.Color:=clRed;
  correct.Caption:='La bonne réponse est: '+reponseFacile[index[n]];
  correct.Font.Color:=clGreen;
  end
  end
  else
  if choix=reponseDifficile[index[n]] then begin
    appre.Caption:='Bravo! Bonne réponse';
    appre.Font.Color:=clGreen;
    correct.Visible:=False;
    score:=score+1;
  end
  else begin
  appre.caption:='Mauvaise réponse!';
  appre.Font.Color:=clRed;
  correct.Caption:='La bonne réponse est: '+reponseDifficile[index[n]];
  correct.Font.Color:=clGreen;
  end;
  end;
  end;


procedure TForm1.footballClick(Sender: TObject);
var i,tr,valeur,j:integer;
begin
  score:=0;
  n:=0;
  //changement de fond d'éran

  Image1.Picture.LoadFromFile('foote12.jpg');
  Image2.Picture.LoadFromFile('foot1.jpg');
  // visibilité des bouton
   Image4.Visible:=True;
   Panel4.Visible:=False;
   Label3.Visible:=False;
   Radio.Visible:=False;
   Label1.Visible:=False;
   Label2.Visible:=False;
   football.Visible:=False;
   culture.Visible:=False;
   pays.Visible:=False;
   //remplissage de tableau
    questionFacile[1]:='quel joueur a remporté plus de ballon d''or?';
  questionFacile[2]:='quel est le club qui a remporté le plus de ligue de champions?';
  questionFacile[3]:='combien de joueurs composent une equipe de football su un terrain?';
  questionFacile[4]:='quelle équipe a remporté la ligue des nations de l"UEFA en 2019?';
  questionFacile[5]:='en quelle année la france a t''elle remporté la coupe du monde pour la première fois?';
  questionFacile[6]:='qui est l''actuel meilleur buteur de la première league anglaise?';
  questionFacile[7]:='quelle equipe a remporté la CAN en 2019?';
  questionFacile[8]:='quel joueur a marqué le plus de but dans l''histoire de la league des champions? ';
  questionFacile[9]:='quel est le nom du tournoi annuel de football inter-clubs européen?';
  questionFacile[10]:='quel clubs a remporté la coupe du monde des clubs de la FIFA en 2020?';
  questionFacile[11]:='quelle équipe a remporté la coupe du monde 2010?';
  questionFacile[12]:='en quelle année la pulga a-t-il remporté son premier ballon d"or?';
  questionFacile[13]:='quel est le club avec le plus de titres en serie A (italie)';
  questionFacile[14]:='quel club a remporté la ligue 1(france) en 2021?';
  questionFacile[15]:='quel pays a accueilli la coupe du monde 2014?';
  questionFacile[16]:='quelle équipe a remporté la copa del rey en 2021?';
  questionFacile[17]:='qui est le capitaine de l''équipe nationale de l"argentine?';
  questionFacile[18]:='qui est l''actuel entraineur de la juventus?';
  questionFacile[19]:='quelle équipe a remporté la coupe du monde des moins de 20 ans en 2019?';
  questionFacile[20]:='quel est le record du plus grand nombres de buts marqués par un joueur en une seule saison de premier league? ';
  questionFacile[21]:='combien de fois l''allemagne a-t-elle remporté la coupe du monde?';
  questionFacile[22]:='en quelle année l''angleterre a-t-elle remporté la coupe du monde?';
  questionFacile[23]:='quelle équipe a remporté la coupe des confedération 2017?';
  questionFacile[24]:='quel est le nom du stade de barcelone?';
  questionFacile[25]:='qui est le meilleur buteur de l''histoire de la ligue1 francaise?';

  //niveau difficile
  questionDifficile[1]:='qui est le meilleur buteur de l''histoire de la coupe du mondede la FIFA?';
  questionDifficile[2]:='quel pays a remporté la première coupe du monde en 1930?';
  questionDifficile[3]:='quelle équipe a remporté la ligue des champions de l''UEFA en 2021?';
  questionDifficile[4]:='qui est l''entraineur le plus titré de l''histoire du football?';
  questionDifficile[5]:='quel est le pays hôte   de la coupe du monde 2022?';
  questionDifficile[6]:='qui a marqué le but decisive lors de la final de la coupe du monde 1998?';
  questionDifficile[7]:='combien de fois le brésil a-t-il remporté la coupe du monde?';
  questionDifficile[8]:='quel joueur a marqué un triplé en final de la coupe du monde en 2018?';
  questionDifficile[9]:='quel est la competition de football la plus prerstigieuse au niveau des clubs?';
  questionDifficile[10]:='en quelle année le football feminin a-t-il été introduit au jeux olympique?';
  questionDifficile[11]:='quel club a remporté la première league anglaise en 2020?';
  questionDifficile[12]:='qui a remporté l''EURO 2016?';
  questionDifficile[13]:='quel joueur a plus de selectiion avec l''equipe nationale de son pays ?';
  questionDifficile[14]:='en quelle année CR7 a t-il remporté son premier ballon d''or?';
  questionDifficile[15]:='quel est le plus grand nombre de but marqué dans un match de la coupe du monde ?';
  questionDifficile[16]:='qui est le premier joueur a avoir marquer un triplé en coupe du monde?';
  questionDifficile[17]:='qui est le meilleur deffenseur des inter-filiere de l''annee 2024-2025?';
  questionDifficile[18]:='quel est le pays avec le plus grand nombre de victoire en copa america';
  questionDifficile[19]:='quel joueur a marqué le plus de but pour l''équipe nationale du brésil?';
  questionDifficile[20]:='en quelle année le premier match de football a-t-il eu lieu?';
  questionDifficile[21]:='quel est le nom du championnat nationale de football en espagne?';
  questionDifficile[22]:='qui a remporté la coupe du monde feminine en 2019?';
  questionDifficile[23]:='qui est le joueur le plus cher de l''histoire du football?';
  questionDifficile[24]:='quel est le club le plus titré en bundesliga (allemagne)?';
  questionDifficile[25]:='en quelle année le premier match de la ligue des champions a-t-il été joué?';

  //PROPOSITION FACILE
  AF[1]:='A- CR7';
  BF[1]:='B- Miroslav klose';
  CF[1]:='C- Lionel messi';
  AF[2]:='A- Barça';
  BF[2]:='B- Bresil';
  CF[2]:='C- Real madrid';
  AF[3]:='A- 6';
  BF[3]:='B- 11';
  CF[3]:='C- 13';
  AF[4]:='A- Portugal';
  BF[4]:='B- Bresil';
  CF[4]:='C- Angleterre';
  AF[5]:='A- 1998';
  BF[5]:='B- 1978';
  CF[5]:='C- 1989';
  AF[6]:='A- Harry kane';
  BF[6]:='B- Drogba';
  CF[6]:='C- Neymar';
  AF[7]:='A- Togo';
  BF[7]:='B- Benin';
  CF[7]:='C- Algerie';
  AF[8]:='A- CR7';
  BF[8]:='B- Zidane';
  CF[8]:='C- Cavani';
  AF[9]:='A- Ligue des champion';
  BF[9]:='B- Ligue des champion de l''UEFA';
  CF[9]:='C- Bundesliga';
  AF[10]:='A- Bayern';
  BF[10]:='B- BVB';
  CF[10]:='C- Barcelone';
  AF[11]:='A- France';
  BF[11]:='B- Espagne';
  CF[11]:='C- Bulgarie';
  AF[12]:='A- 2010';
  BF[12]:='B- 2009';
  CF[12]:='C_ 2007';
  AF[13]:='A- Juventus';
  BF[13]:='B- Lille';
  CF[13]:='C- Bayern';
  AF[14]:='A- Lille OSC';
  BF[14]:='B- PSG';
  CF[14]:='C- Atletico';
  AF[15]:='A- Bresil';
  BF[15]:='B- Argentine';
  CF[15]:='C- Pays-bas';
  AF[16]:='A- Barcelone';
  BF[16]:='B- Real';
  CF[16]:='C- Bayern';
  AF[17]:='A- Lionel messi';
  BF[17]:='B- CR7';
  CF[17]:='C- Pélé';
  AF[18]:='A- Adrea pirlo';
  BF[18]:='B- Nantes';
  CF[18]:='C- Espagnes';
  AF[19]:='A- Russie';
  BF[19]:='B- Ukraine';
  CF[19]:='C- France';
  AF[20]:='A- 30 buts';
  BF[20]:='B- 32 buts';
  CF[20]:='C- 31 buts';
  AF[21]:='A- 5 fois';
  BF[21]:='B- 4 fois';
  CF[21]:='C- 3 fois';
  AF[22]:='A- 1656';
  BF[22]:='B- 1966';
  CF[22]:='B- 1999';
  AF[23]:='A- Bresil';
  BF[23]:='B- Espagne';
  CF[23]:='C- Allemagne';
  AF[24]:='A- Bacelone';
  BF[24]:='B- Bernabeous';
  CF[24]:='C- Camp nou';
  AF[25]:='A- CR7';
  BF[25]:='B- Endison cavani';
  CF[25]:='C- La pulga';

  //PROPOSITON DIFFICILE
  AD[1]:='A- Neymar';
  BD[1]:='B- Miroslav klose';
  CD[1]:='C- CR7';
  AD[2]:='A- Perou';
  BD[2]:='B- Chine';
  CD[2]:='C- Uruguay';
  AD[3]:='A- Bayern';
  BD[3]:='B- Chelsea';
  CD[3]:='C- Barça';
  AD[4]:='A- Perez';
  BD[4]:='B- Sir alex ferguson';
  CD[4]:='C- Pedri';
  AD[5]:='A- Qatar';
  BD[5]:='B- Emirates';
  CD[5]:='C- Bayern';
  AD[6]:='A- Emmanuel petit';
  BD[6]:='B- Emmanuel sheyi';
  CD[6]:='C- Maradona';
  AD[7]:='A- 4 fois';
  BD[7]:='B- 5 fois';
  CD[7]:='C- 6 fois';
  AD[8]:='A- Kylian mbappé';
  BD[8]:='B- Fernan';
  CD[8]:='C- Lamine yamal';
  AD[9]:='A- Ligue des champions';
  BD[9]:='B- Ligue des champions de l''UEFA';
  CD[9]:='C- Copa';
  AD[10]:='A- 1960';
  BD[10]:='B- 1980';
  CD[10]:='C- 1900';
  AD[11]:='A- Machester';
  BD[11]:='B- Liverpool';
  CD[11]:='C- Bayern';
  AD[12]:='A- Portugal';
  BD[12]:='B- Espagne';
  CD[12]:='C- Allemagne';
  AD[13]:='A- CR7';
  BD[13]:='B- La pulga';
  CD[13]:='C- Mendis';
  AD[14]:='A- 2002';
  BD[14]:='B- 2005';
  CD[14]:='C- 2008';
  AD[15]:='A- 13buts';
  BD[15]:='B- 14buts';
  CD[15]:='C- 12buts';
  AD[16]:='A- Geoff hurst';
  BD[16]:='B- Pedri';
  CD[16]:='C- Cavani';
  AD[17]:='A- Moukaïla';
  BD[17]:='B- Leon';
  CD[17]:='C- Elisé';
  AD[18]:='A- Uruguay';
  BD[18]:='B- Ukraine';
  CD[18]:='C- Russie';
  AD[19]:='A- Pelé';
  BD[19]:='B- Neymar';
  CD[19]:='C- Raphinia';
  AD[20]:='A- 1864';
  BD[20]:='B- 1884';
  CD[20]:='C- 1863';
  AD[21]:='A- Ligue des champions';
  BD[21]:='B- La copa';
  CD[21]:='C- Laliga';
  AD[22]:='A- Etats-unies';
  BD[22]:='B- Chine';
  CD[22]:='C- Japon';
  AD[23]:='A- Messi';
  BD[23]:='B- Neymar';
  CD[23]:='C- CR7';
  AD[24]:='A- Bayern munich';
  BD[24]:='B- Liverpool';
  CD[24]:='C- BVB';
  AD[25]:='A- 1955-56';
  BD[25]:='B- 1955-58';
  CD[25]:='C- 1955-51';

  //reponseFACILE
  reponseFacile[1]:='C';
  reponseFacile[2]:='C';
  reponseFacile[3]:='B';
  reponseFacile[4]:='A';
  reponseFacile[5]:='A';
  reponseFacile[6]:='A';
  reponseFacile[7]:='C';
  reponseFacile[8]:='A';
  reponseFacile[9]:='B';
  reponseFacile[10]:='A';
  reponseFacile[11]:='B';
  reponseFacile[12]:='B';
  reponseFacile[13]:='A';
  reponseFacile[14]:='A';
  reponseFacile[15]:='A';
  reponseFacile[16]:='A';
  reponseFacile[17]:='A';
  reponseFacile[18]:='A';
  reponseFacile[19]:='B';
  reponseFacile[20]:='C';
  reponseFacile[21]:='B';
  reponseFacile[22]:='B';
  reponseFacile[23]:='C';
  reponseFacile[24]:='C';
  reponseFacile[25]:='B';

  //reponseDifficile
  reponseDifficile[1]:='B';
  reponseDifficile[2]:='C';
  reponseDifficile[3]:='B';
  reponseDifficile[4]:='B';
  reponseDifficile[5]:='A';
  reponseDifficile[6]:='A';
  reponseDifficile[7]:='B';
  reponseDifficile[8]:='A';
  reponseDifficile[9]:='B';
  reponseDifficile[10]:='C';
  reponseDifficile[11]:='B';
  reponseDifficile[12]:='A';
  reponseDifficile[13]:='A';
  reponseDifficile[14]:='C';
  reponseDifficile[15]:='C';
  reponseDifficile[16]:='A';
  reponseDifficile[17]:='A';
  reponseDifficile[18]:='A';
  reponseDifficile[19]:='A';
  reponseDifficile[20]:='C';
  reponseDifficile[21]:='C';
  reponseDifficile[22]:='A';
  reponseDifficile[23]:='B';
  reponseDifficile[24]:='A';
  reponseDifficile[25]:='A';

  //choix aléatoire pour alimenter les tableau index

  randomize;
   for i:=1 to 10 do begin

     valeur:=0;
   while valeur=0 do begin
   valeur:=random(25)+1;
   tr:=0;
   for j:=1 to i-1 do begin
   if valeur=index[j] then
   tr:=1;
   end;
   if tr=0 then
   index[i]:=valeur
   else
   valeur:=0
   end;
   end;

  // la visibilité des boutons
  mes.Visible:=True;
  demarrer.Visible:=True;
  mes.caption:='Bienvenue dans notre jeu pour commencer cliquer sur Demarrer';

end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  Image1.Picture.LoadFromFile('form1.jpg');
  Image2.Picture.LoadFromFile('form2.jpg');
end;


procedure TForm1.FormResize(Sender: TObject);
begin
  Panel1.Left := (ClientWidth - Panel1.Width) div 2;
  Panel1.Top := (ClientHeight - Panel1.Height) div 2;
end;

procedure TForm1.Image1Click(Sender: TObject);
begin

end;

procedure TForm1.Image2Click(Sender: TObject);
begin

end;

procedure TForm1.nouvauClick(Sender: TObject);
var i:integer;
begin

  // changemnt de fond d'écran
  Image1.Picture.LoadFromFile('form1.jpg');
  Image2.Picture.LoadFromFile('form2.jpg');
  // visibilité des boutons
  Image4.Visible:=False;
  Panel4.Visible:=True;
   Label3.Visible:=True;
  Radio.Visible:=False;
   Label1.Visible:=True;
   Label2.Visible:=True;
   football.Visible:=True;
   culture.Visible:=True;
   pays.Visible:=True;
   quest.Visible:=False;
   rema.Caption:=' ';
   nouvau.Visible:=False;

   appre.Visible:=False;
   correct.Visible:=False;
   for i:=1 to 10 do begin
   index[i]:=0;
   end;
end;

procedure TForm1.cultureClick(Sender: TObject);
var i,tr,valeur,j:integer;
begin
  score:=0;
  n:=0;
  //visibilité des boutons
  Image4.Visible:=True;
  Panel4.Visible:=False;
   Label3.Visible:=False;
  Radio.Visible:=False;
  Label1.Visible:=False;
   Label2.Visible:=False;
   football.Visible:=False;
   culture.Visible:=False;
   pays.Visible:=False;

   // changement de fond d'écran

   Image1.Picture.LoadFromFile('cultur1.jpg');
   Image2.Picture.LoadFromFile('cultur2.jpg');

   //visibilité des boutons
   mes.Visible:=True;
   demarrer.Visible:=True;
   mes.caption:='Bienvenue dans notre jeu pour commencer cliquer sur Demarrer';

   //REMPLISSAGE DES TABLEAU

  questionFacile[1]:='En quelle année la révolution française a t-elle commencé?';
  questionFacile[2]:='Qui était le premier président des Etats-unis?';
  questionFacile[3]:='Quel roi de France était surnommé Roi Soleil?';
  questionFacile[4]:='Quel mur est tombé en 1989?';
  questionFacile[5]:='Quel pays a envahit la pologne en 1939?';
  questionFacile[6]:='Quel reine anglaise a succedé Henri VIII?';
  questionFacile[7]:='Quelle est le plus grand pays du monde en superficie?';
  questionFacile[8]:='Dans quel pays se trouve le Kilmandjaro?';
  questionFacile[9]:='Quel est le plus long fleuve du monde?';
  questionFacile[10]:='Combien d''Etats composent les Etats-unis?';
  questionFacile[11]:='Quel ocean borde la cote ouest de l''Afrique?';
  questionFacile[12]:='Quel mer borde l''Egypte?';
  questionFacile[13]:='Quel est l''element chimique représenté par  le symbole O?';
  questionFacile[14]:='Combien de planètes composent notre système solaire?';
  questionFacile[15]:='Quelle est la planète la plus proche du soleil?';
  questionFacile[16]:='Quelle est la formule chimique de l''Eau?';
  questionFacile[17]:='Qui a decouvert la pénicilline?';
  questionFacile[18]:='Quel organe humain pompe le sang?';
  questionFacile[19]:='Combien d''os possède le corps humain adulte?';
  questionFacile[20]:='A quelle température l''eau bout''elle?';
  questionFacile[21]:='Qui a peint la Joconde?';
  questionFacile[22]:='Quel film d''annimation met en scène des jouets vivant?';
  questionFacile[23]:='Quel instrument possède les touches noires et blanches?';
  questionFacile[24]:='Quel style musical est née en Nouvelle-Orléans?';
  questionFacile[25]:='Quel Pays est transcontinentale entre l''Europe et l''Amerique?';


  //Niveau difficile
  questionDifficile[1]:='Qui a écrit "De la guerre"?';
  questionDifficile[2]:='Quel empire a construit le Colisé?';
  questionDifficile[3]:= 'Qui a fondé l''empire Mongole?';
  questionDifficile[4]:='Quel fleuve traverse Paris?';
  questionDifficile[5]:= 'Quel écrivain a crée le personnage de Sherlock Holmes?';
  questionDifficile[6]:= 'Quelle pièce de théatre commence par la mort du roi Halmet?';
  questionDifficile[7]:='Qui est l''auteur de "GERMINAL"?';
  questionDifficile[8]:='Dans quel musée se trouve "La nuit étoile" de Van Gogh?';
  questionDifficile[9]:='Qui a réalisé le film "Titanic"?';
  questionDifficile[10]:='Quel film met en scène un requin géant?';
  questionDifficile[11]:='Qui incarne Harry Potter au cinéma?';
  questionDifficile[12]:= 'Dans quel saga retrouve t-on les Siths?';
  questionDifficile[13]:= 'Qui a chanté "Thriller"?';
  questionDifficile[14]:= 'Quel groupe est a l''origine de l''album "Abbey Road"?';
  questionDifficile[15]:= 'Quelle chanteuse est surnommée "La reine de la pop"?';
  questionDifficile[16]:='Qui est considéré comme le plus grand joueur de tenis?';
  questionDifficile[17]:='En quelle année ont eu lieu les premiers jeux olympiques modernes?';
  questionDifficile[18]:='Quelle est la durée d''un match de rugby?';
  questionDifficile[19]:='A quel date et ou a été assassiné Malcom X?';
  questionDifficile[20]:='Quel était le nom du deuxième mur qui protégeait les humains dans SNK?';
  questionDifficile[21]:='Quelle magazine de shonen manga est mondialement connus pour ses séries comme Dragon ballZ, One piece, Hunter X Hunter, Naruto, Bleach ou encore Demon slayer?';
  questionDifficile[22]:='Femme compagnon de Nicky Larson je suis ?';
  questionDifficile[23]:='Technique de base de tous les Arrancars?';
  questionDifficile[24]:='Technique emblématique de Itachi Uchiwa?';
  questionDifficile[25]:='Quelle classe a été attribué à Koro Sensei?';


  //proposition de reponses Facile
  AF[1]:='A- 1848';
  BF[1]:='B- 1789';
  CF[1]:='C- 2025';
  AF[2]:='A- Georges Washington';
  BF[2]:='B- Faure Essozimna Gnansigbe';
  CF[2]:='C- Sylvanus Olympio';
  AF[3]:='A- Louis XIV';
  BF[3]:='B- Emmanuel Macron';
  CF[3]:='C- Vladmir Poutine';
  AF[4]:='A- Togo';
  BF[4]:='B- Agbogbo';
  CF[4]:='C- Le mur de Berlin';
  AF[5]:='A- Togo';
  BF[5]:='B- Ghana';
  CF[5]:='C- L''Allemagne nazie';
  AF[6]:='A- Elizabeth I ere';
  BF[6]:='B- Audrey';
  CF[6]:='C- Ada Lovelace';
  AF[7]:='A- Russie';
  BF[7]:='B- USA';
  CF[7]:='C- Nigeria';
  AF[8]:='A- Tchad';
  BF[8]:='B- Tanzanie';
  CF[8]:='C- Senegal';
  AF[9]:='A- Nil';
  BF[9]:='B- Mono';
  CF[9]:='C- Niger';
  AF[10]:='A- 50';
  BF[10]:='B- 2';
  CF[10]:='C- 20';
  AF[11]:='A- L''océan Atlantique';
  BF[11]:='B- L''océan Indien';
  CF[11]:='C- L''océan pacifique';
  AF[12]:='A- La mer rouge';
  BF[12]:='B- L''océan Atlantique';
  CF[12]:='C- L''océan indien';
  AF[13]:='A- Oxygène';
  BF[13]:='B- Or';
  CF[13]:='C- L''eau';
  AF[14]:='A- 6';
  BF[14]:='B- 3';
  CF[14]:='C- 8';
  AF[15]:='A- Terre';
  BF[15]:='B- Mercure';
  CF[15]:='C- Lune';
  AF[16]:='A- H2O';
  BF[16]:='B- Br';
  CF[16]:='C- Ca';
  AF[17]:='A- Alexander Fleming';
  BF[17]:='B- Leonnel Messi';
  CF[17]:='C- Louis Pasteur';
  AF[18]:='A- Bouche';
  BF[18]:='B- Oreille';
  CF[18]:='C- Coeur';
  AF[19]:='A- 206';
  BF[19]:='B- 208';
  CF[19]:='C- 103';
  AF[20]:='A- 100';
  BF[20]:='B- 200';
  CF[20]:='C- 50';
  AF[21]:='A- Emile Zola';
  BF[21]:='B- Léonard de Vinci';
  CF[21]:='C- Francisca';
  AF[22]:='A- Naruto';
  BF[22]:='B- Barbie';
  CF[22]:='C- Toy Story';
  AF[23]:='A- Piano';
  BF[23]:='B- Violon';
  CF[23]:='C- Guitare';
  AF[24]:='A- Jazz';
  BF[24]:='B- Hip pop';
  CF[24]:='C- Ballerine';
  AF[25]:='A- Turquie';
  BF[25]:='B- Togo';
  CF[25]:='C- Floride';

  //proposition de reponses difficile
  AD[1]:='A- Aimé Césaire';
  BD[1]:='B- Carl Von Clausewitz';
  CD[1]:='C- François';
  AD[2]:='A- L''empire Romain';
  BD[2]:='B- L''empire du ghana';
  CD[2]:='C- L''empire du Maroc';
  AD[3]:='A- Gengis Khan';
  BD[3]:='B- Djalal ';
  CD[3]:='C- Akbar';
  AD[4]:='A- Nil';
  BD[4]:='B- Mono';
  CD[4]:='C- Seine';
  AD[5]:='A- François Ferdinand';
  BD[5]:='B- Athur Conan Doyle';
  CD[5]:='C- Eza Boto';
  AD[6]:='A- Hamlet';
  BD[6]:='B- La victime';
  CD[6]:='C- le roi lion';
  AD[7]:='A- Bernard Dadié';
  BD[7]:='B- Emile Zola';
  CD[7]:='C- Aimé Césaire';
  AD[8]:='A- MoMa';
  BD[8]:='B- Louvre';
  CD[8]:='C- Paris';
  AD[9]:='A- James Camron';
  BD[9]:='B- Elizabeth';
  CD[9]:='C- Bernard Dadié';
  AD[10]:='A- Les dents de la mer';
  BD[10]:='B- A deux tete';
  CD[10]:='C- Requin géant';
  AD[11]:='A- Daniel Radcliffe';
  BD[11]:='B- Harry';
  CD[11]:='C- Vandam';
  AD[12]:='A- Boruto';
  BD[12]:='B- Super strickers';
  CD[12]:='C- Star wars';
  AD[13]:='A- Teni';
  BD[13]:='B- Michael Jackson';
  CD[13]:='C- Himra';
  AD[14]:='A- Westlife';
  BD[14]:='B- Winx';
  CD[14]:='C- The Beatles';
  AD[15]:='A- Madona';
  BD[15]:='B- Senza';
  CD[15]:='C- Nicki';
  AD[16]:='A- Donald Trump';
  BD[16]:='B- Roger Federer';
  CD[16]:='C- Vivien';
  AD[17]:='A- 2025';
  BD[17]:='B- 2000';
  CD[17]:='C- 1896';
  AD[18]:='A- 80 minutes';
  BD[18]:='B- 90 munites';
  CD[18]:='C- 2 heures';
  AD[19]:='A- 3 Avril 2002 à Lomé';
  BD[19]:='B- 27 Avril 1960 en France';
  CD[19]:='C- 21 Février 1965 à New York';
  AD[20]:='A- Maria';
  BD[20]:='B- Rose';
  CD[20]:='C- Sina';
  AD[21]:='A- Togo Presse';
  BD[21]:='B- Weekly Shonen Jump ou Shonen Jump';
  CD[21]:='C- Sika';
  AD[22]:='A- Laura';
  BD[22]:='B- Gladyss';
  CD[22]:='C- Audrey';
  AD[23]:='A- Benkai';
  BD[23]:='B- Cero';
  CD[23]:='C- Boule de feu';
  AD[24]:='A- Mancheau empereur';
  BD[24]:='B- Tornade de feu';
  CD[24]:='C- Amaterasu';
  AD[25]:='A- 3 E';
  BD[25]:='B- 5 A';
  CD[25]:='C- Tle';


  // reponces facile
  reponseFacile[1]:='A';
  reponseFacile[2]:='A';
  reponseFacile[3]:='A';
  reponseFacile[4]:='C';
  reponseFacile[5]:='C';
  reponseFacile[6]:='A';
  reponseFacile[7]:='A';
  reponseFacile[8]:='B';
  reponseFacile[9]:='A';
  reponseFacile[10]:='A';
  reponseFacile[11]:='A';
  reponseFacile[12]:='A';
  reponseFacile[13]:='A';
  reponseFacile[14]:='C';
  reponseFacile[15]:='B';
  reponseFacile[16]:='A';
  reponseFacile[17]:='A';
  reponseFacile[18]:='C';
  reponseFacile[19]:='A';
  reponseFacile[20]:='A';
  reponseFacile[21]:='B';
  reponseFacile[22]:='C';
  reponseFacile[23]:='A';
  reponseFacile[24]:='A';
  reponseFacile[25]:='A';


// reponse difficile
  reponseDifficile[1]:='B';
  reponseDifficile[2]:='A';
  reponseDifficile[3]:='A';
  reponseDifficile[4]:='C';
  reponseDifficile[5]:='B';
  reponseDifficile[6]:='A';
  reponseDifficile[7]:='B';
  reponseDifficile[8]:='A';
  reponseDifficile[9]:='A';
  reponseDifficile[10]:='A';
  reponseDifficile[11]:='A';
  reponseDifficile[12]:='C';
  reponseDifficile[13]:='B';
  reponseDifficile[14]:='C';
  reponseDifficile[15]:='A';
  reponseDifficile[16]:='B';
  reponseDifficile[17]:='C';
  reponseDifficile[18]:='A';
  reponseDifficile[19]:='C';
  reponseDifficile[20]:='B';
  reponseDifficile[21]:='B';
  reponseDifficile[22]:='A';
  reponseDifficile[23]:='B';
  reponseDifficile[24]:='C';
  reponseDifficile[25]:='A';


   //choix aléatoire pour alimenter le tableau index

  randomize;
   for i:=1 to 10 do begin

     valeur:=0;
   while valeur=0 do begin
   valeur:=random(25)+1;
   tr:=0;
   for j:=1 to i-1 do begin
   if valeur=index[j] then
   tr:=1;
   end;
   if tr=0 then
   index[i]:=valeur
   else
   valeur:=0
   end;
   end;


end;

procedure TForm1.Button2Click(Sender: TObject);
var i: integer;
begin
  // changemnt de fond d'écran
  Image1.Picture.LoadFromFile('form1.jpg');
  Image2.Picture.LoadFromFile('form2.jpg');
  // visibilité des boutons
  Image4.Visible:=False;
  Panel4.Visible:=True;
   Label3.Visible:=True;
  Radio.Visible:=False;
   Label1.Visible:=True;
   Button1.Visible:=False;
   Button2.Visible:=False;
   suivant.Visible:=False;
   Label2.Visible:=True;
   football.Visible:=True;
   culture.Visible:=True;
   pays.Visible:=True;
   quest.Visible:=False;
   rema.Caption:=' ';
   nouvau.Visible:=False;

   appre.Visible:=False;
   correct.Visible:=False;
   for i:=1 to 10 do begin
   index[i]:=0;
   end;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  Button1.Visible:=False;
  Button2.Visible:=False;
  appre.Visible:=False;
  correct.Visible:=False;
  rema.Caption:=' ';
  Image4.Visible:=True;
  Panel2.Visible:=True;
  Panel3.Visible:=True;
  propb.Checked:=False;
  rada.Checked:=False;
  reradc.Checked:=False;
  n:=1;
   compteur.Visible:=True;
     TempsRestant:=30;

     Timer1.Enabled := True; // Démarrer le Timer
     rema.Visible:=True;
   quest.Visible:=True;
   mes.Visible:=False;
   demarrer.Visible:=False;
   quest.caption:='Question '+IntToStr(n)+': '+questionFacile[index[n]];
   nouvau.Visible:=False;
   suivant.Visible:=False;
   valider.Visible:=True;
   Radio.Visible:=True;
   rada.caption:=AF[index[n]];
   propb.caption:=BF[index[n]];
   reradc.caption:=CF[index[n]];
end;

procedure TForm1.demarrerClick(Sender: TObject);
var i:integer;
begin
  Image4.Visible:=True;
  Panel2.Visible:=True;
  Panel3.Visible:=True;
  propb.Checked:=False;
  rada.Checked:=False;
  reradc.Checked:=False;
  n:=1;
   compteur.Visible:=True;
     TempsRestant:=30;

     Timer1.Enabled := True; // Démarrer le Timer
     rema.Visible:=True;
   quest.Visible:=True;
   mes.Visible:=False;
   demarrer.Visible:=False;
   quest.caption:='Question '+IntToStr(n)+': '+questionFacile[index[n]];
   nouvau.Visible:=False;
   suivant.Visible:=False;
   valider.Visible:=True;
   Radio.Visible:=True;
   rada.caption:=AF[index[n]];
   propb.caption:=BF[index[n]];
   reradc.caption:=CF[index[n]];
end;

procedure TForm1.finirClick(Sender: TObject);
begin
  Image1.Picture.LoadFromFile('victoire1.jpg');

  //visibilité des boutons
  appre.caption:='MERCI D''AVOIR PARTICIPER !';
  correct.caption:='Point: '+IntToStr(score)+' / 10';
  finir.Visible:=False;
  Panel3.Visible:=False;
  Panel2.Visible:=False;
  nouvau.Visible:=True;
  correct.Visible:=True;
  appre.Font.Color:=clBlack;
  correct.Font.Color:=clGreen;

end;

end.


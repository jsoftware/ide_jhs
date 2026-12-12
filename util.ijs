NB. utils

coclass'z'

jhsoption=: jhsoption_jhs_
jhsflex=:  jhsflex_jhs_
jhslink=:  jhslink_jhs_
jhslinkurl=:  jhslinkurl_jhs_
jhsshow=:  jhsshow_jhs_
jhsrun=:   jhsrun_jhs_
jhshelp=:  jhshelp_jhs_
jhslab=:   jhslab_jhs_
jhswiki=:  jhswiki_jhs_
jhstour=:  jhstour_jhs_
jhspage=:  jhspage_jhs_
jhsclone=: jhsclone_jhs_
jhsclose=: jhsclose_jhs_
jhsuqs=:   jhsuqs_jhs_
jhspng=:   jhspng_jhs_

jpage_z_=: jhspage_jhs_
jhtml_z_=: jhtml_jhs_
edit_z_=:  edit_jhs_

{{)n man
   decho '...' NB. same as echo - easy removal after debugging
}}
decho=: echo_z_

{{)n man
   dechoc '...' NB. same as decho but also writes to jconsole
}}
dechoc=: 3 : 0
if. IFJHS do.
 try.
  jbd_jhs_ 1
  jfe_jhs_ 0
  echo y
 catch.
 end.
 jfe_jhs_ 1
 jbd_jhs_ 0
else.
 echo y
end. 
)

coclass'jhs'

NB. TARGET f URL
showplot=: 3 : 0
'_blank' showplot y
:
jjs_jhs_ 'window.open("',(y,uqs_jhs_''),'","',x,'");'
)

NB. routines to affect selected app from j

{{)n man
   jslog'window.location' NB. log js result to log window
}}
logjs=: {{ jjs_jhs_'addlog(eval("',y,'"));' }}

{{)n man
 alert'window.location' NB. js alert box
}}
alert=: {{ jjs_jhs_'alert(',y,');' }}

{{)n man
   formrun__c 'mid*sid type'
   formrun__c 'close click'
   formrun_jfif_ 'close click'
javascript runs command
}}
formrun=: 3 : 0
'mid type'=. <;._1 ' ',deb y
sid=. ''
if. '*'e.mid do.
 i=. mid i.'*'
 sid=. }.i}.mid
 mid=. i{.mid
end.
if. -.({.;coname'')e. Alpha_j_ do.
 t=. 'findwindowbylocale("<LOC>").jscdo("<MID>","<SID>","<TYPE>");'hrplc 'LOC MID SID TYPE';(":;coname'');mid;sid;type
else.
 t=. 'findwindowbyname("<LOC>").jscdo("<MID>","<SID>","<TYPE>");'hrplc 'LOC MID SID TYPE';(":;coname'');mid;sid;type
end.
jjs 'try {',t,'} catch(e){ ;}'
)

{{)n man
   formcmds__c 'set id *asdf';'alert * fubar'
   formcmds__c 'set id *asdf'
   formcmds_jfif_ 'set where *asdf'
javascript jhrcmds runs commands
}}
formcmds=: 3 :0
a=. boxopen y
a=. a rplc each <'"';'\"';'\';'\\'
a=. '"',~each '"',each a
a=. }:;a,each','
if. -.({.;coname'')e. Alpha_j_ do.
 t=. 'findwindowbylocale("<LOC>").jhrcmds([<CMDS>])'
else.
 t=. 'findwindowbyname("<LOC>").jhrcmds([<CMDS>])'hrplc 'LOC CMDS';(":;coname'');a
end.
t=. t hrplc 'LOC CMDS';(":;coname'');a
jjs 'try {',t,'} catch(e){ ;}'
i.0 0
)

createpage=: 3 : 0
LASTY=: y
't s a'=. y
title=: t
ev_create a
if. '_'~:s do. show s end.
)

0 : 0
opening/reopening page from J or url is fundamental

function pageopen(url,wid,specs)

open - [xywh] open url [; jwid ] - calls pageopen
edit - [xywh] edit'~temp/abc.ijs - calls open

   'class;show;title' jhspage data - calls open

jhspage create numbered locale for the page 

'term' open does jjs newpage to get iframe page in SPA
'tab'  open jjs pageopen to get new or exisiting page
''     open isSPA chooses term or tab

default jev_get calls jpageget if ev_create is defined (indicates jpage)
 jpageget creates numbered locale for the page
)

NB.* hbshtml_locale_'' -  show HBS sentences and html
hbshtml=: 3 : 0
s=.<;._2 HBS
seebox s,.LF-.~each jhbsex each s
)

NB.* gethshortcuts'''
getshortcuts=: 3 : 0
NB. d=. <;._2 ('jhbsjs_',y,'_')~
d=. <;._2 jhbsjs
a=. 8{"1 each d
i=. /:a
b=. i{d
b=. 8}.each b
r=. >b-.each <'=";'
r=. r,LF,( ~.tolower AlphaNum_j_)-.;a
)

NB. jpageget - jev_get for a page
NB. getv'locale' is a: if request from browser url
NB.              is new locale if request from jpage 
jpageget=: 3 : 0
n=. <getv'jlocale'

if. a:-:n do.
 if. Num_j_ e.~ {.;coname'' do.
  NB. jtable with jhot iframe - in object and createpage has run
  title jhrx (getcss''),(getjs''),gethbs''
  return.
 end. 

 NB. browser needs to do what jpage would do
 NB. browser url?sentence="i.5" can pass args to init
 n=. conew ;coname''
 createpage__n  ((;coname''),'-',;n);'_';<''
 NB. title__n=: (;coname''),'-',;n
 NB. create__n'' NB. with default args
end.
cocurrent n NB. run in app locale
title jhrx (getcss''),(getjs''),gethbs''
)

NB. close - close wid
close=: 3 : 0
jjs_jhs_'jijxwindow.getwindow("',y,'").close();'
)

NB. cbfix - fix ' \ \n from clipboard paste in jijx prompt
cbfix=: 3 : 0
cbdata_jhs_=. y rplc '\n';LF;'\\';'\';'\''';''''
)

NB. browsers do not allow focus
NB. focus - focus wid - focus 'jfif' - focus 'jijs?jpagearg=~temp/sp/spfile.ijs'
NB. focus=: 3 : 0
NB. jjs_jhs_'jijxwindow.getwindow("',y,'").focus();'
NB. )

NB. thanks to Raul Miller for this forum contribution
fmt0=:3 :0 L:0
if.#$y do. ,@(,"1&LF)"2^:(_1 + #@$) ":y else. ":y end.
)

NB. [rows,cols] * noun
NB. show upper left corner of noun
corner=: 3 : 0
6 50 corner y
:
d=. fmt0_jhs_ ":y
d=. ><;._2 d,(LF~:{:d)#LF
'r c'=. $d
d=. (x<.$d){.d
if. r>{.x  do. d=. d,'.' end.
if. c>{:x do. d=. d,.'.' end.
;d,.LF
)

NB. jijs  run line - truncated display
tell=: 3 : 0
t=. fmt0 ":y
n=. (t=LF)#i.#t
if. 3>:#n do. t else. t=. ((1{n){.t),LF,'...' end.
)

NB.* jbd - jbd 0 or 1 - select boxdraw
jbd=: 3 : '9!:7[y{Boxes_j_' NB. select boxdraw (PC_BOXDRAW)

NB.* jfe - jfe 0 or 1 - toggle jconsole vs JHS as front end
jfe=: 3 : 0
15!:16 y
i.0 0
)

NB.* jnv*jnv 1 - toggle display of event name/value pairs
jnv=: 3 : 'NVDEBUG=:y' NB. toggle event name/value display

NB.* jlogoff - jlogoff'' - clear login cookie
jlogoff=: 3 : 'htmlresponse hajaxlogoff'

{{)n man
display animated gif in term
}}
gif=: 3 : 0
t=. '<div class="gif"><img src="~addons/ide/jhs/src/gif/<FILE>.gif"  width="500" height="400"/><div>'rplc'<FILE>';y
t=. t,'<br><button id="gifstop" name="gifstop" class="jhb"style="width:500px" onclick="removeElementsByClass(''gif'');return true;" >stop</button>'
jhtml t
)

{{)n man
   jhtml '...' NB. term display as html
}}
jhtml=: 3 : 0
a=. 9!:36''
9!:37[ 4$0,1000+#y NB. allow lots of html formatted output
smoutput jmarka_jhs_,y,jmarkz_jhs_
9!:37 a
i.0 0
)

{{)n man
   [tab/term/xywh] edit'~temp/abc.ijs
}}
edit=: 3 : 0
 '' edit y
:
 ('jijs;',":x)jhspage y
)

{{)n man
   jhsclone 'test';'~addons/ide/jhs/app/app01.ijs'
create clone of app at ~temp/test.ijs
to run the app:
   load '~temp/test.ijs'
   'test' jhspage ''
}}
jhsclone=: 3 : 0
'snk src'=. y
f=. snk,src
src=. jpathsep src
'src file must exist'assert 1=ftype src
n=. }.(src i:'/')}.src
t=. fread src
t=. deb each <;.2 t,(LF={:t)#LF
c=. ;(<'coclass')=7{.each t
'src file must have 1 and only 1 line starting with coclass' assert 1=+/c
i=. c i. 1
t=. (<;'coclass''',snk,'''',LF) i}t
t=. ;t
fn=. '~temp/',snk,'.ijs'
t fwrite fn
i.0 0
)

{{)n man
close all pages except term
}}
jhsclose=: 3 : 0
jjs 'closepages()'
)

{{)n man
set relative term iframe sizes and freeze splitter
   jhsflex '50 10 40' NB. term iframe sizes
}}
jhsflex=: 3 : 0
t=. }:;(<'"'),each (<'%",'),~each   ":each y
jjs 'framesize([',t,'])'
)

{{)n man
   jhshelp'' NB. term select helps
}}
jhshelp=: 3 : 0
jselect gethelp y
)

{{)n man
   jhlab''    NB. term select lab categories
   jhlab'...' NB. term select category labs
}}
jhslab=: 3 : 0
if. ''-:y do. jselect getcategories'' return.  end.
getlabs''
titles=. /:~(LABCATS = <dltb y)#LABTITLES
titles=. /:~(LABCATS = <dltb y)#LABTITLES
t=. <'run one of the following sentences:'
jselect t,(<'   jhsrun '),each'''',~each'''',each titles
)

{{)n man
[TARGET] jhslink URL - url is server page or file with UQS 
}}
jhslink=: 3 : 0
'_blank' jhslink y
:
UQS=. (+./'~/\'e. y){:: '';uqs_jhs_'' NB. ? cache only for file
t=. '<a href="<REF><UQS>" target="<TARGET>" class="jhref" ><TEXT></a>'
t=. t hrplc_jhs_ 'TARGET REF UQS TEXT';x;y;UQS;y
jhtml'<div contenteditable="false">',t,'</div>'
)

{{)n man
   jhslinkurl URL
}}
jhslinkurl=: 3 : 'jhtml''<div contenteditable="false"><a href="http://'',y,''" target="_blank">'',y,''</a></span>'''

optionhelp=: 0 : 0
   jhsoption '' NB. list options
   jhsoption 'nowrap row' NB. default

nowrap wrap   - lines do not wrap or do 
row    column - term frames in row or column

clear         - clear term log
)

{{)n man
    jhsoption '' NB. help
    jhsoption 'wrap'
    jhsoption 'term row'
}}
jhsoption=: 3 : 0
if. ''-:y do. optionhelp return. end.
r=. ''
for_n. ;:tolower y do.
 select. n=. ;n
 case. 'column' do. t=. 'flowset(1)'
 case. 'row'    do. t=. 'flowset(0)' 
 case. 'wrap'   do. t=. 'wrapset(1)'
 case. 'nowrap' do. t=. 'wrapset(0)'
 case. 'clear'  do. t=. 'ev_clearwindow_click();'[LOG_jhs_=: ''
 case.          do. (n,' not an option')assert 0
 end.
 r=. r,t,';'
end.
jjs r
)

{{)n man
locale=. 'class;show;title' jhspage data

ev_create_class_ defined: object created and page is the numbered locale
   'watch' jhspage '?4 6$100'
 
ev_create_class_ not defined: object is not created and page is the class locale
   'jfile' jhspage ''
   'jijs'  jhspage '~temp/junk.ijs'

show: 'tab' 'term' 'x y [w h]' '_' ''
'tab'  - shows page in popup tab
'term' - shows page in term
'xywh' - shows page in pop window
'_'    - does not show page - requires: show_pagelocale_ ''
''     - default value as set by jhsshow

title: tab title -  class is default
}}
jhspage=: 4 : 0
d=. dltb each<;._2 x,';'
'c s t'=. 3{.d,'';''
('locale ',c,' must be created first')assert (<c)e. conl 0
obj=. 3=nc<'ev_create_',c,'_' NB. object vs static page
s=. deb s
s=. (s-:''){::s;DEFAULTSHOW
if. -.(<s) e. ('term';'tab';'';,'_') do.
 s=. _".s
 'invalid show'assert -.(_ e. s)+.(-.0 2 4 e.~#s)+.0><./s
end. 
NB. jpagearg used for jijs but not for others
if. -.obj do. s open c,(0~:#y)#'?jpagearg=',y return. end. 
r=. conew c
createpage__r (;(''-:t){t;c,'-',;r);s;<y
r
)

{{)n man
term show png
}}
jhspng=: 3 : 0
d=. fread y
w=. 256#.a.i.4{.16}.d
h=. 256#.a.i.4{.20}.d
t=. '<img width=<WIDTH>px height=<HEIGHT>px src="<FILE><UQS>" ></img>'
jhtml t hrplc_jhs_ 'WIDTH HEIGHT FILE UQS';w;h;y;uqs_jhs_''
)

{{)n man
   jhsrun'...' NB. run lab
}}
jhsrun=: labrun

{{)n man
   jhsshow 'term' or 'tab' or 'x y w h' or x y w h
default show for new page
}}
jhsshow=: 3 : 0
r=. deb y
t=. r
select. r
case. 'tab'  do. 
case. 'term' do.
case.        do.
 r=. 0".":r
'bad arg'assert (4=#r)*.(4=3!:0 r)*.*./2000>|r
 t=. 'left=<X>,top=<Y>,width=<W>,height=<H>'hrplc 'X Y W H';":each r
 r=. ":r
end.
DEFAULTSHOW=: r
jjs'DEFAULTSHOW= "',t,'";'
i.0 0
)

{{)n man
   jhstour ''    NB. term select tours
   jhstour '...' NB. run toure
}}
jhstour=: 3 : 0
if. ''-:y do. jselect ;(<'   jhstour'),each(<;._2 tour_names),each LF return. end.
jhtml'<hr>'
spx '~addons/ide/jhs/spx/',y,'.ijt'
jhtml'<hr/>'
)

{{)n man
unique query string - used in viewmat - should be killed off
}}
jhsuqs=: uqs_jhs_  NB. viewmat

{{)n man
   jhswikk''    NB. term select wiki links
   jhswiki'...' NB. term show wiki page
}}
jhswiki=: 3 : 0
if. ''-:y do. jselect getwiki'' return. end.
jhsvocab y
)

{{)n man
jpage deprecated - use jhspage instead
}}
jpage=: jhspage

{{)n man
regression test
   regtest_jhs_''
   regtestcheck_jhs_'' NB. hbs errors
   regtestkill_jhs_''
   regtesttour_jhs_''
js errors stop with an alert
hbs error are reported by regtestcheck
conl 1 should be empty after regtestkill''
}}
regtest=: 3 : 0
if. '?'-:y do. regtestallhelp return. end.
jhsclose'' NB. cloase all pages - avoid complications
'conl 1 not empty'assert 0=#conl 1
hbserrors_jhs_=: ''
dissect'1+i.200'
cs=: <'dissectjhs'
100 10 250 250  regtestsub 'demo'
100 360 250 250 regtestsub 'demo_js'
100 710 250 250 regtestsub 'system'
echo'   regtestcheck_jhs_'''''
echo'   regtestkill_jhs_'''''
echo'   regtesttour_jhs_'''''
)

regtestsub=: 4 : 0
xywh=. x
sys=. 'system'-:y
if.sys do.
 fs=. 1 dir '~addons/ide/jhs/*.ijs'
 fs=. fs-.jpath each (<'~addons/ide/jhs/'),each 'dissect.ijs';'jbase.ijs';'jijx.ijs'
 d=. fread each fs
 d=. deb each d
 d=. ;+./each(<LF,'HBS=:')E.each d 
 fs=. d#fs
else.
 fs=. 1 dir '~addons/ide/jhs/',y,'/*.ijs'
end.
for_f. fs do.
 f=. ;f 
 load f
 n=. _4}.}.(f i:'/')}.f
 c=. (n,';',":xywh)jhspage''
 xywh=. xywh+75 0 0 0
 if. 0=#c do. c=. <n end.
 cs=: cs,c
end.
i.0 0
)

regtestcheck=: 3 : 0
>hbserrors_jhs_
)

regtestkill=: 3 : 0
formrun_dissectjhs_ :: ['close click'
for_c. cs do.
 formrun__c 'close click'
end.
)

NB. will end early if there is an error
regtesttour=: 3 : 0
fs=. 1 dir '~addons/ide/jhs/spx/*.ijt'
fs=. fs-. <jpath'~addons/ide/jhs/spx/chart.ijt' NB. required immex to allow jjs to run
for_f. fs do.
 loadd__ f
end.
echo 'chart.ijt must be run manually'
echo'   jhsclose'''''
echo'   jhsoption''clear'''
)

NB.* latex - latex'\frac{1+sin(x)}{x^3}'
latex=: 3 : 0
jhtml'<img src="http://latex.codecogs.com/svg.latex?',y,'" border="0"/>'
)

NB.* jselect - jselect 'i.5',LF,'a=:2' - sentences into log for selection
jselect=: 3 : 0
if. 1=L.y do. y=. ;y,each LF end.
jhtml jhdiv (jhtmlfroma  y);'transient'
)

NB.* jjs - jjs 'alert("foo");' - eval javascript sentences in ajax response
NB. ; first char is run in refresh and in ajax
NB. blank first char is run in ajax only
NB. oct 2026 - disable ; treatment - if this works more cleanup could be done
jjs=:3 : 0
NB. jhtml jmarkjsa,((';'={.y){' ;'),y,jmarkjsz
jhtml jmarkjsa,' ',y,jmarkjsz
)

NB.* jsfromtable - jsfromtable i.3 4 - javascript table from J table
NB.    see tablefromjs - does not handel _123
jsfromtable=: 3 : 0
d=. y
if. 0=L.d do. d=. <"0 d end.
d=. enc_json <"1 d
if. d-:'[]' do. d=. '[[]]' end.
)

{{)n
* open - [''/xywh/'tab'/'term'] open url
*  x
*   elided is same as ''
*   '' uses JS var defaultopen
*   xy[wh] - new window location - wh default 500 500
*   'tab' open/reopen in tab
*   'term' open/reopen in term iframe spa page
*
* y 
*  url - class - e.g., jfile/jfif/jdemo01/app01
*   jijs class can have arg - jijs?jpagearg=foo.ijs
*  jurlencode url is used as window name (allows reopen)
*
*                 open 'jfif' NB. js: var defaultopen - term/tab
* ''              open 'jfif' NB. same as x elided
* 10 10 [500 500] open 'jfif' NB. window at location 10 10
* 'tab'           open 'jfif'
* 'term'         open 'jfif'
*
* tab pages are activated if already open
* term pages are activatd if already open
* tab pages do not look for active term pages
* term pages do not look for active tab pages
*
* jhspage creates class object (numbered locale) and calls open with term
}}
open=: 3 : 0
''open y
:
'a b s'=. x pageopenargs y
jjs 'pageopen(''',a,''',''',b,''',''',s,''');'
)

NB. [spec] pageopenargs url
pageopenargs=: 3 : 0
''pageopenargs y
:
s=. deb x

if. -.(<s)e.'tab';'term';'' do.
 s=. 0".":s
 'bad xywh' assert (4=3!:0 s+0)*.(1=$$s)*.+./2 4 e.#s
 s=. 'left=<X>,top=<Y>,width=<W>,height=<H>'hrplc 'X Y W H';":each 4{.s,500 500
end.

b=. jurlencode y
JWID=: b
y;b;s
)

{{)n
   'name;spec;title' opencmd arg
}}
pagecmd=: 4 : 0
d=. dltb each<;._2 x,';'
'c s t'=. 3{.d,'';''
('locale ',c,' must be created first')assert (<c)e. conl 0
loc=. (c,';_;',t)jhspage__''
shown__loc=: 1 NB. pageopen does show
'pageopen *',}.;LF,each s pageopenargs c,'?jlocale=',":;loc
)


NB.* utf8_from_jboxdraw - utf8_from_jboxdraw string - rplc i.11 boxdraw with utf8
utf8_from_jboxdraw=: 3 : 'y rplc (<"0 [11{.16}.a.),.<"1 [11 3$8 u: u:9484 9516 9488 9500 9532 9508 9492 9524 9496 9474 9472'

NB.* printstyle - css style for printing
printstyle=: 'font-family:"courier new","courier","monospace";font-size:16px;'

NB.* printwidth=: 80 - truncate long lines with ... 
printwidth=: 80

NB.* print_jhs_ ('abc';i.3) [dialog [ width [ style ] ] ]
NB.  see printscript
NB.  width does not fold - displays ... after width
NB.  print_jhs_ (],'=: ',[:5!:5<)'printscript_jhs_'
print=: 3 : 0
a=. boxopen ":y
a=. a,(<:#a)}.1;printwidth;printstyle
'noun dialog width style'=: a
t=. fmt0 ":noun
t=. t,;(LF={:t){LF;''
t=. <;._2 t
c=. ;#each t
t=. (c<.width){.each t
t=. t,each ;(c>width){each <'';'...'
t=. ;t,each LF
t=. utf8_from_jboxdraw jhfroma t
printsub dialog;style;t
)

NB.* printscript_jhs_ '~temp/abc.ijs' [dialog [width [style] ] ]
NB.  dialog   - default 1 - 0 display - 1 print dialog
NB.  width    - default printwidth_jhs_
NB.  style    - default printstyle_jhs_ - css
printscript=: 3 : 0
a=. boxopen y
a=. a,(<:#a)}.1;printwidth;printstyle
'file dialog width style'=: a
y=. spf file
t=. toJ fread y
t=. t,;(LF={:t){LF;''
d=. width foldtext each <;._2 t
d=. (' ',~each 5":each <"0 >:i.$d),each d
d=. d rplc each <LF;LF,9#' '
t=. jhfroma y,LF,;d,each LF
printsub dialog;style;t
)

printsub=: 3 : 0
'dialog style text'=. y
s=. style rplc '"';''''
jjs'win=urlopen("");win.document.write("<style type=''text/css''>pre{',s,'}</style><pre>',text,'<pre/>");win.document.title="print";',dialog#'win.print();win.close();'
)

NB.* tablefromjs - tablefromjs '[[1,2,3],[4,5,6]]' 
NB.    see jsfromtable
tablefromjs=: 3 : 0
d=. >dec_json y
b=. d=<'json_null'
if. *./*./b do. i.0 0 return. end.
d=. (>:(*./"1 b)i:0){.d
d=. (>:(*./ b)i:0){."1 d
if. -.2 e. ,>3!:0 each d do. d=. >d end.
d
)

NB. stadard jhspage boilerplate
shown=: 0

NB. jsdata defined indicates new style app
show=: 3 : 0
shown=: 1
c=. coname''
t=. ;(Num_j_ e.~{.;c){(,~c);(;{.copath c),'?jlocale=',;c
y open t
)

destroy=: 3 : 0
if. shown do. close ;coname'' end.
codestroy''
)

ev_close_click=: 3 : 0
jhrajax''
shown=: 0 NB. already closed
destroy''
i.0 0
)

jev_get=: 3 : 0
if. 3=nc<'ev_create' do. jpageget'' else. title jhrx (getcss''),(getjs''),gethbs'' end.
)

create=: [
saveonclose=: [
NB. override jev_get, create, and savonclose to customize app
NB. end jhspage boilerplate

NB. utils - plot related - defined in z

plotshow_z_=: 3 : 0
'_blank' plotshow y
:
jjs_jhs_ 'pageshow("',(y,uqs_jhs_''),'","',x,'","tab");' NB. tab is forced
)

plotjijx_z_=: 3 : 0
canvasnum_jhs_=: >:canvasnum_jhs_
canvasname=. 'canvas',":canvasnum_jhs_
d=. fread y
c=. (('<canvas 'E.d)i.1)}.d
c=. (9+('</canvas>'E.c)i.1){.c
c=. c rplc 'canvas1';canvasname
d=. (('function graph()'E.d)i.1)}.d
d=. (('</script>'E.d)i.1){.d
d=. d,'graph();'
d=. d rplc'canvas1';canvasname
jhtml c
jjs_jhs_ ';',d NB. leading ; has sentence run in ajax and in refresh
)

NB. f type;window;width height[;output]
NB. type selects case in plotcanvas/plotcairo
plotdef_z_=: 3 : 0
if. 'cairo'-:_1{::y=. 4{.y,<'canvas' do.
 'CAIRO_DEFSHOW_jzplot_ CAIRO_DEFWINDOW_jzplot_ CAIRO_DEFSIZE_jzplot_ JHSOUTPUT_jzplot_'=: y
else.
 'CANVAS_DEFSHOW_jzplot_ CANVAS_DEFWINDOW_jzplot_ CANVAS_DEFSIZE_jzplot_ JHSOUTPUT_jzplot_'=: y
NB. default output
 JHSOUTPUT_jzplot_=: 'canvas'
end.
i.0 0
)

plotcanvas_z_=: 3 : 0
f=. '~temp/plot.html' NB. CANVAS_DEFFILE
d=. fread f
d=. d rplc'<h1>plot</h1>';''
d=. d rplc'#canvas1 { margin-left:80px; margin-top:40px; }';'#canvas1{margin-left:0; margin-top:0;}'
d fwrite f
w=. CANVAS_DEFWINDOW_jzplot_
select. CANVAS_DEFSHOW_jzplot_
 case. 'show' do. w plotshow f
 case. 'link' do. w jhslink f
 case. 'jijx' do. plotjijx f
 case. 'none' do.
 case.        do. plotjijx f
end.
i.0 0
)

plotcairo_z_=: 3 : 0
f=. '~temp/plot.png' NB. CAIRO_DEFFILE
w=. CAIRO_DEFWINDOW_jzplot_
select. CAIRO_DEFSHOW_jzplot_
 case. 'show' do. w plotshow f
 case. 'link' do. w jhslink f
 case. 'jijx' do. jhspng f
 case. 'none' do.
 case.        do. jhspng f
end.
i.0 0
)

gethelp=: 3 : 0
if. ''-:y do. gethelp0'' return. end.
t=. gethelptxt''
d=. <;.2 t,LF
b=. (<'***')=3{.each d
h=. b <;.1 d
s=. ;{.each h
i=. s i. <'***start ',y,LF
if. i=#s do. y,' - topic not found' return. end.
t=. ;}.;i{h
b=. t=LF
(b i. 0)}.(>:b i: 0){.t
)

NB. get help.txt with generated sections
gethelptxt=: 3 : 0
t=. CR-.~fread'~addons/ide/jhs/help.txt'
n=. 'ABOUT GRULES WIKI TOOL TOUR CATEGORIES DEBUG STDLIB'
t hrplc n;JVERSION;tool_guest_rules;(getwiki'');(gettool'');(gettour'');(getcategories'');(getdebug'');dbhelp_z_
)

gethelp0=: 3 : 0
t=. gethelptxt''
d=. <;._2 t,LF
b=. (<'***')=3{.each d
h=. b <;.1 d
s=. ;{.each h
s=. }.(#'start*** ')}.each s
s=. (<'   jhshelp '''),each s,each ''''
s=. s-.gethelpsub'' NB. remove from main index those pointed at by others
t=. 'recall line and run it',LF,(;s,each LF),LF
t=. t,'   ''jhelp''jhspage'''' NB. page with all helps',LF
t=. t,'   ''jdoc'' jhspage'''' NB. verbs/... for html/events/...'
)

NB. get helps that are referred to by another help
gethelpsub=: 3 : 0
t=. gethelptxt''
i=.  ('jhshelp ''' E. t)#i.#t
a=. ((<"0 i)+each <i.30){each<t
j=. (9}.each a)i.each''''
a=. (10+each j){.each a
a=. (<'   '),each a
)

walkhelp=: 3 : 0
r=. LF,'<div class="jhdiv" id="help-',y,'" >'
t=. '   jhshelp ''',y,''''
r=. r,'<b>',t,'</b>',LF
d=. gethelp y
NB. fix jhshelp to be link to id
d=. <;.2 d,LF
b=. (<'jhshelp')=7{.each dltb each d
b=. b#i.#d
for_i. i.#b do.
 t=. dltb ;(i{b){d
 t=. (t i: ''''){.t
 t=. (>:t i. '''')}.t
 d=.  (<'<a href="#help-',t,'">','   jhshelp ''',t,'''</a><br>')    (i{b)}d
end. 
d=. ;d
r=. r,d,'</div>'
d=. <;._2 LF,~gethelp y
for_i. i.#d do.
 n=. dltb ;i{d
 if. -.'jhshelp'-:7{.n do. continue. end.
 if. 'jhshelp'''''-:9{.n-.' ' do. continue. end.
 r=. r,".'walkhelp',7}.n
end. 
r
)

NB. jijx stuff not directly tied to contenteditable repl

tour=: 4 : 0
jhtml'<hr>'
echo x
spx '~addons/ide/jhs/spx/',y
jhtml'<hr/>'
)

getwiki=: 3 : 0
;(<'   jhswiki '),each(<;._2 wiki_names),each LF
)

gettool=: 3 : 0
;(<'   jhshelp '),each(<;._2 tool_names),each LF 
)

getdebug=: 3 : 0
;(<'   jhshelp '),each(<;._2 debug_names),each LF 
)


gettour=: 3 : 0
;(<'   jhstour '),each(<;._2 tour_names),each LF
)

getcategories=: 3 : 0
getlabs''
'lab categories',LF,;LF,~each (<'   jhslab '),each'''',~each'''',each ~.LABCATS
)


wiki_names=: 0 : 0
'voc'     NB. NuVoc vocabulary
'i.'      NB. edit i. for others - click Dyad for x i. y
'if.'     NB. control words
'!:'      NB. foreigns
'12x'     NB. constants
'a'       NB. ancilliary 
'dissect' NB. run sentence visually
'std'     NB. standard library
'rel'     NB. J release notes
'JHS'     NB. JHS info
'807'     NB. 807 legacy html
'main'    NB. main page
)

tool_names=: 0 : 0
'man'     NB. man'jhsoption'
'print'   NB. hardcopy
'table'   NB. spreadsheet
'node'    NB. server
'jd3'     NB. D3 javascript plot library
)

debug_names=: 0 : 0
'debug intro'
'debug gui'
'debug stop manager'
'debug keyboard'
'debug page code'
'debug dissect'
'debug stdlib'
'debug javascript'
)

tour_names=: 0 : 0
'overview' NB. start here!
'app'      NB. developing an app
'chart'    NB. plot
'canvas'   NB. draw
'plot'     NB. other ways to plot
'spx'      NB. projects 
)

ev_overview_click=: 3 : 0
'overview lab'tour'overview.ijt'
)

ev_spx_click=:  3 : 0
'spx tour'tour'spx.ijt'
)

NB. default ctrl+,./ handlers
ADVANCE=: 'none'

tool_simple_project=: sphelp

NB. following are still used!
tool_guest_rules=: tool_guest_files=: 'this session is not a server guest'

getlabs=: 3 : 0
LABFILES=: f=. excludes ,{."1 dirtree'~addons/*.ijt' NB. exclude inserted to remove excluded labs - see exlabs.txt
d=. (>:#jpath'~addons')}.each f
d=. (;d i: each '/'){.each d
b=. ;(<'labs/labs/')=10{.each d
d=. (b*10)}.each d
d=. (<'addons') ((-.b)#i.#d)}d
LABCATS=: d
t=. toJ each fread each f
t=. (t i.each LF){.each t
t=. (>:each t i.each ':')}.each t
t=. t-.each ''''
t=. deb each t
LABTITLES=: t
)

excludes=: 3 : 0  NB. based on excludes_jlab805_ with a different final line
t=. 'b' fread '~addons/labs/labs/exlabs.txt'
if. t-:_1 do. y return. end.
t=. t #~ '#' ~: {.&> t
0!:100 ; t ,each LF

NB. add jhs only files
EXJHS=: EXJHS,;LF,~each (#jpath'~addons/')}.each 1 dir'~addons/ide/jhs/spx/*.ijt'

r=. EXALL
if. IFJHS do.
 r=. r,EXJHS
elseif. IFQT do.
 r=. r,EXJQT
elseif. IFJNET do.
 r=. r,EXJNET
end.
r=. ((jpath '~addons/'),deb) each <;._2 r
y #~ -. y e. r                       NB. This line is different from the jlab805 version as LABFILES is a list
)

labrun=: 3 : 0
f=. ;LABFILES{~LABTITLES i. <dltb y
ADVANCE=: 'lab'
require__'~addons/labs/labs/lab.ijs'

NB. restore spx
spx__=:    spx_jsp_
spx_jhs_=: spx_jsp_

ADVANCE_jlab_=: 'To advance, press ctrl+.'
smselout_jijs_=: smfocus_jijs_=: [ NB. allow introcourse to run

spxstart_jsp_ f 
)



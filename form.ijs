NB. verbs/nouns for creating page forms
coclass'jhs'

{{)n man
html jhatt 'name="value"' NB. add/replace
html jhatt 'name'         NB. remove name="..."
}}
jhatt=: 4 : 0
'bad html'assert '<'={.x
i=. x i.'>'
d=. i{.x
tail=. i}.x

i=. y i.'='
n=. ' ',i{.y
v=. }.i}.y
if. 0<#v do.
 'bad value'assert (2=+/'"'=v),'"'=0 _1{v
end.
 
i=. 1 i.~ (n,'="')E. d
if. i<#d do.
  d=. (i{.d),' ',(i+3+(#n)+((i+2+#n)}.d)i.'"')}.d
end.

if. #v do. (d,' ',y),tail else. d,tail end.
)

{{)n man
id jhb value [;class [;options ]] - button
id jhb 'value'
id jhb 'value';'';'='
id jhb 'value';'myb'
class  '' is 'jhb'
option ~ does not run j handler from default js handler
option = value is already html and avoids jhfroma
option + dblclick event
class jhb-text gives text like button as in jfile
}}
jhb=: 4 : 0
id=. vid x
'value class options'=. y addd 'jhb';''
class=. gdef class;'jhb'
('invalid option: ',options)assert 0=#options-.' ~=+'
if. -.'='e.options do. value=. jhfroma value end.
t=. '<button id="<ID>" name="<ID>" class="<CLASS>" onclick="return jev(event)">'
t=. t hrplc 'ID VALUE CLASS';id;value;class
t=. t,value,'</button>'
t=. t jhatt ('~'e.options)#'data-jhsnojdefault="1"'
t=. t jhatt ('+'e.options)#'ondblclick="return jev(event)"'
)

NB.* <br>
jhbr=: '<br>'

NB.* id jhcanvas ''
NB. assumes id=: 'jhjcanvas;_'jpage ''* 
jhcanvas=: 4 : 0
x jhiframe (;x~);'';'flex:auto;' 
)

NB.* id jhchart '' - chartjs
jhchart=: 4 : 0
id=. vid x
'<div id="<id>_parent" class="jhchart_parent"><canvas id="<id>"></canvas></div>'hrplc 'id';id
)

NB.* id jhchk text [;check [;marks [;class [;options]]]]
NB.  id jhchk 'text'
NB.  id jhchk 'text';1
NB.  id jhchk 'text';0;'yn'
NB.  id jhchk 'text';0;'';'';'~'
NB.  not input tag type so is not included with submit
NB.  marks '' default '□▣'
NB.  class '' default is 'jhchk'
NB.  see jhb for more info
jhchk=: 4 : 0
'value check marks class options'=. y addd 0;'□▣';'jhchk';''
class=. gdef class;'jhchk'
marks=. gdef marks;'□▣'
value=. (8 u: check{7 u: marks),' ',value
t=. x jhb value;class;options
t=. t jhatt 'data-jhscheck="',(":check),'"'
t=. t jhatt 'data-jhsmarks="',marks,'"'
)

NB.* jhclose title - menu with > term pages and close
jhclose=: 3 : 0
t=. jhmenu y
t=. t,'menu0'  jhmenugroup ''
t=. t,'close'  jhmenuitem 'close';'x'
t=. t,         jhmenugroupz''
t=. jhdivz,~jhdiva t
)

NB.* id jhd3_basic'' - div for d3 graphics 
jhd3_basic=: 4 : 0
r=. 'redspacer'jhdiv' ' NB. not empty
r=. r,LF,(x,'_error')jhdiv''
r=. r,LF,(x,'_header')jhdiv''
r=. r,LF,(x,'_title')jhdiv''
r=. r=. r,LF,x jhdiv''
r=. r,LF,(x,'_legend')jhdiv''
r=. r,LF,(x,'_footer')jhdiv''
(x,'_box')jhdiv LF,r,LF
)

{{)n man
id jhdate value
}}
jhdate=: 4 :0
id=. vid x
'<input type="date" class="jhdate" id="',id,'" value="',y,'" onchange="return jev(event)">'
)

NB.* jhdemo'title' - demo boilerplate
jhdemo=: 3 : 0
('' jhhn 3;y),jhbr,~jhijs''
)

{{)n man
id jhdialog ''
...
jhdialogz
}}
jhdialog=: 4 : 0
id=. vid x
'<dialog id="',id,'">'
)

jhdialogz=: '</dialog>'

NB.* [id] jhdiv text [;class]
jhdiv=: 3 : 0
'value class'=. y addd 'jhdiv'
'<div class="',class,'" >',value,'</div>'
:
'value class'=. y addd 'jhdiv'
'<div id="',x,'" class="',class,'" >',value,'</div>'
)

{{)n man
[id] jhdiva text
...
jhdivz
}}
jhdiva=: 3 : 0
''jhdiva y
:
'<div id="',x,'" class="jhdiv" >',y
)

NB.* jhdivz - </div>
jhdivz=: jhpanecolz=: jhpanerowz=: jhpanez=: '</div>'

NB.* id jhec html - contenteditable div
jhec=: 4 : 0
t=. '<div id="<ID>" contenteditable="true"',jeditatts
NB. t=. t,' style="white-space:nowrap;" ' - CSS
t=. t,' onkeydown="return jev(event)"'
t=. t,' onkeypress="return jev(event)"'
t=. t,' onfocus="jecfocus();"'
t=. t,' onblur="jecblur();"'
t=. t,'>',y,'</div>'
t hrplc 'ID';x
)

NB.* jhflex html
NB.  jhflex 'id'jhdiv'...'
NB.  jhflex 'id'jhtextarea'...''
NB.  id for html must have css <PS_FLEX>
NB.  do not use form{...} with flex
jhflex=: 3 : 0
jhflexa,y,jhflexz
)

NB.* jhflexa - flex start - see jhflex
jhflexa=: '</div>'

NB.* start flex row
jhflexrowa=: '<div id="jflexrow" class="jhdiv" >'

NB.* end flex row
jhflexrowz=: '</div>'

NB.* jhflexz - flex end 
jhflexz=: '<div>'

NB.* [id] jhh1 text - <h1>text</h1>
jhh1=: 3 : 0
''jhhn 1;y
:
x jhhn 1;y
)

NB.* id jhhidden value - <input type="hidden"....>
jhhidden=: 4 : 0
t=. '<input type="hidden" id="<ID>" name="<ID>" value="<VALUE>">'
t hrplc 'ID VALUE';x;y
)

NB.* [id] jhhn n;text - <hn>text</hn>
jhhn=: 3 : 0
''jhhn y
:
n=. ":;{.y
a=. '<h',n
b=. '</h',n,'>'
(a,HBSX,'><TEXT>',b)hrplc 'ID CLASS TEXT';x;'jhh1';;{:y
)

NB.* jhhr - deprecated - use jhline
jhhr=: '<hr/>' NB. deprecated - use jhline

NB.* [id] jhiframe src[;class[;style]]
NB.  src can be named locale like jfile or object locale like '123'
jhiframe=: 3 : 0
'' jhiframe y
:
idn=. getidn x
'src class style'=. y addd 'jhiframe';''
class=. gdef class;'jhiframe'
s=. ;(-.''-:style){'';' style="',style,'" '
'<iframe ',idn,' src="',src,'" class="',class,'" ',s,' ></iframe>'
)

NB.* jhijs'' - button for edit of defining script
NB.  also creates the ev_jscript_click handler
jhijs=: 3 : 0
ev_jscript_click=: jhijshandler
'jscript'jhb'edit source script if not already open'
)

NB.* id jhline '' - jhhr with an id
jhline=: 4 : 0
t=. '<hr id="<ID>" name="<ID>" class="jhline" />'
t hrplc 'ID';x
)

NB.* jhmenu title;extra - hamburger menu
NB. menubar has title of title or class if title is empty
jhmenu=: 3 : 0
'title xtras'=. 2{.(boxopen y),<''
c=. coname''
if. Num_j_ e.~{.;c do. c=. (;{.copath c),'-',;coname'' end.
NB. title=. (;c),(0~:#title)#' - ',title
title=. (0=#title){::title;c
menuids=:   <'menu0' 
menutexts=: <'☰'
menubacks=: <''
r=. ('jmenuburger'jhb'☰';'jmenuburger'),xtras
r=. r,jhbr,~'jmenutitle'jhspan title
)

NB.* id jhmenugroup '' - start manu group
jhmenugroup=: 4 : 0
menuid=: x
i=. menuids i. <x
if. i=#menuids do.  i=. 0 end. NB. user not informed of failure
value=. ;i{menutexts
backid=. ;i{menubacks
more=. '<span class="jmenuspanleft" >',(jhfroma'<  '),'</span>',(x-:'menu0')#'<span class="jmenuspanright">⇧⇧⇧</span>'
t=. '<button id="<ID>" class="jmenuitem" ',jmon,' onclick="return menushow(''<BACK>'')" ><VALUE></button>'
t=. t hrplc 'BACK VALUE';backid;more,jhfroma value
t,~'<div id="<ID>" class="jmenugroup">'rplc '<ID>';x
)

NB.* jhgroupz'' - end menu group
jhmenugroupz=: 3 : '''</div>'''

NB.*  id jhmenuitem 'test'[;esc] - esc is '' or ^? or ?
jhmenuitem=: 4 : 0
'text esc'=. 2{.(boxopen y),<''

select. {.esc
case. ' ' do. t=. ''
case. '^' do. t=. 'ctrl+',1{esc
case.     do. t=. esc
end.
xesc=.  '<span class="jmenuspanright">',t,'</span>'

t=. '<button id="<ID>" class="jmenuitem" ',jmon,' onclick="mmhide();return jev(event)" ><VALUE></button>'
t=. t hrplc 'ID VALUE';x;(jhfroma text),xesc

if. 1=#esc do. jhbsjs=: jhbsjs,'var jmsc',esc,'= "',x,'";',LF end.
t
)

NB.* [id] jhmenulink text;id[;esc]
jhmenulink=: 3 : 0
'' jhmenulink y
:
if. #x do. x=. 'id="',x,'"' end.
'to text esc'=. 3{.y,<''

select. {.esc
case. ' ' do. t=. ''
case. '^' do. t=. 'ctrl+',1{esc
case.     do. t=. esc
end.

esc=.  '<span class="jmenuspanright">',t,'</span>'

menuids=: menuids,<to
menutexts=: menutexts,<text
menubacks=: menubacks,<menuid
more=. '<span class="jmenuspanleft" >&gt </span>'
t=. '<button class="jmenuitem" <ID> ',jmon,' onclick="return menushow(''<TO>'')" ><VALUE></button>'
t hrplc 'ID VALUE TO';x;(more,(jhfroma text),esc);to
)

{{)n man
[id] jhpane ''
pane div with html and ends with jhdivz
id for css
}}
jhpane=: 3 : 0
''jhpane y
:
 '<div ',(getidn x),' class="jhpane" >',y,'</div>'
)

{{)n man
[id] jhpanea ''
start pane div that must be closed with jhdivz
id for css
}}
jhpanea=: 3 : 0
''jhpanea y
:
 '<div ',(getidn x),' class="jhpane" >'
)

{{)n man
[id] jhpanecol ''
id for css
}}
jhpanecol=: 3 : 0
''jhpanecol y
:
'<div ',(getidn x),' class="jhpanecol" data-flex-splitter-vertical >'
)

{{)n man
[id] jhpanerow ''
id for css
}}
jhpanerow=: 3 : 0
''jhpanerow y
:
'<div ',(getidn x),' class="jhpanerow" data-flex-splitter-horizontal >'
)

{{)n man
[id] jhpanesep ''
id for css 
[data-flex-splitter-horizontal] > [role="separator"]{height:100vh;width:3px;}
}}
jhpanesep=: 3 : 0
''jhpanesep y
:
'<div ',(getidn x),' class="jhpanesep" role="separator" tabindex="1" ></div>'
)

NB.* id jhpassword '' - password text intput
jhpassword=: 4 : 0
id=. vid x
'value size class options'=. y addd 10;'jhtext';''
size=. gdef size;10
class=. gdef class;'jhpassword'
value=. jhfroma value NB. special jhfroma
t=. '<input type="password" id="<ID>" name="<ID>" class="<CLASS>" ',jeditatts,'placeholder="<VALUE>" '
t=. t,'size="<SIZE>" onkeydown="return jev(event)" >'
t=. t hrplc 'ID CLASS VALUE SIZE';id;class;value;size
t jhatt ('~'e.options)#'data-jhsnojdefault="1"'
)

NB.* id jhrad text [;check [;set [;marks [;class [;options]]]]]
NB.  prefered order:text;check;set
NB.  but old style is converted: set;text;check
NB.  set used to change button state in same set
NB.  not input tag type so is not included with submit
NB.  see jhchck for more info
jhrad=: 4 : 0
t=. y addd 0;'rad0';'◯⬤';'jhrad';''
NB. adjust set;text;check to be text;check;set
if. 2~:3!:0>2{t do. t=. (1 2 0{t),3}.t end.
'value check set marks class options'=. t
class=. gdef class;'jhrad'
marks=. gdef marks;'◯⬤'
set=.   gdef set;'rad0'
mark=. 8 u: check{7 u: marks
value=. (8 u: check{7 u: marks),' ',value
t=. x jhb value;class;options
t=. t jhatt 'data-jhsset="',set,'"'
t=. t jhatt 'data-jhscheck="',(":check),'"'
t=. t jhatt 'data-jhsmarks="',marks,'"'
)

{{)n man
run in event handler to return cmds to javascript
    jhrcmds cmds - 0 or more boxed cmds

cmd [0 or more parameters] [ *data]

some cmds have an id parameter to select an html element
id is [locale+]id
id of element or id of element in locale window 

current window may be the form windowo or a widget iframe
 in which case the respnzes is run widget parent
jifr-iframes (term iframes) do not get the parent like widget iframes

alert *text - javascript alert

canvasjs id *drawcmds

chartjs id *chartcmds

copy *data - copy data to clipboard

css *css statements - set extra css statements in document

dialog id op - show/showmodal/close dialog id defined in HBS

pagopen *url LF diw LF specs

scrollintoview id

set id *data
  set id value property if it exists 
  special treatment for jhrad and jhchck

  set id innerHTML property if no value property

show arg - getwindow(arg).focus() - dissecct

urlopen *data - url LF specs - open url
}}
jhrcmds=: 3 : 0
if. jsdata-:'"uninitialized"' do.
 jsdata=: jsencode jcmds y
else. 
 jwdlast=: jwd y
 jwdbuffer=: ''
 jhrajax ({.a.),jsajaxdata=: jsencode jcmds jwdlast
end. 
)

{{)n man
id jhselect texts [;size [;sel [;class [;options ]]]]
dropdown selection box
size 1  one line dropdown
size >1 shows all with scroll
~ option does not call handler
}}
jhselect=: 4 : 0
id=. vid x
'first arg must be list of boxed texts'assert 2=L.{.y
'values size sel class options'=. y addd '';0;'jhselect';''
size=.  gdef size;0
sel=.   gdef sel;0
class=. gdef class;'jhselect'
t=. '<select id="<ID>" name="<ID>" class="<CLASS>" size="<SIZE>" onchange="return jev(event)" >'
t=. t hrplc 'ID CLASS SIZE';id;class;size
opt=. '<option value="<VALUE>" label="<VALUE>" <SELECTED>><VALUE></option>'
for_i. i.#values do.
 t=. t,LF,opt hrplc'VALUE SELECTED';(i{values),(i=sel){'';'selected="selected"'
end.
t=. t,'</select>'
t jhatt ('~'e.options)#'data-jhsnojdefault="1"'
)

NB.* [id] jhspan text [;class]
jhspan=: 3 : 0
'value class'=. y addd 'jhspan'
'<span class="',class,'" >',value,'</span>'
:
'value class'=. y addd 'jhspan'
'<span id="',x,'" class="',class,'">',y,'</span>'
)

NB.* id jhtable '' - html table
jhtable=: 4 : 0
('<table',HBSX,'>')hrplc 'ID CLASS ';x;'jhtable'
)

NB.* jhtable - deprecated - use jhtable
jhtablea=: '<table>' NB. deprecated - use jhtable

NB.* jhtablez - </table>
jhtablez=: '</table>'

{{)n man
id jhtext text [;class [;options ]]
option ~ enter does not run j handler
option ? value is placeholder
deprecated: text size ... - size removed if it is number
}}
jhtext=: 4 : 0
id=. vid x
t=. boxopen y
if. 1<#t do. if. 2~:3!:0 ;1{t do. t=. ({.t),2}.t end. end. NB. remove size
'value class options'=. t addd 'jhtext';''
class=. gdef class;'jhtext'
value=. jhfroma value
t=. '<input type="text" id="<ID>" name="<ID>" class="<CLASS>" ',jeditatts,' onkeydown="return jev(event)" '
if. '?'e.options do.
 t=. t,' placeholder="<VALUE>" >'
else.
 t=. t,' value="<VALUE>" >'
end.
t=. t hrplc 'ID CLASS VALUE';id;class;value
t jhatt ('~'e.options)#'data-jhsnojdefault="1"'
)

{{)n man
id jhtextarea text [;class [;options ]]
no key handler
deprecated: text rows cols removed if numbers
}}
jhtextarea=: 4 : 0
id=. vid x
t=. boxopen y
if. 1<#t do. if. 2~:3!:0 ;1{t do. t=. ({.t),3}.t end. end. NB. remove rows cols
'value class options'=. t addd 'jhtextarea';''
class=. gdef class;'jhtextarea'
t=.   '<textarea id="<ID>" name="<ID>" class="jhtextarea" wrap="off" ',jeditatts,' '
if. '?'e.options do.
 t=. t,' placeholder="<VALUE>" ></textarea>'
else.
 t=. t,' ><VALUE></textarea>'
end.
t hrplc 'ID VALUE';id;value
)

NB*  jhtable data
NB.  y - list of boxed table row data html
jhtr=: 3 : 0
'<tr>','</tr>',~;(<'<td>'),each y,each<'</td>'
)

NB. jgrid - special jht for grid
jhtx=: 3 : 0
t=. '<input type="text" id="<ID>" name="<ID>" class="<CLASS>" <EXTRAS>',jeditatts,'value="<VALUE>" size="<SIZE>" onkeydown="return jev(event)" >'
t hrplc 'ID VALUE SIZE CLASS EXTRAS';5{.y,(#y)}.'';'';'';'ht';''
)

NB. standard menu on events
jmon=: 0 : 0
onblur="return jmenublur(event);"
onfocus="return jmenufocus(event);"
onkeyup="return jmenukeyup(event);"
onkeydown="return jmenukeydown(event);"
onkeypress="return jmenukeypress(event);"
)

NB. add defaults
addd=: 4 : 0
t=. boxopen x
t,(<:#t)}.boxopen y
)

NB. validate id - id can have blank and anything else
vid=: 3 : 0
id=. dltb y
('id must be string')assert (2=3!:0 id),1=$$id
id
)

NB. get default - '' replaced by default
gdef=: 3 : 0
;(''-:;{.y){y
)

NB. get html id and name from y
getidn=: 3 : 0
a=. vid y
;(-.''-:a){'';' id="A" name="A" 'rplc'A';a
)


NB. jhijs event handler
jhijshandler=: 3 : 0
c=. ;coname''
c=. '.ijs',~;(_~:_".c){c;{.copath coname''
t=. jpathsep each 4!:3''
s=. (>:;t i:each '/')}.each t
p=. ;(s i: <c){t NB. get last script
t=. pageopenargs'jijs?jpagearg=',jshortname p
jhrcmds'pageopen *',}:;t,each LF
)

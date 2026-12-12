coclass'jdoc'
coinsert'jhs'

HBS=: 0 : 0
jhclose''
'title'jhh1'jhs verbs/...'
'sel*z'jhselect <selnames''
'jhs..._z_ verbs'
jhbr
'sel*form'jhselect </:~getnames'form'
'jh..._jhs_ verbs and nouns'
jhbr
'sel*all'jhselect </:~(getnames'form'),getnames'util'
'jhs... and jh... and others'
jhhr

jhflexa
 'all'jhdiva''
 '<div class="html1" id="form">~addons/ide/jhs/form.ijs</div>'
 'form'  jhdiv getm '~addons/ide/jhs/form.ijs'
 '<div class="html1" id="util">~addons/ide/jhs/util.ijs</div>'
 'util'  jhdiv getm '~addons/ide/jhs/util.ijs'
 jhdivz
jhflexz
)

CSS=: 0 : 0
.jhselect{width:8em;}
*.jhdiv{white-space:pre;font-family:<PC_FONTFIXED>;}
.html1{font-size:300%;}
#all{<PS_FLEX>}
#all{scroll-padding-top:12em;}
)

ev_sel_change=: 3 : 0
jhrcmds 'scrollintoview ',getv'sel*',getv'jsid'
)

selnames=: 3 : 0
r=. <;._1 ' ',deb,'jhs'names_z_''
)


getnames=: 3 : 0
a=. getallman_jman_ '~addons/ide/jhs/',y,'.ijs'
t=. ;{:each a
t=. (t i. each'='){.each t
)

getm=: 3 : 0
a=. getallman_jman_ y
i=. <:+/\;#each a
a=. jhfroma_jhs_ each ;a
b=. i{a
t=. (b i.each'='){.each b
b=. t jhdiv each (<'<b>'),each b,each <'</b><hr>'
;;b i}a
)

jev_get=: 3 : 0
jsdata=: '"uninitialized"' NB. set jsdata so jhrcmds will set it 
jhrcmds'' NB. no cmds
'jdoc'jhr''
)

NB. check order of man in script
validate=: 3 : 0
d=. getnames'form'
if. d~:/:~d do. echo 'form man is not alpha' end.
d=. getnames'utilh'
if. d~:/:~d do. echo 'utilh man is not alpha' end.
d=. getnames'util'
if. d~:/:~d do. echo 'util man is not alpha' end.
)

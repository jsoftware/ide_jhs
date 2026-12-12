0 : 0
NBblock - contiguous lines that are 1 or more NB. lines , 0 or more blank lines , next line (=:)
NB*block - NBblock where first line starts with NB.*
   man'name' - report manblock for defining =:
   man script - extract all NB.*blocks from script
   man'locale?' - extract all NB.+blocks for scripts that defined the locale
script NBblock with first line start with NB.+ documents the script
)

coclass'jman'

man_z_=: man_jman_

3 : 0''
if. 3~:nc<'jhrcmds_jhs_' do. NB. IFJHS not defined when script loaded
 NB. man in jqt and jconsole
 jselect_z_=: [
 edit_z_=: open_z_
end.
i.0 0
)

NB. install base9 library in ~system - so docs can be found
base9install=: 3 : 0
require'pacman'
a=. jpath'~system'
'r p'=. httpget_jpacman_ 'https://github.com/jsoftware/base9/archive/refs/heads/master.zip'
'download failed'assert 0=r
if. fexist a,'/base9' do.
  'r m'=. rmdir_j_ a,'/base9'
  ('remove old ~system/base9 folder failed: ',m) assert 0=r
end. 
hostcmd_jpacman_ 'unzip -o ',(dquote p),' -d ',dquote a
'base9-master not created'assert fexist a,'/base9-master'
(a,'/base9') frename (a,'/base9-master')
echo'base9 library installed in ~system'
)

base9installhelp=: 0 : 0
standard library scripts (e.g., in ~system)
are built from base library source files
and comments have been stripped out

man needs access to the base library source
to show those comments

to install base library in ~system/base9 run:

   base9install_jman_''
)

zloc=: <,'z'

{{)n man
y is '' or 'name' or 'name_abc_' or '_locale_' or file
doc work when and where it is done - man makes it available

'' lists all man_... names defined
man_jd_server=: docs for system jd system topic server
listed with blanks separating system and topics
   man'  jd  server  ' NB. same as: man'man_jd_server'

name searched in all locales (or just abc) and if found
the defining script is searched for the last defn line
return NB. {{)n block before defn and defn
blank lines between block and defn are ignored

name* searches for name...
*name searches for ...name...
* not supported for 'name_abc_'

if name is defined in multiple scripts they are listed
if script is in ~system the search continues in base9

man'_abc_' - all names defined in abc

man file - return all blocks and defns starting with 
NB.* or {{)n man
}}
man=: 3 : 0
erase'man_jpacman_' NB.! avoid 2 man defines
man_z_=: man_jman_ NB. erase might have man_z_

y=. deb y
if. ''-:y do. jselect_jhs_ mansort getman 'man_*' return. end.
if. 0~:+./'__'E. y do. '__ not allowed' return. end.
if. 0~:+/'./\'e. y do. manscript y return. end.
if. '_'={.y do. manfix (('nl',y)~i.4),each<y return. end.
if. ' 'e.y do. y=. 'man_',(dltb y)rplc ' ';'_' end.
r=.  getman y
jselect_jhs_ ;r
)

NB. sorted by first line
mansort=: 3 : 0
d=. <;._2 y
t=. ".each }:each (>:;d i.each '''')}.each d
t=. (t i. each LF){.each t
(/:t){d

return.
d=. /:~((_2}.each d)i:each '_'){.each d
d=. d rplc each <'''man_';'''  '
d=. d rplc each <'_';'  '
i=. >./;#each d
c=. i-;#each d
d=. d,each (c # each <' '),each <'  ''',LF
;d
)

getman=: 3 : 0
n=. y
if. '*'={:n do. n=. '-',}:n end. NB. map n* to -n
wc=. ({.n)e.'-*' NB. wildcard
if. wc+.-.'_'={:n do.
 NB. man'name' or '-name' or '*name'
 if. ({.n)e. '-*' do.
  r=. manall n
  if. 1~:r do. manfix r return. end. NB. found 0 or more than 1
  n=. ;r NB. only 1 found so get it
  n=. (_2{(n='_')#i.#n){.n NB. strip off locale
 end.
 t=. ('nl 0 1 2 3') doin conl 0
 t=. ('''',n,'''',' nl i.4') doin_jman_ conl 0
 t=. ;(<<n)e. each t
 t=. t#conl 0
 
 if. zloc e. t do.  NB. remove z if it just points to a defn in another locale
  if. '_'={:5!:5 <n,'_z_' do.
   t=. t -. zloc
  end.
 end.  
 
 if. 0=#t do. 'not found' return. end.
 if. 1<#t do. 
  tt=. (<n),each '_',each '_',~each t
  r=. ;LF,~each(<'   man'''),each '''',~each tt
  return.
 end.
 n=. n,'_',(;t),'_'
end.
i=. 4!:4<n
if. i<:0 do. 'not an explicit defn defined by loading a script' return. end. 
f=. i{jpathsep each 4!:3''
bs=. '' NB. might be script leading to base9
t=. jpath'~system/'
if. t-: (#t){.;f do.
 NB. look for defn in base9
 bs=. ('   edit''',(;f),''''),LF NB. script leading to base9
 p=. jpath'~system/base9'
 if. -.fexist p do. base9installhelp return. end.
 dt=. {."1 dirtree p,'/*.ijs'
 dt=. dt-.<p,'/project/standalone.ijs' NB. standalone.ijs defines load_z_ etc
 for_f. dt do.
  r=. f manx n
  if. -.r-:'not found' do. r break. end.
 end.
else.
 bs=. '' NB. not script leading to base9
 r=. f manx n
end.

NB. man_ nouns special
if. ('man_'-: (>:n i.'_'){.n)*.-.n-:'man_jman_' do.
 r=. '   ',n,LF,bs,('   edit''',(;f),''''),LF,n~
else.
 r=. '   ',n,LF,bs,('   edit''',(;f),''''),LF,(LF={.r)}.r
end.
)

manfix=: 3 :0
;LF,~each(<''''),~each(<'   man'''),each y
)

NB. -abc - names that start with abc
NB. *abd - names that contain abc
manall=:3 : 0
n=. dltb y
n=. ('-'={.n)}.n
t=. ('''',n,'''',' nl i.4') doin_jman_ conl 0
b=. 0~:;#each t
t=. b#t
c=. b#conl 0
r=. ''
for_i. i.#t do.
 r=. r, (;i{t),each '_',each (i{c),each'_'
end. 
t;<c
r
)

getallman=: 3 : 0
d=. <;.2 CR-.~fread y
t=. '{{)n man'
i=. ((<t)=(#t){.each d)#i.#d
t=. 'NB.*'
i=. /:~i,((<t)=(#t){.each d)#i.#d

r=. ''
for_n. i do.
 n=. ;n
 start=. ;n{d
 p=. ''
 if. 'NB.*'-:4{.start do.
  p=. n}.d
  a=. 1 i.~(<'NB.')~:3{.each p
  b=. 3}.each a{.p
  p=. a}.p
 else.
  p=. }.n}.d
  a=. 1 i.~(2{.each p)=<'}}'
  b=. a{.p
  p=. }.a}.p
 end.
 an=. deb each p
 p=. ((an ~: <,LF)i.1)}.p
 r=. r,<b,{.p
end.
)


{{)n
find NB./{{)n block before name global assignment
}}
manx=: 4 : 0
d=. LF,~CR-.~fread x
p=. ('_'={:y){::y; ((}:y)i:'_'){.y 
nna=. '(^|[^[:alnum:]_])'
nnz=. '($|[^[:alnum:]_])' NB. .: removed
gass=. '[[:space:]]*=:'
b=.   (nna,p,gass) rxmatches_jregex_ d NB. name
b=. b,(nna,y,gass) rxmatches_jregex_ d NB. name_loc_
if. 0=#b do. 'not found' return. end.
i=. {.{:{:b/:b NB. use the latest in the file if more than 1
i=. i+LF=i{d
i=. +/LF=i{.d NB. lines up to defn

bd=. <;._2 d,LF
NB. bd=. dltb each bdx

t=. i{.bd NB. lines before defn
defn=. i{bd

a=. >:1 i:~ 0~:;#each dltb each t NB. ignore blank lines
t=. a{.t

tx=. dltb t
if. '}}'-:2{.;{:tx do.
 i=. (4{.each tx) i: <'{{)n'
 r=. }.}:i}.t
elseif. 'NB.'-:3{.;{:tx do.
 i=. 1 i:~(<'NB.')~:3{.each tx
 r=. i}.t
 r=. (3*;(<'NB.')=3{.each r)}.each r
elseif. do.
 r=. a:
end.
r=. r,defn
r=. r,(1~:#b)#<'warning: reporting last of ',(":#b),' defns'
;r,each LF
)

doin=: 4 : '(<x)(4 : ''do__y x'')each<"0 y' NB. run sentence in each locale

manscript=: 3 : 0
;;(getallman y),each <<LF
)

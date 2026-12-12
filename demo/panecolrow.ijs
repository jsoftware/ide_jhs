coclass'panecolrow'
coinsert'jhs'

INC=: INC_splitter NB. css/js library files to include

HBS=:  0 : 0
jhclose''
jhdemo 'pane column and row'
'foo'jhb'foo'
jhhr

jhflexa
 jhpanecol''
  'p1' jhpane ''
  jhpanesep''
  jhpanerow''
   'p2' jhpane ''
   jhpanesep''
   'p3' jhpane ''
   jhpanesep''
   'p4' jhpane ''
  jhpanerowz
 jhpanesep''
 'p5' jhpane ''

 jhpanecolz NB. panecol
jhflexz

jhhr
jhdiv 'footer'
)

colcmds=: 0 : 0
setstyle p1 height *50%
setstyle p2 height *20%
setstyle p3 height *10%
setstyle p4 height *10%
setstyle p5 height *10%
) 

rowcmds=: 0 : 0
setstyle p1 height *50%
setstyle p2 width  *60%
setstyle p3 width  *30%
setstyle p4 width  *10%
setstyle p5 height *20%
)

ev_create=: 3 : 0 
t=. sillytext
c=.   <'setstyle p1 height *50%' NB. how panes share space
c=. c,<'setstyle p2 width  *60%'
c=. c,<'setstyle p3 width  *30%'
c=. c,<'setstyle p4 width  *20%'
c=. c,<'setstyle p5 height *10%'
c=. c,<'set p1 *p1 ',t
c=. c,<'set p2 *p2 ',t
c=. c,<'set p3 *p3 ',100{.t
c=. c,<'set p4 *p4 ',t
c=. c,<'set p5 *p5 ',t
jhrcmds c
)

CSS=: 0 : 0
[id^="p"]{white-space:pre;font-family:<PC_FONTFIXED>;overflow:auto;}
)

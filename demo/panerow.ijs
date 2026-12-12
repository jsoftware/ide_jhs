coclass'panerow'
coinsert'jhs'

INC=: INC_splitter NB. css/js library files to include

HBS=:  0 : 0
jhclose''
jhdemo 'pane row'
'foo'jhb'foo'
jhhr

jhflexa
 jhpanerow''
 'p1' jhpane ''
 jhpanesep''
 'p2' jhpane ''
  jhpanesep''
  'p3' jhpane ''
  jhpanesep''
  'p4' jhpane ''
  jhpanesep''
  'p5' jhpane ''
 jhpanerowz
jhflexz

jhhr
jhdiv 'footer'
)

ev_create=: 3 : 0 
t=. sillytext
c=.   <'setstyle p1 width *50%' NB. how panes share space
c=. c,<'setstyle p2 width *20%'
c=. c,<'setstyle p3 width *10%'
c=. c,<'setstyle p4 width *10%'
c=. c,<'setstyle p5 width *10%'
c=. c,<'set p1 *p1 ',t          NB. pane data
c=. c,<'set p2 *p2 ',t
c=. c,<'set p3 *p3 ',100{.t
c=. c,<'set p4 *p4 ',t
c=. c,<'set p5 *p5 ',t
jhrcmds c
)

CSS=: 0 : 0
[id^="p"]{white-space:pre;font-family:<PC_FONTFIXED>;overflow:auto;}
)

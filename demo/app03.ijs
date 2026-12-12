coclass'app03'
coinsert'jhs'

how=: 0 :  0
change CSS at bottom and press set (e.g., change first line salmon to red)<br><br>

CSS statment is documented on the web:<br>
selector { property : value ;}<br>
selector #abc applys to element with id abc<br>
)
      
NB. sentences that define html elements
HBS=: 0 : 0
jhclose''
jhdemo'CSS: look and feel'
'how'  jhdiv   how
'set'  jhb    'set'
'text' jhtext 'hover/focus changes color'
'ta'   jhtextarea ''
)

CSS=: 0 : 0
#set{background-color:salmon;}
#text{background-color:lightblue;}
#text:hover{background-color:pink;}
#text:focus{background-color:yellow;}
#ta{font-family:"monospace";white-space:pre;width:100%;height:24em;}
#how{background-image:linear-gradient(pink,plum,aqua);}
)

ev_create=: {{ jhrcmds 'set ta *',CSS }}

ev_set_click=: {{ jhrcmds 'css *',getv'ta' }}

ev_e_click=: {{
'mid sid type'=. getvs'jmid jsid jtype'
jhrcmds 'set e*text *',mid,'*',sid,' ',type
}}

ev_e_enter=: ev_e_click

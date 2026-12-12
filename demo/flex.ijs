coclass'flex'
coinsert'jhs'

0 : 0
css flex allows dynamic sizing
you can do almost any layout you can imagine
but it can be complicated!
you can do a lot with cut/paste from examples
serious use requires study of extensive online resources
)

HBS=: 0 : 0
         jhclose''
         jhdemo 'flex - textarea'
'hbs'    jhb'HBS'
'css'    jhb'CSS'
'silly'  jhb'silly'
jhflex 'ta'jhtextarea''  NB. wrap element in jhflexa and jhflexz
'footer' jhhn 3;'footer'
)

CSS=: 0 : 0
#ta{<PS_FLEX>} /* flex element must have PS_FLEX */
) 

ev_create=: {{ jhrcmds 'set ta *',sillytext }}
ev_hbs_click=: {{ jhrcmds 'set ta *',HBS }}
ev_css_click=: {{ jhrcmds 'set ta *',CSS }}
ev_silly_click=: {{ jhrcmds 'set ta *',sillytext }}

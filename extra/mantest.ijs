man1=: 3 : 0
man'~addons/ide/jhs/extra/mantest.ijs'
)

man2=: 3 : 0
man each (<'mantest'),each ":each i.4
)

{{)n man
134
134
}}

mantest0=: 0

NB.* adsf
NB.  qwer
NB.  asfadsf

mantest1=: 1

{{)n
asdf
asdf
}}

mantest2=: 2

NB. asdf
NB. asdf

mantest3=: 3

NB.* now is the time

mantest3=: 4

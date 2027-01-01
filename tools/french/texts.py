"""Original French wording for the opening of Emerald, keyed by cartridge address.

Blank lines separate pages. Line breaks are computed by build.py.
{P} player, {R} rival. A trailing "+" line keeps the final page wait.
No text from any released cartridge is included here.
"""
TEXTS = {
# Opening speech
0x082c897b: """Bonjour ! Désolé pour l’attente !

Bienvenue dans le monde des POKéMON !

Je m’appelle SEKO.

Mais tout le monde m’appelle le PROFESSEUR POKéMON.
+""",
0x085e8692: """Voici ce que l’on appelle un “POKéMON”.{PAUSE}
+""",
0x082c8a1f: """Notre monde est peuplé de créatures nommées POKéMON.

Nous vivons à leurs côtés. Ce sont des amis avec qui jouer, et parfois des partenaires de travail.

Il nous arrive aussi de faire équipe pour affronter d’autres DRESSEURS.

Mais même si nous sommes proches, nous ne savons pas tout sur eux.

Les POKéMON gardent encore énormément de secrets.

Pour percer ces mystères, je mène des recherches. C’est mon métier !
+""",
0x082c8bd0: "Et toi, qui es-tu ?",
0x082c8bdd: "Es-tu un garçon ?\nOu bien une fille ?",
0x082c8bff: "Très bien.\nComment t’appelles-tu ?",
0x082c8c1c: "Alors, c’est {P} ?",
0x082c8c2a: """Ah, mais oui !

C’est toi, {P}, qui emménages à BOURG-EN-VOL, là où j’habite ! J’y suis, maintenant !
+""",
0x082c8c7a: """Alors, c’est le grand moment ?

Ta propre aventure est sur le point de commencer.

Courage ! Saute dans le monde des POKéMON, où t’attendent des rêves, des aventures et des amis !

Bon, je t’attendrai plus tard. Passe me voir à mon LABO POKéMON.
+""",
# Moving day
0x081e86bc: """MAMAN: {P}, nous y voilà !

Ça a dû être fatigant, ce voyage au milieu des cartons.

Eh bien, voici BOURG-EN-VOL.

Qu’en dis-tu ?\nC’est notre nouvelle maison !

C’est un petit coin charmant. Je crois qu’on y vivra bien, pas toi ?

Et tu as ta propre chambre, {P} !\nViens, on entre.""",
0x0823bf75: """Il y a un logo POKéMON sur le carton.

Ça vient d’une société POKéMON de déménagement et de livraison.""",
0x081f7a46: """Ces POKéMON déménageurs portent tout et font même le ménage. C’est vraiment pratique !

{P}, ta chambre est à l’étage.\nVa vite la voir !

PAPA t’a acheté une horloge pour fêter notre arrivée ici. N’oublie pas de la mettre à l’heure !""",
0x081f7b24: """MAMAN: Eh bien, {P} ?

Tu n’as pas envie de découvrir ta chambre ?""",
0x081f7b67: """MAMAN: {P}.

Va régler l’horloge dans ta chambre, d’accord ?""",
0x081f869a: """MAMAN: {P}, ta nouvelle chambre te plaît ?

Parfait ! Tout est bien rangé !

En bas aussi, ils ont fini de tout installer.

C’est pratique, ces POKéMON déménageurs !

Ah, vérifie qu’il ne manque rien sur ton bureau.""",
0x081f7b96: "MAMAN: Oh ! {P}, {P} !\nVite ! Viens voir !",
0x081f7bbc: """MAMAN: Regarde ! C’est l’ARÈNE de CLÉMENTI-VILLE ! On va peut-être voir PAPA !""",
0x081f7ec6: """REPORTER: …C’était notre reportage en direct de l’ARÈNE de CLÉMENTI-VILLE.""",
0x081f7bf1: """MAMAN: Oh… C’est terminé.

Je crois que PAPA est passé à l’écran, mais on l’a raté. Dommage.""",
0x081f7c35: """Ah, au fait.\nUn ami de PAPA habite ici.

Il s’appelle PROF. SEKO.

C’est notre voisin d’à côté. Tu devrais aller te présenter.""",
0x081f7cc3: "MAMAN: À plus tard !",
0x081f7cd8: "MAMAN: As-tu rendu visite au PROF. SEKO pour te présenter ?",
0x081f7d08: """MAMAN: Comment ça va, {P} ?\nTu as l’air un peu à plat.

Repose-toi donc un moment.""",
0x081f7d5c: "MAMAN: Fais bien attention !",
0x081f7f0f: """Il y a un film à la télé.

Deux hommes dansent sur un piano géant.

Bon, il faut y aller !""",
0x081f877f: """{P} ouvre le carnet.

RÈGLE D’AVENTURE No 1\nSTART ouvre le MENU.

RÈGLE D’AVENTURE No 2\nSAVE garde ta progression.

Les autres pages sont vides…""",
0x081f884f: """C’est une Nintendo GameCube.

Une Game Boy Advance y est branchée et sert de manette.""",
0x08272d87: "{P} allume le PC.",
0x08272cd5: """Un e-mail de l’ÉCOLE DES DRESSEURS est arrivé.

… … … … … …

Un POKéMON peut connaître quatre capacités au maximum.

On reconnaît un bon DRESSEUR aux capacités qu’il choisit.

… … … … … …""",
# Littleroot Town
0x081e8acf: """Avec un PC, tu peux ranger des objets et des POKéMON.

La science, c’est incroyable !""",
0x081e8b25: """Le PROF. SEKO étudie dans son LABO pendant des jours, puis il file dans la nature pour ses recherches…

Mais quand est-il chez lui ?""",
0x081e8bb8: """Euh, euh, euh !

Si tu sors et que tu vas dans l’herbe, des POKéMON sauvages vont surgir !""",
0x081e8c3a: """Euh, salut !

Il y a des POKéMON qui font peur, dehors ! J’entends leurs cris !

J’aimerais aller voir, mais je n’ai pas de POKéMON…

Tu veux bien aller voir ce qui se passe pour moi ?""",
0x081e8ce3: "Tu as sauvé le PROF. SEKO !\nJe suis si content !",
0x081e8d07: "Tu vas attraper des POKéMON ?\nBonne chance !",
0x081e8c07: "C’est dangereux si tu n’as pas ton propre POKéMON.",
0x081e8d32: "BOURG-EN-VOL\n“La ville aux couleurs simples.”",
0x081e8d69: "LABO POKéMON DU PROF. SEKO",
0x081e8d83: "MAISON DE {P}",
0x081e8d8e: "MAISON DU PROF. SEKO",
0x081e87e1: "MAMAN: Attends, {P} !",
0x081e87f0: """MAMAN: {P} ! {P} !\nAs-tu vu le PROF. SEKO ?

Oh ! Quel adorable POKéMON !\nC’est lui qui te l’a donné ?\nComme c’est gentil !

On voit que tu tiens de ton père.\nVous allez bien ensemble !

Tiens ! Si tu pars à l’aventure, mets ces CHAUSSURES DE SPORT.

Tu vas filer comme le vent !""",
0x081e8925: "{P} met les CHAUSSURES DE SPORT.",
0x081e894f: """MAMAN: {P}, il y avait un mode d’emploi avec.

“Appuyez sur le Bouton B pour courir à toute vitesse !

“Enfilez ces CHAUSSURES DE SPORT et foncez au grand air !”""",
0x081e8a03: """… … … … … … … …\n… … … … … … … …

Dire que tu as déjà ton propre POKéMON… Ton père sera ravi.

…Mais fais attention à toi, hein ?\nAu moindre souci, reviens ici.

Allez, en route, mon trésor !""",
# Birch's house
0x081f8bc5: """Oh, bonjour. Et tu es ?

… … … … … … … … …\n… … … … … … … … …

Ah, c’est {P}, de la maison d’à côté ! Bienvenue !

Nous avons un enfant qui a à peu près ton âge.

L’idée de se faire un nouvel ami lui plaisait beaucoup.

Notre enfant est à l’étage, je crois.""",
0x081f8ca5: """Tel père, tel enfant.

Mon mari est aussi fou de POKéMON que notre enfant.

S’il n’est pas à son LABO, il doit être à quatre pattes dans l’herbe.""",
0x081f8d37: """Ah, {R} !

Trop de POKéMON en tête pour remarquer ta visite, {P}.""",
0x081f8d93: """Oh, {R} vient de partir pour la ROUTE 103.

Tel père, tel enfant.\n{R} ne tient pas en place.""",
0x081f8e01: """Je trouve ça merveilleux de voyager avec des POKéMON.

Mais repasse chez toi de temps en temps pour rassurer ta mère.

Elle ne le dira peut-être pas, mais elle s’inquiète sûrement pour toi, {P}.""",
0x081f9262: """Salut, toi !

Tu as déjà ton propre POKéMON ?""",
0x081f9991: """C’est la POKé BALL de {R} !

Mieux vaut ne pas y toucher.""",
}
BRENDAN = """Hé !\nToi…

T’es qui ?

Ah, c’est toi, {P}, non ?\nTu viens d’emménager à côté ?

Je ne savais pas que tu étais une fille.

PAPA, le PROF. SEKO, m’a dit que l’enfant d’un CHAMPION D’ARÈNE arrivait. J’imaginais un garçon.

Je m’appelle BRICE.\nAlors, salut !

Hein ? Mais, {P}, tu n’as pas de POKéMON ?

Tu veux que j’aille t’en attraper un ?

Ah, mince, j’oubliais…

Je dois aider mon père à attraper des POKéMON sauvages.

Une autre fois, d’accord ?"""
MAY = """Hein ?\nQui… Qui es-tu ?

… … … … … … … …\n… … … … … … … …

Ah, c’est toi, {P}.\nTu arrives donc aujourd’hui.

Euh… Moi, c’est FLORA.\nRavie de te rencontrer !

Je…\nJe rêve de devenir amie avec les POKéMON du monde entier.

Je… Mon père, le PROF. SEKO, m’a parlé de toi, {P}.

J’espérais que tu serais sympa et qu’on s’entendrait bien.

Oh, c’est bête, non ?\nOn vient à peine de se rencontrer.

Hé hé hé…

Oh, non ! J’oubliais !

Je devais aider PAPA à attraper des POKéMON sauvages !

À plus tard, {P} !"""
TEXTS.update({0x081f90b4: BRENDAN, 0x081f97b4: BRENDAN, 0x081f8ec6: MAY, 0x081f959c: MAY})
TEXTS.update({
# Route 101
0x081ebe8f: "À… À l’aide !",
0x081ebe9a: """Hé ! Toi, là-bas !\nPitié ! Aide-moi !

Dans mon SAC !\nIl y a une POKé BALL !""",
0x081ebedf: "Mais… Où vas-tu ?!\nNe me laisse pas comme ça !",
0x081ebfdd: """Si tes POKéMON sont fatigués, va dans un CENTRE POKéMON.

Il y en a un à ROSYÈRES, juste à côté.""",
0x081ec04a: """Dans les hautes herbes, des POKéMON sauvages vont te sauter dessus.

Pour attraper des POKéMON, c’est là qu’il faut chercher.""",
0x081ebf12: """PROF. SEKO: Ouf…

J’étudiais les POKéMON sauvages dans l’herbe quand on m’a attaqué.

Tu m’as sauvé.\nMerci beaucoup !

Oh ?

Mais tu es {P} !

Ce n’est pas l’endroit pour discuter. Viens me voir plus tard à mon LABO POKéMON, d’accord ?""",
0x085e8c53: "Le PROF. SEKO est en danger !\nChoisis un POKéMON et aide-le !",
0x085e8c90: "Choisir ce POKéMON ?",
# Birch's lab
0x081fa74d: """PROF. SEKO: Alors, {P}.

Ton père m’a beaucoup parlé de toi.

Il paraît que tu n’as pas encore ton propre POKéMON.

Mais tout à l’heure, tu as combattu avec brio !

Tu as bien le sang de ton père dans les veines !

Ah oui. Pour te remercier de m’avoir sauvé, je t’offre le POKéMON que tu as utilisé.

{P} reçoit le POKéMON !""",
0x081fa8b1: "PROF. SEKO: Et si tu en profitais pour lui donner un surnom ?",
0x081fa8f6: """PROF. SEKO: Avec du travail et de l’expérience, je pense que tu feras un excellent DRESSEUR.

Mon enfant, {R}, étudie aussi les POKéMON et m’aide dans mes recherches.

{P}, et si tu allais voir {R} ?""",
0x081fa9d5: """PROF. SEKO: Super !\n{R} sera aux anges.

Tu apprendras avec {R} ce que veut dire être DRESSEUR.""",
0x081faa35: "PROF. SEKO: Oh, ne dis pas ça.\nTu devrais aller voir {R}.",
0x081fa4e2: """Hein ? Le PROF. SEKO ?

Il est sur le terrain.\nDonc, il n’est pas ici.

Ah, je t’explique ce que c’est.

C’est étudier les choses en pleine nature, dans les champs ou les montagnes, et pas dans un labo.

Le PROF n’aime pas rester au bureau. Il préfère aller voir les choses en vrai plutôt que de les lire ici.""",
0x081fa641: "Le PROF n’aime pas rester au bureau. Il préfère aller voir les choses en vrai plutôt que de les lire ici.",
0x081fa6ce: """Le PROF. SEKO étudie où vivent les POKéMON et comment ils se répartissent.

Il adore aussi que {R} l’aide. Il y a beaucoup d’amour, là-dedans.""",
0x081faa74: """PROF. SEKO: {R} ?\nÀ la maison, je crois.

Ou encore en train de fouiller les hautes herbes…

Si toi ou tes POKéMON êtes fatigués, allez vous reposer chez toi.""",
0x081fb0a2: "Cette machine a l’air sérieuse.\nLe PROF doit s’en servir.",
0x081fb0e7: "C’est un PC de recherche.\nMieux vaut ne pas y toucher.",
0x081fb124: "C’est plein de livres sur les POKéMON.",
0x081fb148: "Ce livre est trop compliqué.",
# Names inserted by the cartridge wherever it mentions the rival
0x085e8260: "FLORA",
0x085e8258: "BRICE",
})

# language: fr
Fonctionnalité: Calculer la disponibilité d'une presse pour un quart

  Scénario: quart de 480 minutes avec une pause, une panne et un changement de série
    Soit un quart de {480} minutes sur {'presse 1'}
    Et une pause planifiée de {30} minutes
    Et une panne de {45} minutes
    Et un changement de série de {15} minutes
    Quand je consulte la disponibilité de {'presse 1'} pour ce quart
    Alors je vois le texte {'Temps requis : 450 min'}
    Et je vois le texte {'Temps de marche : 390 min'}
    Et je vois le texte {'Disponibilité : 86,7 %'}

  Scénario: arrêt à cheval sur la fin du quart tronqué aux bornes du quart
    Soit un quart sur {'presse 1'} le mardi 6 octobre 2026 de {'05:00'} à {'13:00'} heure de Paris
    Et une panne de {'12:30'} à {'13:30'} heure de Paris
    Quand je consulte la disponibilité de {'presse 1'} pour ce quart
    Alors la durée retenue pour la panne est de {30} minutes
    Et je vois le texte {'Disponibilité : 93,8 %'}

  Scénario: quart sans aucun arrêt
    Soit un quart de {480} minutes sur {'presse 1'} sans arrêt
    Quand je consulte la disponibilité de {'presse 1'} pour ce quart
    Alors je vois le texte {'Disponibilité : 100,0 %'}

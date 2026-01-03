import '../../domain/entities/farming_method.dart';
import '../../domain/entities/climate.dart';
import '../../domain/repositories/farming_method_repository.dart';
import '../../domain/entities/getting_started_step.dart';

class FarmingMethodRepositoryImpl implements FarmingMethodRepository {
  @override
  Future<List<FarmingMethod>> getAllMethods() async {
    return [
      // 🌿 CULTURE BIO-INTENSIVE
      FarmingMethod(
        name: "Culture bio-intensive",
        description:
        "Méthode de production à haut rendement sur petite surface avec double bêchage et rotations intensives.",
        climate: ClimateType.tempere,
        level: FarmingLevel.intermediaire,
        environment: FarmingEnvironment.rural,
        minSurface: 100,
        estimatedYield: "Très élevé (4-10x agriculture conventionnelle)",
        advantages: [
          "Rendement élevé : jusqu'à 10 fois plus que l'agriculture conventionnelle",
          "Faible mécanisation : travail manuel, réduction des coûts",
          "Respect du sol : amélioration de la fertilité naturelle",
          "Économie d'eau : jusqu'à 67% d'économie",
          "Production locale : circuits courts favorisés",
          "Autonomie semencière possible",
        ],
        constraints: [
          "Forte intensité de travail : 40-50h/semaine minimum",
          "Bonne planification requise : calendrier de cultures précis",
          "Apprentissage technique : formation recommandée",
          "Investissement initial en outils de qualité",
          "Nécessite une bonne condition physique",
        ],
        examples: [
          "Jean-Martin Fortier (Ferme des Quatre-Temps, Québec)",
          "La Grelinette (France)",
          "Curtis Stone (Urban Farmer)",
        ],
        steps: [
          const GettingStartedStep(
            order: 1,
            title: "Analyse et préparation du terrain",
            description:
            "🔍 Évaluez votre terrain :\n• Mesurez la surface disponible (min. 100m²)\n• Testez le sol (pH, texture, drainage)\n• Identifiez l'ensoleillement (6-8h/jour nécessaire)\n• Vérifiez l'accès à l'eau\n• Délimitez les zones de culture en planches de 75cm",
          ),
          const GettingStartedStep(
            order: 2,
            title: "Acquisition des outils essentiels",
            description:
            "🛠️ Investissez dans des outils de qualité :\n• Grelinette ou fourche-bêche\n• Râteau, binette, sarcloir\n• Cordeau et plantoir\n• Arrosoir ou système d'irrigation\n• Brouette\n• Outils de semis (semoir de précision)\nBudget estimé : 500-1000€",
          ),
          const GettingStartedStep(
            order: 3,
            title: "Formation et planification",
            description:
            "📚 Formez-vous avant de démarrer :\n• Suivez une formation en maraîchage bio-intensif\n• Étudiez les rotations de cultures\n• Créez un plan de culture sur 12 mois\n• Établissez un calendrier de semis\n• Calculez vos besoins en semences et plants\n• Prévoyez votre stratégie de commercialisation",
          ),
          const GettingStartedStep(
            order: 4,
            title: "Préparation du sol (double bêchage)",
            description:
            "🌱 Préparez vos planches de culture :\n• Effectuez un double bêchage initial (travail profond 60cm)\n• Incorporez du compost mûr (2-3kg/m²)\n• Créez des planches permanentes de 75cm de large\n• Aménagez des allées de 30-40cm\n• Nivelez et affinez la surface\n• Paillez si nécessaire",
          ),
          const GettingStartedStep(
            order: 5,
            title: "Premiers semis et plantations",
            description:
            "🌾 Démarrez avec des cultures faciles :\n• Saison 1 : salades, radis, épinards, carottes\n• Semez en lignes serrées pour maximiser l'espace\n• Respectez les densités recommandées\n• Commencez petit (1-2 planches) puis étendez\n• Notez tout : dates, variétés, résultats\n• Établissez un système de rotation dès le départ",
          ),
          const GettingStartedStep(
            order: 6,
            title: "Suivi et optimisation",
            description:
            "📊 Perfectionnez votre système :\n• Tenez un carnet de bord détaillé\n• Mesurez vos rendements par planche\n• Analysez votre rentabilité\n• Ajustez vos rotations selon les résultats\n• Améliorez continuellement votre sol\n• Développez votre réseau de vente\n• Objectif : autonomie et rentabilité en 2-3 ans",
          ),
        ],
      ),

      // 🌳 PERMACULTURE
      FarmingMethod(
        name: "Permaculture",
        description:
        "Système agricole durable inspiré des écosystèmes naturels, visant l'autonomie et la résilience à long terme.",
        climate: ClimateType.tempere,
        level: FarmingLevel.debutant,
        environment: FarmingEnvironment.rural,
        minSurface: 200,
        estimatedYield: "Élevé à long terme (rendement croissant avec les années)",
        advantages: [
          "Durabilité : système auto-fertile qui s'améliore avec le temps",
          "Faible dépendance externe : autonomie en semences et intrants",
          "Biodiversité : création d'écosystèmes riches et résilients",
          "Économie d'eau : rétention naturelle, paillage permanent",
          "Peu de travail après installation : 10-20h/semaine",
          "Production diversifiée : légumes, fruits, plantes médicinales",
          "Stockage de carbone : lutte contre le changement climatique",
        ],
        constraints: [
          "Résultats plus lents au départ : 2-3 ans avant pleine production",
          "Conception complexe : nécessite une bonne compréhension des écosystèmes",
          "Investissement temps initial : design et installation (3-6 mois)",
          "Surfaces plus grandes nécessaires pour viabilité économique",
          "Rendements moins prévisibles la première année",
        ],
        examples: [
          "Ferme du Bec Hellouin (France) - référence mondiale",
          "Ferme de la Bourdaisière (France)",
          "Ridgedale Farm (Suède)",
          "Zaytuna Farm (Australie) - Geoff Lawton",
        ],
        steps: [
          const GettingStartedStep(
            order: 1,
            title: "Observation et analyse du site",
            description:
            "👁️ Observez pendant au moins une saison :\n• Cartographiez votre terrain (topographie, zones humides)\n• Notez les trajectoires du soleil selon les saisons\n• Identifiez les vents dominants\n• Repérez les ressources existantes (eau, arbres, faune)\n• Étudiez le sol en différents points\n• Observez la végétation spontanée (bio-indicateurs)\n• Photographiez régulièrement pour suivre l'évolution",
          ),
          const GettingStartedStep(
            order: 2,
            title: "Formation en permaculture",
            description:
            "🎓 Acquérez les connaissances essentielles :\n• Suivez un PDC (Permaculture Design Course) de 72h minimum\n• Étudiez les principes de design (zonage, secteurs, guildes)\n• Apprenez les techniques de base (buttes, keyline, swales)\n• Visitez des fermes en permaculture établies\n• Rejoignez une communauté de pratique\n• Lisez les ouvrages de référence (Mollison, Holmgren)\nCoût formation : 800-1500€",
          ),
          const GettingStartedStep(
            order: 3,
            title: "Design permaculturel complet",
            description:
            "🗺️ Concevez votre système avant de planter :\n• Créez un plan de zonage (zones 0 à 5)\n• Placez les éléments selon leur fréquence d'usage\n• Concevez la gestion de l'eau (captage, stockage, distribution)\n• Planifiez les chemins et accès\n• Dessinez les guildes de plantes (associations)\n• Intégrez bâtiments, animaux, énergie\n• Faites valider votre design par un expert si possible",
          ),
          const GettingStartedStep(
            order: 4,
            title: "Gestion de l'eau et sol vivant",
            description:
            "💧 Installez les infrastructures permanentes :\n• Créez des swales (fossés de niveau) si pente\n• Installez des cuves de récupération d'eau de pluie\n• Aménagez une mare ou bassin (biodiversité + irrigation)\n• Paillez massivement tout le sol nu (15-20cm)\n• Plantez des haies brise-vent multi-étagées\n• Commencez le compostage et lombricompostage\n• Ne travaillez plus le sol (zéro labour)",
          ),
          const GettingStartedStep(
            order: 5,
            title: "Plantations structurantes",
            description:
            "🌲 Installez d'abord les éléments pérennes :\n• Plantez les arbres fruitiers et à noix (premiers éléments)\n• Installez les petits fruits (groseilles, framboises)\n• Semez les plantes fixatrices d'azote (légumineuses)\n• Créez une forêt comestible (strates multiples)\n• Plantez des haies mellifères pour les pollinisateurs\n• Intégrez plantes aromatiques et médicinales\n• Année 1 : privilégier l'installation sur la production",
          ),
          const GettingStartedStep(
            order: 6,
            title: "Production maraîchère et animaux",
            description:
            "🥕 Développez la production alimentaire :\n• Installez des zones de culture annuelle (buttes, lasagnes)\n• Pratiquez les semis successifs et associations\n• Intégrez des poules (œufs + fertilisation)\n• Envisagez d'autres animaux selon le contexte (canards, moutons)\n• Développez la multiplication de semences\n• Créez des systèmes de conservation (séchage, lactofermentation)\n• Objectif : autonomie alimentaire progressive sur 3-5 ans",
          ),
        ],
      ),

      // 💧 HYDROPONIE
      FarmingMethod(
        name: "Hydroponie",
        description:
        "Culture hors sol ultra-productive avec solution nutritive contrôlée, idéale pour production urbaine et verticale.",
        climate: ClimateType.tropical,
        level: FarmingLevel.avance,
        environment: FarmingEnvironment.urbain,
        minSurface: 20,
        estimatedYield: "Très élevé (10-15x culture traditionnelle, récoltes multiples/an)",
        advantages: [
          "Gain de place exceptionnel : production verticale possible",
          "Production toute l'année : contrôle total de l'environnement",
          "Croissance rapide : jusqu'à 50% plus rapide que le sol",
          "Économie d'eau : 90% d'eau en moins vs agriculture traditionnelle",
          "Pas de maladies du sol : moins de traitements nécessaires",
          "Qualité constante : standardisation de la production",
          "Récoltes prévisibles : planification précise possible",
          "Production urbaine : proximité des consommateurs",
        ],
        constraints: [
          "Coût initial élevé : 5000-20000€ selon système",
          "Dépendance technologique : électricité indispensable",
          "Dépendance aux intrants : achat régulier de solution nutritive",
          "Compétences techniques : électricité, plomberie, chimie",
          "Maintenance régulière : contrôle quotidien pH et EC",
          "Risque de panne : système de secours recommandé",
          "Investissement en formation : courbe d'apprentissage importante",
        ],
        examples: [
          "Agricool (fraises urbaines, Paris)",
          "InFarm (herbes aromatiques, Berlin)",
          "AeroFarms (ferme verticale, New Jersey)",
          "Gotham Greens (toits de New York)",
          "PlantLab (Pays-Bas)",
        ],
        steps: [
          const GettingStartedStep(
            order: 1,
            title: "Choix du système et de l'emplacement",
            description:
            "⚙️ Déterminez votre configuration :\n• Choisissez un type (NFT, DWC, Aéroponie, Bioponie)\n• Pour débuter : système DWC (Deep Water Culture)\n• Sélectionnez un local (garage, cave, serre, toit)\n• Vérifiez : accès électricité, eau, ventilation\n• Superficie min : 20m² pour rentabilité\n• Température idéale : 18-24°C constante\n• Calculez charge électrique (pompes + éclairage)",
          ),
          const GettingStartedStep(
            order: 2,
            title: "Formation technique approfondie",
            description:
            "📖 Maîtrisez les fondamentaux :\n• Formation hydroponique professionnelle (3-5 jours)\n• Comprenez la nutrition végétale (NPK, micro-éléments)\n• Apprenez à mesurer pH (5.5-6.5) et EC (1.2-2.5 mS/cm)\n• Étudiez les cycles de croissance des plantes\n• Formez-vous aux systèmes électriques et de pompage\n• Comprenez la gestion de l'éclairage (LED horticole)\n• Maîtrisez la désinfection et prévention maladies\nCoût formation : 500-1500€",
          ),
          const GettingStartedStep(
            order: 3,
            title: "Installation du système complet",
            description:
            "🔧 Montez votre infrastructure :\n• Achetez kit complet ou construisez DIY\n• Installez bacs/gouttières de culture\n• Montez système de pompage et circulation\n• Installez éclairage LED horticole (spectre complet)\n• Posez système de ventilation/extraction\n• Instalez chauffage/climatisation si nécessaire\n• Testez étanchéité et circulation pendant 48h\nBudget 20m² : 5000-10000€",
          ),
          const GettingStartedStep(
            order: 4,
            title: "Préparation solution nutritive",
            description:
            "🧪 Préparez votre environnement nutritif :\n• Achetez engrais hydroponiques professionnels (A+B)\n• Préparez solution mère selon dosage fabricant\n• Mesurez EC (conductivité) : cible 1.5-2.0 mS/cm\n• Ajustez pH avec solutions dédiées : cible 5.8-6.2\n• Filtrez l'eau si nécessaire (osmose inverse recommandée)\n• Installez systèmes de mesure continue (pH-mètre digital)\n• Prévoyez stock de solution et pH-mètres de rechange",
          ),
          const GettingStartedStep(
            order: 5,
            title: "Premiers essais de culture",
            description:
            "🌱 Démarrez avec des cultures faciles :\n• Commencez par salades (laitue, roquette) - cycle 4-6 semaines\n• Utilisez plants ou germez graines en rockwool/perlite\n• Transférez en système quand 2-3 vraies feuilles\n• Surveillez quotidiennement : température, pH, EC, niveau eau\n• Ajustez solution tous les 7-14 jours\n• Contrôlez l'éclairage : 14-16h/jour en croissance\n• Documentez tout : paramètres, croissance, problèmes",
          ),
          const GettingStartedStep(
            order: 6,
            title: "Optimisation et diversification",
            description:
            "📈 Perfectionnez votre production :\n• Analysez rendements et ajustez paramètres\n• Diversifiez cultures : tomates, fraises, herbes aromatiques\n• Optimisez rotation : plantez toutes les 2 semaines\n• Automatisez (timer, doseurs, capteurs IoT)\n• Établissez plan sanitaire strict\n• Développez clientèle (restaurants, AMAP, marchés)\n• Calculez rentabilité : objectif 20-30€/m²/mois\n• Envisagez expansion si rentable après 6 mois",
          ),
        ],
      ),

      // 🌾 AGRICULTURE RÉGÉNÉRATIVE (Bonus)
      FarmingMethod(
        name: "Agriculture régénérative",
        description:
        "Approche holistique visant à restaurer la santé des sols et la biodiversité tout en produisant de la nourriture.",
        climate: ClimateType.tempere,
        level: FarmingLevel.intermediaire,
        environment: FarmingEnvironment.rural,
        minSurface: 500,
        estimatedYield: "Élevé et croissant (amélioration annuelle du sol)",
        advantages: [
          "Régénération des sols : augmentation matière organique 1-2%/an",
          "Séquestration carbone : contribution climat positif",
          "Résilience aux sécheresses : rétention d'eau améliorée",
          "Réduction intrants : autonomie progressive",
          "Biodiversité : habitat pour auxiliaires et pollinisateurs",
          "Rentabilité croissante : réduction des coûts, primes bio/carbone",
        ],
        constraints: [
          "Transition 3-5 ans : période d'adaptation du système",
          "Changement de paradigme : formation et accompagnement nécessaires",
          "Surfaces conséquentes : min 0.5 ha pour viabilité",
          "Suivi régulier : analyses de sol, observation",
        ],
        examples: [
          "Ferme de Cagnolle (Pays Basque)",
          "Domaine de Roudoule (Provence)",
          "Kiss the Ground (Mouvement USA)",
        ],
        steps: [
          const GettingStartedStep(
            order: 1,
            title: "Diagnostic initial du sol",
            description:
            "🔬 État des lieux de votre sol :\n• Analyse complète (NPK, pH, matière organique, CEC)\n• Test à la bêche (structure, compaction, vie)\n• Évaluation biodiversité (vers de terre, insectes)\n• Cartographie des zones (érosion, tassement)\n• Photos témoins pour suivi\n• Objectif : taux MO > 4% à atteindre",
          ),
          const GettingStartedStep(
            order: 2,
            title: "Formation et plan de transition",
            description:
            "🎯 Concevez votre stratégie :\n• Formation agriculture régénérative (Maraîchage Sol Vivant)\n• Élaborez plan transition sur 3-5 ans\n• Planifiez arrêt labour progressif\n• Sélectionnez couverts végétaux adaptés\n• Identifiez partenaires (débouchés, conseil)\n• Budget transition : prévoir baisse rendement an 1-2",
          ),
          const GettingStartedStep(
            order: 3,
            title: "Couverts végétaux permanents",
            description:
            "🌾 Couvrez et nourrissez votre sol :\n• Semez couverts multi-espèces (8-12 espèces min)\n• Mélangez graminées + légumineuses + crucifères\n• Maintenir couvert 10-12 mois/an\n• Ne jamais laisser sol nu\n• Fauchez sans enfouir (mulch sur place)\n• Semez après culture ou avant dérobée\nCoût semences : 50-100€/ha",
          ),
          const GettingStartedStep(
            order: 4,
            title: "Réduction du travail du sol",
            description:
            "🚜 Travaillez moins, mieux :\n• Arrêtez le labour immédiatement\n• Utilisez outils superficiels (< 5cm)\n• Privilégiez semis direct si possible\n• Investissez dans semoir adapté\n• Roulez couverts au lieu de les enfouir\n• Laissez racines en place (structure)\n• Patience : amélioration visible en 2-3 ans",
          ),
          const GettingStartedStep(
            order: 5,
            title: "Diversification et intégration",
            description:
            "🔄 Complexifiez votre système :\n• Allongez rotations (5-7 cultures min)\n• Introduisez prairies temporaires\n• Intégrez animaux si possible (poules, moutons)\n• Plantez haies et arbres agroforestiers\n• Créez infrastructures agro-écologiques\n• Développez vente directe valorisant pratiques\n• Rejoignez réseau (Maraîchage Sol Vivant, Ver de Terre Production)",
          ),
          const GettingStartedStep(
            order: 6,
            title: "Suivi et amélioration continue",
            description:
            "📊 Mesurez vos progrès :\n• Analyses sol annuelles (suivi MO, vie biologique)\n• Comptages vers de terre réguliers\n• Tests infiltration eau (amélioration drainage)\n• Mesures rendements (objectif : retour baseline an 3)\n• Calcul empreinte carbone (certificats possible)\n• Photos comparatives annuelles\n• Bilan économique : réduction charges 30-50% possible\n• Partagez résultats (effet d'entraînement)",
          ),
        ],
      ),
    ];
  }
}
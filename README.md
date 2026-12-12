# Application EpiBrother

EpiBrother est une solution de messagerie interne destinée aux entreprises. Son objectif est d’analyser les échanges professionnels à l’aide de l’intelligence artificielle afin de détecter les comportements et les messages contraires au règlement intérieur de l’entreprise.

Lorsqu’un message est identifié comme potentiellement contraire aux règles établies par l’entreprise, il est automatiquement signalé au manager concerné afin qu’il puisse examiner la situation et prendre les mesures appropriées.

L’application est disponible sur macOS.

## Découpage des responsabilités

- Jules Ladaigue : chef de projet
- Quentin Coedo : architecte sécurité et Red Team
- Olivier Bensemhoun : développeur

## Planning

Le projet sera découpé en cinq séances de quatre heures, chacune avec un backlog et un jalon.

### Liste des jalons

* **Jeudi 19 novembre : définir le projet**
  - Décision sur l’objectif de l’application et définition du périmètre
  - Répartition des rôles et de la charge de travail
  - Analyse STRIDE
  - Définition des différentes fonctionnalités
* **Vendredi 20 novembre : choix technique de réalisation**
  - Choix de l’architecture et des différents composants de l’application
  - Étude pour sécuriser l’application
  - Affinage du backlog avec les user stories et les tâches
* **Lundi 23 novembre : création du MVP**
  - Développement des différentes fonctionnalités
  - Relecture du code et vérification de la sécurité
  - Test utilisateur pour vérifier le bon fonctionnement
* **Vendredi 27 novembre : retour d’audit**
  - Audit des autres groupes
  - Correction des problèmes potentiels rencontrés lors des audits croisés
  - Affinage à la suite des retours sur l’interface
* **Mercredi 15 janvier**
  - Préparation à la soutenance finale
  - Démonstration en direct de l’application

## Backlog

* **Authentification**
  - [Frontend] Créer l’écran de connexion - Terminé
  - [Frontend] Gérer les erreurs d’identification et afficher les messages appropriés - Terminé
  - [Frontend] Conserver la session de l’utilisateur connecté - Terminé
  - [Frontend] Permettre la déconnexion - Terminé
  - [Backend] Créer le service d’authentification - Terminé
  - [Backend] Vérifier les identifiants de l’utilisateur - Terminé
  - [Backend] Générer et valider le jeton de session - Terminé
  - [Backend] Révoquer la session lors de la déconnexion - Terminé
  - [Backend] Contrôler les accès selon le rôle de l’utilisateur - Terminé

* **Envoi de messages entre utilisateurs**
  - Chiffrement des messages
    - [Frontend] Chiffrer le message au moment de l’envoi - Terminé
    - [Frontend] Déchiffrer le message au moment de la réception - Terminé
    - [Backend] Service pour générer les clés de chiffrement - À faire
  - Chat entre collègues
    - [Frontend] Envoyer des messages aux collègues ayant le même manager - Terminé
    - [Frontend] Afficher la liste des collègues - Terminé
    - [Frontend] Afficher l’historique des conversations - Terminé
    - [Backend] Service pour récupérer la liste des collègues - Terminé
    - [Backend] Service pour récupérer la liste des messages chiffrés - Terminé
    - [Backend] Service pour transmettre les messages aux destinataires - Terminé
  - Analyse par intelligence artificielle
    - [Backend] Créer un service d’analyse - Terminé
    - [Backend] Ajouter un modèle d’IA pour analyser les messages - À faire
    - [Backend] Stocker les messages jugés problématiques par l’IA - Terminé

* **Compte utilisateur**
  - Gestion des comptes utilisateurs
    - [Frontend] Afficher le formulaire de création d’un compte utilisateur - Terminé
    - [Frontend] Permettre la modification des informations du profil - Terminé
    - [Frontend] Afficher la liste des utilisateurs - Terminé
    - [Backend] Créer un compte utilisateur - Terminé
    - [Backend] Modifier les informations du profil - Terminé
    - [Backend] Récupérer la liste des utilisateurs - Terminé
  - Gestion des rôles
    - [Frontend] Permettre à l’administrateur de choisir le rôle d’un utilisateur - Terminé
    - [Frontend] Adapter l’affichage des fonctionnalités selon le rôle - Terminé
    - [Backend] Attribuer un rôle utilisateur : salarié, manager ou administrateur - Terminé

* **Gestion des équipes**
  - [Frontend] Afficher l’affectation des salariés aux managers - Terminé
  - [Frontend] Permettre à l’administrateur d’affecter un salarié à un manager - Terminé
  - [Frontend] Permettre à l’administrateur de modifier une affectation - Terminé
  - [Backend] Affecter un salarié à un manager - Terminé
  - [Backend] Récupérer les salariés associés à un manager - Terminé
  - [Backend] Modifier l’affectation d’un salarié - Terminé

* **Messages problématiques**
  - Consultation des messages
    - [Frontend] Lister les messages signalés pour un manager - Terminé
    - [Frontend] Afficher le contenu d’un message signalé - Terminé
    - [Frontend] Afficher la raison et le niveau de problématicité détectés - Terminé
    - [Backend] Récupérer les messages signalés pour un manager - Terminé
    - [Backend] Fournir les détails d’un signalement - Terminé
  - Gestion des signalements
    - [Frontend] Permettre au manager de prendre en charge un signalement - Terminé
    - [Frontend] Permettre au manager de clôturer un signalement - Terminé
    - [Backend] Notifier automatiquement le manager concerné - À faire
    - [Backend] Mettre à jour l’état d’un signalement - Terminé

* **Information légale**
  - Information du salarié sur le traitement des messages
    - [Frontend] Afficher une information lors de l’inscription ou de la première connexion - Terminé
    - [Frontend] Présenter les données collectées et analysées - Terminé
    - [Frontend] Expliquer les modalités de signalement des messages - Terminé


## Scénario utilisateur

**En tant que salarié,**
je veux pouvoir envoyer des messages à mes collègues,
afin de pouvoir communiquer efficacement.

**En tant que salarié,**
je veux être informé du fait que mes messages problématiques peuvent être signalés,
afin d’avoir conscience qu’il peut y avoir des conséquences liées à mes messages.

**En tant que manager,**
je veux pouvoir identifier les comportements contraires aux différentes règles,
afin de prendre des mesures pour protéger l’entreprise.

**En tant qu’administrateur,**
je veux que les salariés soient informés que leurs messages peuvent être signalés,
afin d’éviter des amendes de la CNIL.

**En tant qu’administrateur,**
je veux pouvoir créer des comptes pour les salariés et les managers,
afin de pouvoir gérer les communications.

**En tant qu’administrateur,**
je veux pouvoir affecter des salariés à un manager,
afin qu’il puisse gérer les problèmes de son équipe.

### Choix technologie de cryptage

**Le Chiffrement Symétrique de Transport**
Une fois que les clés de session ont été négociées par le protocole d'établissement, le message lui-même est chiffré à l'aide d'algorithmes de chiffrement symétrique.   

Applications d'exemples : Presque toutes les messageries E2EE (Signal, WhatsApp, Telegram pour les "Chats Secrets").

Comment ça fonctionne : L'appareil de l'expéditeur brouille le message en utilisant une clé secrète unique et un algorithme rapide (le plus souvent AES-256 en mode GCM ou ChaCha20-Poly1305). Le destinataire utilise exactement la même clé pour déchiffrer.   

Points positifs :
Extrêmement rapide et économe en batterie pour les smartphones.
Mise en place facile.
Très haut niveau de sécurité mathématique.

Points négatifs :
Ne gère pas à lui seul l'échange de clés : si la clé secrète est interceptée au départ, tout le système s'effondre (d'où l'obligation de l'associer à un protocole d'échange comme X3DH).


### Cryptographie utilisée dans le projet

| Usage | Algorithme |
|---|---|
| Chiffrement des messages | AES-256-GCM (CryptoKit, nonce aléatoire par message) |
| Stockage des clés et du token | Keychain iOS (`AfterFirstUnlockThisDeviceOnly`) |
| Hash des mots de passe | BCrypt |
| Jeton de session | JWT signé en HMAC-SHA (jjwt 0.12.6), clé issue de `JWT_SECRET` |
| Transport | HTTPS / TLS, avec validation standard du certificat |
| Épinglage de certificat | Hash SHA-256 de la clé publique du serveur |
| Échange de clés | X25519 (Diffie-Hellman), Ed25519 (signature), HKDF-SHA256 |

### Échange des clés (X3DH simplifié)

**Objectif** : que deux collègues obtiennent la même clé AES-256 sans que cette clé ne transite jamais, y compris par le serveur, qui ne voit que des clés publiques.

**1. Génération des clés (sur l'appareil de chaque utilisateur)**
- Clé d'identité de signature (Ed25519) : prouve que les clés publiées appartiennent bien à l'utilisateur.
- Clé d'identité d'accord (X25519) : sert aux calculs Diffie-Hellman.
- *Signed prekey* (X25519) : signée avec la clé d'identité de signature.
- Un lot de *one-time prekeys* (X25519, 20 par défaut) : chacune n'est utilisée qu'une seule fois.
- Les clés privées restent sur l'appareil (Keychain).

**2. Publication**
- L'utilisateur envoie au serveur son `KeyBundle` (uniquement des clés publiques, la signature de la signed prekey et les one-time prekeys publiques).

**3. Envoi du premier message (Alice vers Bob)**
1. Alice récupère le `KeyBundle` de Bob auprès du serveur.
2. Elle vérifie la signature de la signed prekey avec la clé d'identité de Bob. Si elle est invalide, l'échange est refusé (protection contre un serveur qui substituerait des clés).
3. Elle génère une clé éphémère (EK) et choisit une one-time prekey (OPK) de Bob si disponible.
4. Elle calcule :
   - DH1 = DH(IK_Alice, SPK_Bob)
   - DH2 = DH(EK_Alice, IK_Bob)
   - DH3 = DH(EK_Alice, SPK_Bob)
   - DH4 = DH(EK_Alice, OPK_Bob) (si une OPK a été utilisée)
5. Elle dérive la clé partagée : `HKDF-SHA256(0xFF*32 || DH1 || DH2 || DH3 || DH4)` → clé AES-256.
6. Elle chiffre le message en AES-GCM avec cette clé et envoie, avec le message, un `InitialMessageHeader` (identité publique d'Alice, EK publique, identifiant de l'OPK utilisée).

**4. Réception (Bob)**
1. Bob lit l'en-tête et refait les mêmes calculs Diffie-Hellman avec ses clés privées (DH(a,B) = DH(b,A)).
2. Il obtient la même clé AES-256 et déchiffre le message.
3. L'OPK utilisée est supprimée : elle ne peut pas être réutilisée.

**5. Vérification des identités**
- `KeyExchange.fingerprint(of:)` calcule une empreinte SHA-256 de l'identité, que deux collègues peuvent comparer par un autre canal pour détecter une attaque de l'homme du milieu.

**Limites connues**
- Pas de *double ratchet* : une même clé sert pour toute la conversation, donc pas de forward secrecy par message.
- Sans comparaison des empreintes, il faut faire confiance au serveur pour distribuer les bons bundles.
- L'analyse par IA côté backend suppose que le serveur puisse lire les messages : elle est incompatible avec un vrai chiffrement de bout en bout, il faudra décider comment le manager accède aux messages signalés (par exemple l'expéditeur envoie aussi le message à analyser chiffré avec une clé du serveur).

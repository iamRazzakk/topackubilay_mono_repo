// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get activityTitle => 'Activité';

  @override
  String get activityFilterAll => 'Tout';

  @override
  String get activityFilterAwaitingPayment => 'En attente de paiement';

  @override
  String get activityFilterInProgress => 'En cours';

  @override
  String get activityFilterCompleted => 'Terminés';

  @override
  String get activityEmptyTitle => 'Aucune mission pour le moment';

  @override
  String get activityEmptyMessage =>
      'Acceptez le devis d\'un prestataire et vos missions apparaîtront ici.';

  @override
  String get activityProvider => 'Prestataire';

  @override
  String get activityPayNow => 'Payer maintenant';

  @override
  String get activityPaymentProcessingMessage =>
      'Paiement reçu. Stripe le confirme ; votre mission sera mise à jour dans un instant.';

  @override
  String get activityPaymentProcessingTitle => 'Traitement en cours';

  @override
  String get activityPaymentPaidMessage =>
      'Paiement reçu. L\'argent est conservé en toute sécurité sous séquestre.';

  @override
  String get activityPaymentPaidTitle => 'Payé';

  @override
  String get activityPaymentCancelled =>
      'Paiement annulé. Vous pourrez payer plus tard depuis Activité.';

  @override
  String get activityPaymentFailedMessage =>
      'Le paiement a échoué. Veuillez réessayer.';

  @override
  String get activityPaymentFailedTitle => 'Échec du paiement';

  @override
  String get activityJobNotFound => 'Cette mission est introuvable.';

  @override
  String get activityValidateDialogTitle => 'Valider et libérer le paiement ?';

  @override
  String get activityValidateDialogMessage =>
      'L\'argent sous séquestre sera versé au prestataire. Cette action est irréversible.';

  @override
  String get activityReleasePayment => 'Libérer le paiement';

  @override
  String get activityWorkValidated =>
      'Travail validé. Le paiement est versé au prestataire.';

  @override
  String get activityRevisionDialogTitle => 'Demander une correction';

  @override
  String get activityRevisionDialogHint => 'Expliquez ce qui reste à faire';

  @override
  String get activitySend => 'Envoyer';

  @override
  String get activityRevisionRequested =>
      'Correction demandée. Le prestataire a été prévenu.';

  @override
  String get activityDisputeDialogTitle => 'Ouvrir un litige';

  @override
  String get activityDisputeDialogHint =>
      'Décrivez le problème (au moins 3 caractères)';

  @override
  String get activityOpenDispute => 'Ouvrir un litige';

  @override
  String get activityDisputeTooShort =>
      'Veuillez décrire le problème en au moins 3 caractères.';

  @override
  String get activityDisputeOpened =>
      'Litige ouvert. Notre équipe va l’examiner et vous contactera.';

  @override
  String get activityCancelDialogTitle => 'Annuler cette mission ?';

  @override
  String get activityCancelDialogMessage =>
      'La mission sera annulée et le prestataire prévenu. Cette action est irréversible.';

  @override
  String get activityCancelJob => 'Annuler la mission';

  @override
  String get activityKeep => 'Conserver';

  @override
  String get activityJobCancelled => 'La mission a été annulée.';

  @override
  String get activityInvoiceOpenFailed => 'Impossible d\'ouvrir la facture.';

  @override
  String get activityReviewThanks => 'Merci pour votre avis !';

  @override
  String get activityTaskEvidenceTitle => 'Preuves du travail';

  @override
  String get activityEvidence => 'Preuves';

  @override
  String get activityNoEvidence => 'Aucune preuve n\'a encore été envoyée.';

  @override
  String get activityWorkSummary => 'Résumé du travail';

  @override
  String get activityNoSummary => 'Aucun résumé fourni.';

  @override
  String get activityNote => 'Remarque';

  @override
  String activitySubmittedAt(String date) {
    return 'Envoyé le $date';
  }

  @override
  String get activityRevisionHistory => 'Historique des corrections';

  @override
  String get activityValidateButton => 'Valider et libérer le paiement';

  @override
  String get activityRequestRevision => 'Demander une correction';

  @override
  String get activityWorkDetailsTitle => 'Détails de la mission';

  @override
  String get activityAmount => 'Montant';

  @override
  String get activitySubtotal => 'Sous-total';

  @override
  String get activityVat => 'TVA';

  @override
  String get activityTotal => 'Total';

  @override
  String get activityEscrowTracker => 'Suivi du séquestre';

  @override
  String activityPayAmount(String amount) {
    return 'Payer $amount';
  }

  @override
  String get activityReviewEvidence => 'Examiner les preuves';

  @override
  String get activityLeaveReview => 'Laisser un avis';

  @override
  String get activityDownloadInvoice => 'Télécharger la facture';

  @override
  String get activityOpenChat => 'Ouvrir la discussion';

  @override
  String get activityCategory => 'Catégorie';

  @override
  String get activityAddress => 'Adresse';

  @override
  String get activityScheduled => 'Prévu le';

  @override
  String get activityCreated => 'Créée le';

  @override
  String get activityCompletedOn => 'Terminée le';

  @override
  String activityStepOf(int step, int total, String label) {
    return 'Étape $step sur $total · $label';
  }

  @override
  String get activityStatusAwaitingPayment => 'En attente de paiement';

  @override
  String get activityStatusEscrowFunded => 'Séquestre alimenté';

  @override
  String get activityStatusAssigned => 'Attribuée';

  @override
  String get activityStatusInProgress => 'En cours';

  @override
  String get activityStatusEvidenceSubmitted => 'Preuves envoyées';

  @override
  String get activityStatusCompleted => 'Terminée';

  @override
  String get activityStatusPaidOut => 'Versée';

  @override
  String get activityStatusDisputed => 'En litige';

  @override
  String get activityStatusRefunded => 'Remboursée';

  @override
  String get activityStatusCancelled => 'Annulée';

  @override
  String get activityRateTitle => 'Évaluez le travail';

  @override
  String get activityChooseRating => 'Choisissez une note';

  @override
  String get activityReviewHint => 'Partagez votre expérience (facultatif)';

  @override
  String get activitySubmit => 'Envoyer';

  @override
  String get agendaTitlePlanner => 'Planning';

  @override
  String get agendaTitleAssigned => 'Interventions assignées';

  @override
  String get agendaSegmentUpcoming => 'À venir';

  @override
  String get agendaSegmentInProgress => 'En cours';

  @override
  String get agendaSegmentReview => 'En vérification';

  @override
  String get agendaSegmentDone => 'Terminées';

  @override
  String get agendaEmptyUpcoming => 'Aucune mission à venir';

  @override
  String get agendaEmptyInProgress => 'Aucune mission en cours';

  @override
  String get agendaEmptyReview => 'Aucune mission en vérification';

  @override
  String get agendaEmptyDone => 'Aucune mission terminée';

  @override
  String get agendaEmptyMessage =>
      'Les missions apparaîtront ici lorsqu’elles atteindront cette étape.';

  @override
  String get agendaStartJob => 'Démarrer la mission';

  @override
  String agendaStartJobMessage(String title) {
    return 'Démarrer « $title » maintenant ? Le client sera informé que les travaux ont commencé.';
  }

  @override
  String get agendaStart => 'Démarrer';

  @override
  String get agendaJobStarted => 'Mission démarrée';

  @override
  String get agendaMap => 'Carte';

  @override
  String get agendaChat => 'Discussion';

  @override
  String get agendaSubmitEvidence => 'Envoyer les preuves';

  @override
  String get agendaJobNotFound => 'Cette mission est introuvable.';

  @override
  String agendaMaxPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vous pouvez ajouter jusqu’à $count photos.',
      one: 'Vous pouvez ajouter jusqu’à $count photo.',
    );
    return '$_temp0';
  }

  @override
  String get agendaWaitUploads =>
      'Veuillez patienter jusqu’à ce que toutes les photos soient envoyées.';

  @override
  String get agendaUploadsFailed =>
      'Certaines photos n’ont pas pu être envoyées. Touchez-les pour réessayer ou supprimez-les.';

  @override
  String get agendaEvidenceSubmitted =>
      'Preuves envoyées. Le client va vérifier votre travail.';

  @override
  String get agendaEvidenceTitle => 'Preuves d’intervention';

  @override
  String get agendaEvidenceLocked =>
      'Les preuves ne peuvent être envoyées que pendant que la mission est en cours.';

  @override
  String get agendaRevisionRequests => 'Demandes de correction';

  @override
  String get agendaSubmittedReport => 'Rapport envoyé';

  @override
  String get agendaSummary => 'Résumé';

  @override
  String get agendaNote => 'Remarque';

  @override
  String get agendaFormTitle => 'Terminer et envoyer les preuves';

  @override
  String get agendaSummaryHint => 'Qu’avez-vous fait ?';

  @override
  String get agendaNoteOptional => 'Remarque (facultatif)';

  @override
  String get agendaNoteHint => 'Ce que le client doit savoir';

  @override
  String get agendaPhotos => 'Photos';

  @override
  String agendaUploadingProgress(int uploading, int total) {
    return 'Envoi de $uploading sur $total…';
  }

  @override
  String get agendaSaveReport => 'Enregistrer le rapport';

  @override
  String get agendaAddPhoto => 'Ajouter';

  @override
  String get agendaTakePhoto => 'Prendre une photo';

  @override
  String get agendaChooseGallery => 'Choisir dans la galerie';

  @override
  String get artisanTitle => 'Artisans';

  @override
  String get artisanFilterAll => 'Tous';

  @override
  String get artisanFilterTechnicians => 'Techniciens';

  @override
  String get artisanFilterCompanies => 'Entreprises';

  @override
  String get artisanEmptyTitle => 'Aucun artisan trouvé';

  @override
  String get artisanEmptyMessage =>
      'Aucun technicien ni aucune entreprise n\'est encore disponible ici.';

  @override
  String get artisanChat => 'Discuter';

  @override
  String artisanJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count missions',
      one: '1 mission',
    );
    return '$_temp0';
  }

  @override
  String artisanCategoryCompany(String category) {
    return '$category · Entreprise';
  }

  @override
  String artisanPriceFrom(String price) {
    return 'À partir de $price';
  }

  @override
  String get artisanCompany => 'Entreprise';

  @override
  String get artisanTechnician => 'Technicien';

  @override
  String get artisanChatRequestQuote => 'Discuter et demander un devis';

  @override
  String get artisanNoProjects => 'Aucun projet pour l\'instant';

  @override
  String get artisanNoReviews => 'Aucun avis pour l\'instant';

  @override
  String get artisanHoursAlways => 'Toujours';

  @override
  String get artisanInQueue => 'En attente';

  @override
  String get artisanProjectsDone => 'Projets réalisés';

  @override
  String get artisanOpenHours => 'Horaires';

  @override
  String get artisanPriceFromLabel => 'Prix à partir de';

  @override
  String get artisanDispatchZone => 'Zone d\'intervention';

  @override
  String get artisanDistance => 'Distance';

  @override
  String get artisanPhone => 'Téléphone';

  @override
  String get artisanEmail => 'E-mail';

  @override
  String get artisanTabServices => 'Services';

  @override
  String get artisanTabOldProjects => 'Anciens projets';

  @override
  String get artisanTabReviews => 'Avis';

  @override
  String get artisanNoServices => 'Aucun service indiqué';

  @override
  String get artisanEmergency => 'Urgence';

  @override
  String get artisanRegular => 'Standard';

  @override
  String get artisanFromLower => 'à partir de';

  @override
  String artisanCompletedOn(String date) {
    return 'Terminé le $date';
  }

  @override
  String get artisanViewDetails => 'Voir les détails';

  @override
  String get artisanProjectDetails => 'Détails du projet';

  @override
  String get artisanProjectNotFound => 'Projet introuvable';

  @override
  String get artisanProjectUnavailable => 'Ce projet n\'est plus disponible.';

  @override
  String get artisanStart => 'Début';

  @override
  String get artisanEnd => 'Fin';

  @override
  String get artisanCustomerReview => 'Avis du client';

  @override
  String get artisanStatusCompleted => 'Terminé';

  @override
  String get artisanStatusPaidOut => 'Versé';

  @override
  String get artisanProfileUnavailable => 'Ce profil n\'est pas disponible.';

  @override
  String get artisanClose => 'Fermer';

  @override
  String get authChooseRoleTitle => 'Choisissez votre rôle';

  @override
  String get authChooseRoleSubtitle => 'Comment utiliserez-vous Belwork ?';

  @override
  String get authRoleCustomer => 'Client';

  @override
  String get authRoleCustomerSubtitle => 'Trouvez des artisans de confiance';

  @override
  String get authRoleTechnician => 'Technicien';

  @override
  String get authRoleTechnicianSubtitle =>
      'Trouvez des missions près de chez vous';

  @override
  String get authForgotPasswordTitle => 'Mot de passe oublié ?';

  @override
  String get authForgotPasswordSubtitle =>
      'Saisissez votre e-mail et nous vous enverrons un code à 6 chiffres.';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authSendCode => 'Envoyer le code';

  @override
  String get authLoginTitle => 'Bon retour';

  @override
  String get authLoginSubtitle => 'Connectez-vous pour continuer';

  @override
  String get authPassword => 'Mot de passe';

  @override
  String get authRememberMe => 'Se souvenir de moi';

  @override
  String get authSignIn => 'Se connecter';

  @override
  String get authNoAccount => 'Vous n\'avez pas de compte ?';

  @override
  String get authSignUp => 'S\'inscrire';

  @override
  String get authPrivacyPolicies => 'Confidentialité et conditions';

  @override
  String get authResetPasswordTitle => 'Réinitialiser le mot de passe';

  @override
  String authResetPasswordSubtitle(String email) {
    return 'Saisissez le code envoyé à $email et choisissez un nouveau mot de passe.';
  }

  @override
  String get authVerificationCode => 'Code de vérification';

  @override
  String get authNewPassword => 'Nouveau mot de passe';

  @override
  String get authConfirmNewPassword => 'Confirmez le nouveau mot de passe';

  @override
  String authResendCodeIn(int seconds) {
    return 'Renvoyer le code dans $seconds s';
  }

  @override
  String get authResendCode => 'Renvoyer le code';

  @override
  String get authApplicationRejected => 'Candidature refusée';

  @override
  String get authAccountUnderReview => 'Compte en cours de vérification';

  @override
  String get authApplicationNotApproved =>
      'Votre candidature de technicien n\'a pas été approuvée.';

  @override
  String authUnderReviewMessage(String name) {
    return 'Merci pour votre inscription, $name ! Notre équipe vérifie votre numéro de TVA et votre document BCE. Vous pourrez utiliser Belwork dès que votre compte sera approuvé.';
  }

  @override
  String authRejectionReason(String reason) {
    return 'Motif : $reason';
  }

  @override
  String get authCheckStatus => 'Vérifier le statut';

  @override
  String get authLogOut => 'Se déconnecter';

  @override
  String get authRegisterTitle => 'Créer un compte';

  @override
  String get authRegisterTechnicianSubtitle =>
      'Compte technicien — vérifié par notre équipe avant l\'activation';

  @override
  String get authRegisterCustomerSubtitle => 'Compte client';

  @override
  String get authCorporateEmail => 'E-mail professionnel';

  @override
  String get authFullName => 'Nom complet';

  @override
  String get authFullNameHint => 'Marie Dupont';

  @override
  String get authCorporateVat => 'Numéro de TVA de l\'entreprise';

  @override
  String get authCbeRequirement => 'Exigence de sécurité BCE';

  @override
  String get authCbeUpload =>
      'Importer le document BCE (PDF ou image, max. 10 Mo)';

  @override
  String get authCbeRequired => 'Le document BCE est obligatoire';

  @override
  String get authPasswordHint => 'Au moins 8 caractères';

  @override
  String get authConfirmPassword => 'Confirmez le mot de passe';

  @override
  String get authConfirmPasswordHint => 'Répétez votre mot de passe';

  @override
  String get authCreateAccountButton => 'Créer un compte';

  @override
  String get authHaveAccount => 'Vous avez déjà un compte ?';

  @override
  String get authCodeResent =>
      'Un nouveau code a été envoyé à votre adresse e-mail.';

  @override
  String get authPasswordUpdated =>
      'Mot de passe mis à jour. Connectez-vous avec votre nouveau mot de passe.';

  @override
  String get authAccountApproved => 'Votre compte est approuvé. Bienvenue !';

  @override
  String get authApplicationRejectedInfo => 'Votre candidature a été refusée.';

  @override
  String get authStillUnderReview =>
      'Votre compte est toujours en cours de vérification.';

  @override
  String get authFileReadError =>
      'Impossible de lire ce fichier. Essayez-en un autre.';

  @override
  String get authFileTooLarge => 'Le fichier est trop volumineux (max. 10 Mo).';

  @override
  String authCbeUploadFailed(String error) {
    return 'Compte créé, mais le document BCE n\'a pas pu être importé : $error';
  }

  @override
  String get chatMessagesTitle => 'Messages';

  @override
  String get chatListEmptyTitle => 'Aucune conversation pour l\'instant';

  @override
  String get chatListEmptyMessage =>
      'Vos conversations avec les clients et les techniciens apparaîtront ici.';

  @override
  String get chatTyping => 'écrit…';

  @override
  String get chatConversationFallback => 'Conversation';

  @override
  String get chatNoMessagesYet => 'Aucun message pour l\'instant';

  @override
  String get chatEmptyMessage => 'Dites bonjour pour lancer la conversation.';

  @override
  String get chatAttachment => 'Pièce jointe';

  @override
  String get chatPhoto => 'Photo';

  @override
  String chatPreviewQuotation(String title) {
    return 'Devis : $title';
  }

  @override
  String get chatPhotoLibrary => 'Photothèque';

  @override
  String get chatTakePhoto => 'Prendre une photo';

  @override
  String get chatAttachPhoto => 'Joindre une photo';

  @override
  String get chatSendQuotation => 'Envoyer un devis';

  @override
  String get chatMessageHint => 'Écrivez un message…';

  @override
  String get chatFileCannotOpen => 'Impossible d\'ouvrir ce fichier.';

  @override
  String get chatPaymentConfirming =>
      'Paiement reçu. Stripe le confirme ; votre mission sera mise à jour dans un instant.';

  @override
  String get chatPaymentBooked => 'Paiement reçu. Votre mission est réservée.';

  @override
  String get chatQuotationAcceptedPayLater =>
      'Devis accepté. Vous pouvez finaliser le paiement depuis votre activité.';

  @override
  String get chatPaymentFailed =>
      'Échec du paiement. Réessayez depuis votre activité.';

  @override
  String get chatDeclineTitle => 'Refuser le devis ?';

  @override
  String chatDeclineMessage(String title) {
    return 'Le technicien sera informé que vous avez refusé « $title ».';
  }

  @override
  String get chatDecline => 'Refuser';

  @override
  String get chatQuotationDeclined => 'Devis refusé.';

  @override
  String get chatWithdrawTitle => 'Retirer le devis ?';

  @override
  String chatWithdrawMessage(String title) {
    return 'Le client ne pourra plus accepter « $title ».';
  }

  @override
  String get chatWithdraw => 'Retirer';

  @override
  String get chatQuotationWithdrawn => 'Devis retiré.';

  @override
  String get chatQuotationSent => 'Devis envoyé.';

  @override
  String get chatTitleRequired => 'Le titre est obligatoire';

  @override
  String get chatHoursRequired => 'Les heures de travail sont obligatoires';

  @override
  String get chatHoursMin =>
      'Les heures de travail doivent être d\'au moins 0,25';

  @override
  String get chatRateRequired => 'Le taux horaire est obligatoire';

  @override
  String get chatRateMin => 'Le taux horaire doit être d\'au moins 0';

  @override
  String get chatAmountMin => 'Le montant doit être d\'au moins 0';

  @override
  String get chatEnterNumber => 'Saisissez un nombre';

  @override
  String chatLabourLine(String hours, String rate) {
    return 'Main-d\'œuvre ($hours h × $rate)';
  }

  @override
  String get chatLabour => 'Main-d\'œuvre';

  @override
  String get chatParts => 'Pièces';

  @override
  String get chatMaterial => 'Matériel';

  @override
  String get chatSubtotal => 'Sous-total';

  @override
  String chatVatRate(String rate) {
    return 'TVA $rate %';
  }

  @override
  String get chatVat => 'TVA';

  @override
  String chatPercent(int rate) {
    return '$rate %';
  }

  @override
  String get chatTotal => 'Total';

  @override
  String get chatAcceptAndPay => 'Accepter et payer';

  @override
  String get chatStatusSent => 'En attente de décision';

  @override
  String get chatStatusAccepted => 'Accepté';

  @override
  String get chatStatusDeclined => 'Refusé';

  @override
  String get chatStatusWithdrawn => 'Retiré';

  @override
  String get chatQuoteTitleLabel => 'Titre';

  @override
  String get chatQuoteTitleHint => 'ex. Réparation de chaudière';

  @override
  String get chatQuoteDescriptionLabel => 'Description (facultatif)';

  @override
  String get chatQuoteDescriptionHint => 'Ce que comprend l\'intervention';

  @override
  String get chatQuoteHoursLabel => 'Heures de travail';

  @override
  String get chatQuoteRateLabel => 'Taux horaire (€)';

  @override
  String get chatQuotePartsLabel => 'Pièces (€)';

  @override
  String get chatQuoteMaterialLabel => 'Matériel (€)';

  @override
  String get chatQuoteFinalTotalNote =>
      'Le total final est calculé par Belwork à l\'envoi du devis.';

  @override
  String get chatCloseImage => 'Fermer';

  @override
  String get commonContinue => 'Continuer';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDismiss => 'Fermer';

  @override
  String get languageTitle => 'Choisissez votre langue';

  @override
  String get languageSubtitle =>
      'Vous pourrez la modifier plus tard dans votre profil.';

  @override
  String get languageMenu => 'Langue';

  @override
  String get languageSaved => 'Langue mise à jour';

  @override
  String get coreAppTagline => 'Relier les compétences, bâtir la confiance';

  @override
  String get coreGenericError =>
      'Une erreur s\'est produite. Veuillez réessayer.';

  @override
  String get coreNoInternet =>
      'Pas de connexion Internet. Vérifiez votre réseau et réessayez.';

  @override
  String get coreSessionExpired =>
      'Votre session a expiré. Veuillez vous reconnecter.';

  @override
  String get coreRetry => 'Réessayer';

  @override
  String get coreGoHome => 'Retour à l\'accueil';

  @override
  String get coreSubmit => 'Envoyer';

  @override
  String get coreSeeAll => 'Tout voir';

  @override
  String get coreConfirm => 'Confirmer';

  @override
  String get coreAppealFalseReview => 'Faux avis';

  @override
  String get coreAppealAbuse => 'Abus';

  @override
  String get coreAppealOffTopic => 'Hors sujet';

  @override
  String get coreAppealMisleading => 'Trompeur';

  @override
  String get coreAppealPolicyViolation => 'Violation des règles';

  @override
  String get coreAppealSpam => 'Spam';

  @override
  String get coreAppealMistake => 'Erreur';

  @override
  String get coreAppealOther => 'Autre';

  @override
  String get coreNoConnectionTitle => 'Pas de connexion';

  @override
  String get coreErrorNoInternetTitle => 'Pas de connexion Internet';

  @override
  String get coreErrorTitle => 'Une erreur s\'est produite';

  @override
  String get coreEmptyTitle => 'Rien pour le moment';

  @override
  String get coreFieldRequired => 'Ce champ est obligatoire';

  @override
  String coreValidationLabelRequired(String label) {
    return '$label : champ obligatoire';
  }

  @override
  String get coreValidationEmailRequired => 'L\'adresse e-mail est obligatoire';

  @override
  String get coreValidationEmailInvalid =>
      'Saisissez une adresse e-mail valide';

  @override
  String get coreValidationPasswordRequired =>
      'Le mot de passe est obligatoire';

  @override
  String coreValidationMinChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Utilisez au moins $count caractères',
      one: 'Utilisez au moins $count caractère',
    );
    return '$_temp0';
  }

  @override
  String coreValidationMaxChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Utilisez au plus $count caractères',
      one: 'Utilisez au plus $count caractère',
    );
    return '$_temp0';
  }

  @override
  String get coreValidationConfirmPassword => 'Confirmez votre mot de passe';

  @override
  String get coreValidationPasswordsMismatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get coreValidationFullNameRequired => 'Le nom complet est obligatoire';

  @override
  String get coreValidationFullNameShort => 'Saisissez votre nom complet';

  @override
  String get coreValidationVatRequired =>
      'Le numéro de TVA de l\'entreprise est obligatoire';

  @override
  String get coreValidationVatInvalid =>
      'Saisissez un numéro de TVA valide, p. ex. BE0123456789';

  @override
  String get coreValidationPhoneRequired =>
      'Le numéro de téléphone est obligatoire';

  @override
  String get coreValidationPhoneInvalid =>
      'Saisissez un numéro de téléphone valide';

  @override
  String get coreValidationValue => 'Valeur';

  @override
  String get coreValidationNumberInvalid => 'Saisissez un nombre';

  @override
  String coreValidationMin(String label, String min) {
    return '$label : minimum $min';
  }

  @override
  String coreValidationMax(String label, String max) {
    return '$label : maximum $max';
  }

  @override
  String get coreValidationOtp => 'Saisissez le code à 6 chiffres';

  @override
  String get corePaymentsNotConfigured =>
      'Les paiements ne sont pas encore configurés. Veuillez réessayer plus tard.';

  @override
  String get corePaymentFailed => 'Le paiement a échoué.';

  @override
  String get corePaymentFailedRetry =>
      'Le paiement a échoué. Veuillez réessayer.';

  @override
  String get corePaymentNotStarted =>
      'Le paiement n\'a pas pu démarrer. Réessayez depuis la mission.';

  @override
  String get corePhotoCameraDenied =>
      'Autorisez l\'accès à l\'appareil photo dans les réglages de votre téléphone pour ajouter des photos.';

  @override
  String get corePhotoGalleryDenied =>
      'Autorisez l\'accès aux photos dans les réglages de votre téléphone pour ajouter des photos.';

  @override
  String get corePhotoCameraFailed => 'Impossible d\'ouvrir l\'appareil photo.';

  @override
  String get corePhotoGalleryFailed => 'Impossible d\'ouvrir la galerie.';

  @override
  String get coreLinkPhoneFailed =>
      'Impossible d\'ouvrir l\'application Téléphone.';

  @override
  String get coreLinkFailed => 'Impossible d\'ouvrir le lien.';

  @override
  String coreHourly(String amount) {
    return '$amount/h';
  }

  @override
  String get coreYesterday => 'Hier';

  @override
  String get coreJustNow => 'À l\'instant';

  @override
  String coreMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count min',
    );
    return '$_temp0';
  }

  @override
  String coreHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count h',
    );
    return '$_temp0';
  }

  @override
  String coreDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count jours',
      one: 'il y a $count jour',
    );
    return '$_temp0';
  }

  @override
  String get customerProfileTitle => 'Profil du client';

  @override
  String get customerProfileFallbackName => 'Client';

  @override
  String get customerProfileReviewsHeading => 'Avis sur ce client';

  @override
  String get customerProfileEmptyTitle => 'Aucun avis pour le moment';

  @override
  String get customerProfileEmptyMessage =>
      'Les autres prestataires n\'ont pas encore évalué ce client.';

  @override
  String get customerProfileChatQuote => 'Discuter et envoyer un devis';

  @override
  String get customerProfileNoRatings => 'Aucune note';

  @override
  String get errorNoInternetTitle => 'Pas de connexion Internet';

  @override
  String get errorNoInternetMessage =>
      'Pas de connexion Internet. Vérifiez votre réseau et réessayez.';

  @override
  String get errorRetry => 'Réessayer';

  @override
  String get errorGoHome => 'Aller à l\'accueil';

  @override
  String get errorNoDataTitle => 'Oups !';

  @override
  String get errorNoDataMessage => 'Aucune donnée pour le moment.';

  @override
  String get errorNotFoundTitle => 'Page introuvable';

  @override
  String get errorNotFoundMessage =>
      'La page que vous recherchez a été déplacée ou n\'existe plus.';

  @override
  String get homeAllServices => 'Tous les services';

  @override
  String get homeSearchServices => 'Rechercher un service';

  @override
  String get homeNoServices => 'Aucun service pour le moment';

  @override
  String get homeNoMatchingServices => 'Aucun service correspondant';

  @override
  String get homeTryAnotherSearch => 'Essayez un autre terme de recherche.';

  @override
  String get homeEmptyMessage =>
      'Les catégories et les artisans apparaîtront ici.';

  @override
  String get homeGoodMorning => 'Bonjour';

  @override
  String get homeGoodAfternoon => 'Bon après-midi';

  @override
  String get homeGoodEvening => 'Bonsoir';

  @override
  String get homeWelcome => 'Bienvenue';

  @override
  String homeHiName(String name) {
    return 'Bonjour $name';
  }

  @override
  String get homeNotifications => 'Notifications';

  @override
  String get homeServiceCategories => 'Catégories de services';

  @override
  String get homeSeeAll => 'Tout voir';

  @override
  String get homeRecommendedArtisans => 'Artisans recommandés';

  @override
  String get homeViewAll => 'Voir tout';

  @override
  String get homeInquireQuote => 'Demander un devis';

  @override
  String get homeService247 => 'SERVICE 24H/24, 7J/7';

  @override
  String get homeUrgentHelp => 'Besoin d\'aide urgente ?';

  @override
  String get homeSosMessage =>
      'Envoyez une demande SOS et les artisans à proximité vous répondront.';

  @override
  String get homeRequestDispatch => 'Demander une intervention';

  @override
  String homeRatesFrom(String rate) {
    return 'À partir de $rate';
  }

  @override
  String get mainNavHome => 'Accueil';

  @override
  String get mainNavManage => 'Gérer';

  @override
  String get mainNavPlanner => 'Planning';

  @override
  String get mainNavAgenda => 'Agenda';

  @override
  String get mainNavActivity => 'Activité';

  @override
  String get mainNavChat => 'Messages';

  @override
  String get mainNavProfile => 'Profil';

  @override
  String get manageTitle => 'Gérer';

  @override
  String get manageHoursTitle => 'Horaires de travail';

  @override
  String get manageHoursSubtitle => 'Quand les clients peuvent vous réserver';

  @override
  String get manageOpens => 'Ouverture';

  @override
  String get manageCloses => 'Fermeture';

  @override
  String get manageSaveHours => 'Enregistrer les horaires';

  @override
  String get manageZoneTitle => 'Zone d’intervention';

  @override
  String get manageZoneSubtitle =>
      'Jusqu’où vous vous déplacez pour les missions';

  @override
  String manageDistanceKm(int km) {
    return '$km km';
  }

  @override
  String get manageSaveZone => 'Enregistrer la zone';

  @override
  String get manageRouteTitle => 'Opportunités sur trajet';

  @override
  String get manageRouteSubtitle =>
      'Recevez des offres de missions sur votre trajet';

  @override
  String get manageRouteEnable => 'Activer les opportunités sur trajet';

  @override
  String get manageCategoriesTitle => 'Catégories';

  @override
  String get manageCategoriesSubtitle => 'Vos corps de métier';

  @override
  String get manageNoCategories => 'Aucune catégorie disponible.';

  @override
  String get manageSaveCategories => 'Enregistrer les catégories';

  @override
  String get manageServicesTitle => 'Services';

  @override
  String get manageServicesSubtitle =>
      'Les prestations tarifées que vous proposez';

  @override
  String get manageNoServices =>
      'Aucun service pour l’instant. Ajoutez votre premier service.';

  @override
  String get manageAddService => 'Ajouter un service';

  @override
  String get manageEditService => 'Modifier le service';

  @override
  String get manageLevelRegular => 'Standard';

  @override
  String get manageLevelEmergency => 'Urgence';

  @override
  String get manageEdit => 'Modifier';

  @override
  String get manageDelete => 'Supprimer';

  @override
  String get manageDeleteServiceTitle => 'Supprimer le service';

  @override
  String manageDeleteServiceMessage(String name) {
    return 'Retirer « $name » de vos services ?';
  }

  @override
  String get manageVerificationTitle => 'Vérification';

  @override
  String get manageVerificationSubtitle => 'TVA et inscription BCE';

  @override
  String get manageVatLabel => 'N° de TVA de l’entreprise';

  @override
  String get manageSaveVat => 'Enregistrer la TVA';

  @override
  String get manageCbeDocument => 'Document BCE';

  @override
  String get manageNoDocument => 'Aucun document envoyé';

  @override
  String get manageUploadNew => 'Envoyer un nouveau';

  @override
  String get manageStatusVerified => 'Vérifié';

  @override
  String get manageStatusBlocked => 'Bloqué';

  @override
  String get manageStatusRejected => 'Refusé';

  @override
  String get manageStatusPending => 'En attente';

  @override
  String get manageHoursInvalid =>
      'L’heure de fermeture doit être après l’heure d’ouverture.';

  @override
  String get manageHoursSaved => 'Horaires enregistrés';

  @override
  String get manageZoneSaved => 'Zone d’intervention enregistrée';

  @override
  String get manageRouteSaved => 'Opportunités sur trajet enregistrées';

  @override
  String get manageSelectCategory => 'Sélectionnez au moins une catégorie.';

  @override
  String get manageCategoriesSaved => 'Catégories enregistrées';

  @override
  String get manageServiceAdded => 'Service ajouté';

  @override
  String get manageServiceUpdated => 'Service mis à jour';

  @override
  String get manageServiceRemoved => 'Service supprimé';

  @override
  String get manageVatRequired =>
      'Le n° de TVA de l’entreprise est obligatoire.';

  @override
  String get manageVatSaved => 'N° de TVA enregistré';

  @override
  String get manageFilePickerError =>
      'Impossible d’ouvrir le sélecteur de fichiers.';

  @override
  String get manageCbeUploaded => 'Document BCE envoyé';

  @override
  String get manageFileReadError =>
      'Impossible de lire le fichier sélectionné.';

  @override
  String get manageServiceName => 'Nom du service';

  @override
  String get manageServiceNameHint => 'ex. Entretien de chaudière';

  @override
  String get managePriceLabel => 'Prix (€)';

  @override
  String get managePrice => 'Prix';

  @override
  String get manageLevel => 'Niveau';

  @override
  String get manageSaveChanges => 'Enregistrer les modifications';

  @override
  String get modelsRoleCustomer => 'Client';

  @override
  String get modelsRoleTechnician => 'Technicien';

  @override
  String get modelsRoleEmployee => 'Employé';

  @override
  String get modelsRoleCompanyAdmin => 'Administrateur d\'entreprise';

  @override
  String get modelsRoleAdmin => 'Administrateur';

  @override
  String get modelsJobAwaitingPayment => 'En attente de paiement';

  @override
  String get modelsJobEscrowFunded => 'Séquestre financé';

  @override
  String get modelsJobAssigned => 'Assignée';

  @override
  String get modelsJobInProgress => 'En cours';

  @override
  String get modelsJobEvidenceSubmitted => 'Preuves envoyées';

  @override
  String get modelsJobCompleted => 'Terminée';

  @override
  String get modelsJobPaidOut => 'Payée';

  @override
  String get modelsJobDisputed => 'En litige';

  @override
  String get modelsJobRefunded => 'Remboursée';

  @override
  String get modelsJobCancelled => 'Annulée';

  @override
  String get modelsQuotationAwaitingDecision => 'En attente de décision';

  @override
  String get modelsQuotationAccepted => 'Accepté';

  @override
  String get modelsQuotationDeclined => 'Refusé';

  @override
  String get modelsQuotationWithdrawn => 'Retiré';

  @override
  String get modelsAppealUnderReview => 'En cours d\'examen';

  @override
  String get modelsAppealReviewRemoved => 'Avis supprimé';

  @override
  String get modelsAppealDismissed => 'Rejeté';

  @override
  String get modelsAssetDispatch => 'Intervention';

  @override
  String get modelsAssetAnnualRecurring => 'Récurrent annuel';

  @override
  String get modelsPeriodMonth => 'mois';

  @override
  String modelsPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois',
    );
    return '$_temp0';
  }

  @override
  String get modelsArtisanCompany => 'Entreprise';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsMarkAllRead => 'Tout marquer comme lu';

  @override
  String get notificationsEmptyTitle => 'Aucune notification';

  @override
  String get notificationsEmptyMessage =>
      'Les mises à jour de vos missions et messages apparaîtront ici.';

  @override
  String get notificationsDelete => 'Supprimer';

  @override
  String get opportunitiesHello => 'Bonjour';

  @override
  String opportunitiesHelloName(String name) {
    return 'Bonjour, $name';
  }

  @override
  String get opportunitiesSubtitle => 'Opportunités sur mon trajet';

  @override
  String get opportunitiesNotifications => 'Notifications';

  @override
  String get opportunitiesFilterAll => 'Tout';

  @override
  String get opportunitiesAnnualRecurring => 'Récurrent annuel';

  @override
  String get opportunitiesDispatch => 'Intervention';

  @override
  String get opportunitiesEmptyTitle => 'Aucune opportunité pour le moment';

  @override
  String get opportunitiesEmptyMessage =>
      'Les nouvelles demandes proches de votre trajet apparaîtront ici.';

  @override
  String get opportunitiesUrgencyLow => 'Faible';

  @override
  String get opportunitiesUrgencyMedium => 'Moyenne';

  @override
  String get opportunitiesUrgencyHigh => 'Élevée';

  @override
  String get plannerTitle => 'Planificateur';

  @override
  String get plannerAddAsset => 'Ajouter un équipement';

  @override
  String get plannerEditAsset => 'Modifier l\'équipement';

  @override
  String get plannerEmptyTitle => 'Aucun équipement pour l\'instant';

  @override
  String get plannerEmptyMessage =>
      'Ajoutez votre chaudière, votre toiture ou tout autre équipement pour planifier des inspections et recevoir des devis.';

  @override
  String get plannerUncategorised => 'Sans catégorie';

  @override
  String get plannerUrgency => 'Urgence';

  @override
  String get plannerUrgencyHigh => 'Élevée';

  @override
  String get plannerUrgencyMedium => 'Moyenne';

  @override
  String get plannerUrgencyLow => 'Faible';

  @override
  String get plannerUrgencyHighTag => 'Urgence élevée';

  @override
  String get plannerUrgencyMediumTag => 'Urgence moyenne';

  @override
  String get plannerUrgencyLowTag => 'Urgence faible';

  @override
  String get plannerKindAnnualRecurring => 'Annuel récurrent';

  @override
  String get plannerKindAnnual => 'Annuel';

  @override
  String get plannerKindDispatch => 'Intervention';

  @override
  String plannerOffersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devis',
      one: '1 devis',
    );
    return '$_temp0';
  }

  @override
  String get plannerAssetName => 'Nom de l\'équipement';

  @override
  String get plannerAssetNameRequired =>
      'Le nom de l\'équipement est obligatoire';

  @override
  String get plannerAssetNameHint =>
      'ex. Chaudière gaz, Toiture, Pompe à chaleur';

  @override
  String get plannerType => 'Type';

  @override
  String get plannerAnnualHelp =>
      'Inspection annuelle : nous vous prévenons, vous et les prestataires, avant la date.';

  @override
  String get plannerDispatchHelp =>
      'Demande ponctuelle : les prestataires proches de chez vous sont avertis dès maintenant.';

  @override
  String get plannerMonth => 'Mois';

  @override
  String get plannerDay => 'Jour';

  @override
  String get plannerChooseMonth => 'Choisissez un mois';

  @override
  String get plannerChooseDay => 'Choisissez un jour';

  @override
  String get plannerCategory => 'Catégorie';

  @override
  String get plannerChooseCategory => 'Choisissez une catégorie';

  @override
  String get plannerCategoriesError => 'Impossible de charger les catégories.';

  @override
  String get plannerRetry => 'Réessayer';

  @override
  String get plannerDescription => 'Description';

  @override
  String get plannerDescriptionHint =>
      'Marque, modèle, âge, travaux à réaliser...';

  @override
  String get plannerAddress => 'Adresse';

  @override
  String get plannerAddressHint => 'Rue, numéro, code postal, ville';

  @override
  String get plannerPhotos => 'Photos';

  @override
  String get plannerAddPhoto => 'Ajouter';

  @override
  String get plannerSaveChanges => 'Enregistrer';

  @override
  String plannerMaxPhotos(int max) {
    return 'Vous pouvez ajouter jusqu\'à $max photos.';
  }

  @override
  String get plannerAssetUpdated => 'Équipement mis à jour.';

  @override
  String get plannerAssetAdded =>
      'Équipement ajouté. Les prestataires proches de chez vous peuvent maintenant envoyer des devis.';

  @override
  String get plannerPaymentConfirming =>
      'Paiement reçu. Stripe le confirme ; votre mission sera mise à jour dans un instant.';

  @override
  String get plannerPaidMessage =>
      'Devis accepté et payé. L\'argent est conservé sous séquestre jusqu\'à ce que vous validiez les travaux.';

  @override
  String get plannerPaidTitle => 'Payé';

  @override
  String get plannerPaymentCancelled =>
      'Devis accepté. Le paiement a été annulé ; vous pourrez payer plus tard depuis Activité.';

  @override
  String get plannerPaymentFailedMessage =>
      'Échec du paiement. Vous pouvez réessayer depuis Activité.';

  @override
  String get plannerPaymentFailedTitle => 'Échec du paiement';

  @override
  String get plannerNoConversation =>
      'Aucune conversation n\'est liée à ce devis.';

  @override
  String get plannerDeleteTitle => 'Supprimer l\'équipement ?';

  @override
  String plannerDeleteMessage(String name) {
    return '« $name » et ses demandes en cours seront supprimés.';
  }

  @override
  String get plannerDelete => 'Supprimer';

  @override
  String get plannerAssetDeleted => 'Équipement supprimé.';

  @override
  String get plannerEdit => 'Modifier';

  @override
  String get plannerTargetDate => 'Date prévue';

  @override
  String get plannerEveryYearOn => 'Chaque année le';

  @override
  String get plannerStatus => 'Statut';

  @override
  String get plannerStatusOpen => 'Ouvert';

  @override
  String get plannerStatusInProgress => 'En cours';

  @override
  String get plannerStatusClosed => 'Clôturé';

  @override
  String get plannerOffers => 'Devis';

  @override
  String get plannerNoOffers =>
      'Aucun devis pour l\'instant. Les prestataires proches vous enverront bientôt un devis.';

  @override
  String plannerLabour(String hours, String rate) {
    return 'Main-d\'œuvre ($hours h × $rate)';
  }

  @override
  String get plannerParts => 'Pièces';

  @override
  String get plannerMaterials => 'Matériaux';

  @override
  String get plannerSubtotal => 'Sous-total';

  @override
  String plannerVat(String rate) {
    return 'TVA $rate %';
  }

  @override
  String get plannerChat => 'Discuter';

  @override
  String get plannerAcceptPay => 'Accepter et payer';

  @override
  String get plannerQuoteAwaiting => 'En attente de décision';

  @override
  String get plannerQuoteAccepted => 'Accepté';

  @override
  String get plannerQuoteDeclined => 'Refusé';

  @override
  String get plannerQuoteWithdrawn => 'Retiré';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileMenuEditProfile => 'Modifier le profil';

  @override
  String get profileMenuPassword => 'Mot de passe';

  @override
  String get profileMenuMyRating => 'Mon évaluation';

  @override
  String get profileMenuSubscription => 'Abonnement';

  @override
  String get profileMenuPayoutHistory => 'Historique des versements';

  @override
  String get profileMenuRegionalSubsidy => 'Primes régionales';

  @override
  String get profileMenuPrivacy => 'Confidentialité et politiques';

  @override
  String get profileMenuSupport => 'Contacter le support';

  @override
  String get profileSupportEmailSubject => 'Support Belwork';

  @override
  String get profileMenuDeleteAccount => 'Supprimer le compte';

  @override
  String get profileLogOut => 'Se déconnecter';

  @override
  String get profileLogOutConfirm => 'Voulez-vous vraiment vous déconnecter ?';

  @override
  String get profileDeleteDialogTitle => 'Supprimer le compte ?';

  @override
  String get profileDeleteDialogMessage =>
      'Cette action est irréversible. Votre compte et vos données personnelles seront définitivement supprimés.';

  @override
  String get profileDeleteConfirmButton => 'Supprimer';

  @override
  String get profileDeleteSuccess => 'Votre compte a été supprimé';

  @override
  String get profileDeleteBeforeContinue => 'Avant de continuer';

  @override
  String get profileDeleteWarningProfile =>
      'Votre profil, vos photos et vos données personnelles seront définitivement supprimés.';

  @override
  String get profileDeleteWarningHistory =>
      'Votre historique de missions, vos devis et vos messages ne seront plus accessibles.';

  @override
  String get profileDeleteWarningSubscription =>
      'Tout abonnement actif sera résilié.';

  @override
  String get profileDeleteWarningPending =>
      'Des versements en attente ou des missions en cours peuvent empêcher la suppression jusqu\'à leur règlement.';

  @override
  String get profileDeleteWarningUndone => 'Cette action est irréversible.';

  @override
  String profileDeleteTypeToConfirm(String word) {
    return 'Saisissez $word pour confirmer';
  }

  @override
  String get profileDeleteMyAccount => 'Supprimer mon compte';

  @override
  String get profilePayoutSetupFailed =>
      'Impossible de lancer la configuration des versements. Veuillez réessayer.';

  @override
  String get profileWithdrawTitle => 'Retirer les gains';

  @override
  String profileWithdrawMessage(String amount) {
    return 'Transférer $amount vers votre compte de versement ?';
  }

  @override
  String get profileWithdrawConfirm => 'Retirer';

  @override
  String get profileWithdrawSuccess => 'Retrait demandé';

  @override
  String profileWithdrawAmount(String amount) {
    return 'Retirer $amount';
  }

  @override
  String get profilePayouts => 'Versements';

  @override
  String get profilePayoutsEmptyTitle => 'Aucun versement pour le moment';

  @override
  String get profilePayoutsEmptyMessage => 'Vos versements apparaîtront ici.';

  @override
  String get profileNetEarning => 'Gains nets';

  @override
  String get profilePending => 'En attente';

  @override
  String profilePaidJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count missions payées',
      one: '$count mission payée',
    );
    return '$_temp0';
  }

  @override
  String profilePendingJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count missions en attente',
      one: '$count mission en attente',
    );
    return '$_temp0';
  }

  @override
  String get profilePayoutFinishSetup =>
      'Terminez la configuration de votre compte de versement pour recevoir vos gains.';

  @override
  String get profilePayoutStartSetup =>
      'Configurez un compte de versement pour recevoir vos gains.';

  @override
  String get profileSetUpPayouts => 'Configurer les versements';

  @override
  String get profileMethodStandard => 'Standard';

  @override
  String get profileMethodInstant => 'Instantané';

  @override
  String get profileStatusActive => 'Actif';

  @override
  String get profileStatusTrialing => 'Essai';

  @override
  String get profileStatusPastDue => 'En retard';

  @override
  String get profileStatusCanceled => 'Annulé';

  @override
  String get profileStatusIncomplete => 'Incomplet';

  @override
  String get profileStatusUnpaid => 'Impayé';

  @override
  String get profileStatusPaid => 'Payé';

  @override
  String get profileStatusInTransit => 'En cours de transfert';

  @override
  String get profileStatusFailed => 'Échoué';

  @override
  String get profileStatusProcessing => 'En traitement';

  @override
  String get profileStatusCompleted => 'Terminé';

  @override
  String get profileStatusSucceeded => 'Réussi';

  @override
  String profileMaxChars(int max) {
    return 'Utilisez au maximum $max caractères';
  }

  @override
  String get profilePhotoUpdated => 'Photo de profil mise à jour';

  @override
  String get profilePhotoUploadFailed =>
      'Impossible d\'envoyer la photo. Veuillez réessayer.';

  @override
  String get profileUpdated => 'Profil mis à jour';

  @override
  String get profileTakePhoto => 'Prendre une photo';

  @override
  String get profileChooseFromGallery => 'Choisir dans la galerie';

  @override
  String get profileFullName => 'Nom complet';

  @override
  String get profileFullNameHint => 'Votre nom complet';

  @override
  String get profilePhone => 'Téléphone';

  @override
  String get profileAddress => 'Adresse';

  @override
  String get profileAddressHint => 'Rue, numéro, ville';

  @override
  String get profileBio => 'Bio';

  @override
  String get profileBioHint => 'Présentez-vous en quelques mots';

  @override
  String get profileSaveChanges => 'Enregistrer les modifications';

  @override
  String get profileChooseReason => 'Choisissez un motif';

  @override
  String get profileAppealSubmitted => 'Votre contestation a été envoyée';

  @override
  String get profileAppealReview => 'Contester l\'avis';

  @override
  String get profileAppealSheetSubtitle =>
      'Expliquez-nous pourquoi notre équipe devrait vérifier cet avis.';

  @override
  String get profileReason => 'Motif';

  @override
  String get profileDescriptionOptional => 'Description (facultatif)';

  @override
  String get profileDescriptionHint => 'Ajoutez des détails pour le modérateur';

  @override
  String get profileSubmitAppeal => 'Envoyer la contestation';

  @override
  String get profileAppeals => 'Contestations';

  @override
  String get profileAppealAction => 'Contester';

  @override
  String profileAppealStatusChip(String status) {
    return 'Contestation : $status';
  }

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis',
      one: '$count avis',
    );
    return '$_temp0';
  }

  @override
  String get profileReviewsEmptyTitle => 'Aucun avis pour le moment';

  @override
  String get profileReviewsEmptyMessage =>
      'Les avis sur les missions terminées apparaissent ici.';

  @override
  String get profileAppealStatusOpen => 'En cours d\'examen';

  @override
  String get profileAppealStatusRemoved => 'Avis supprimé';

  @override
  String get profileAppealStatusDismissed => 'Rejetée';

  @override
  String get profileReasonFalseReview => 'Faux avis';

  @override
  String get profileReasonAbuse => 'Abus';

  @override
  String get profileReasonOffTopic => 'Hors sujet';

  @override
  String get profileReasonMisleading => 'Trompeur';

  @override
  String get profileReasonPolicyViolation => 'Violation des règles';

  @override
  String get profileReasonSpam => 'Spam';

  @override
  String get profileReasonMistake => 'Erreur';

  @override
  String get profileReasonOther => 'Autre';

  @override
  String get profileAppealStatusTitle => 'Statut des contestations';

  @override
  String get profileAppealsEmptyTitle => 'Aucune contestation';

  @override
  String get profileAppealsEmptyMessage =>
      'Les contestations que vous envoyez sur des avis apparaissent ici.';

  @override
  String get profileReviewLabel => 'Avis';

  @override
  String profileReviewWithCode(String code) {
    return 'Avis $code';
  }

  @override
  String get profileCurrentPasswordRequired =>
      'Le mot de passe actuel est obligatoire';

  @override
  String get profilePasswordSameAsCurrent =>
      'Choisissez un mot de passe différent de l\'actuel';

  @override
  String get profilePasswordChanged => 'Votre mot de passe a été modifié';

  @override
  String get profileTempPasswordNotice =>
      'Vous vous êtes connecté avec un mot de passe temporaire. Veuillez choisir un nouveau mot de passe pour continuer. Saisissez le mot de passe temporaire comme mot de passe actuel.';

  @override
  String get profileCurrentPassword => 'Mot de passe actuel';

  @override
  String get profileCurrentPasswordHint =>
      'Saisissez votre mot de passe actuel';

  @override
  String get profileNewPassword => 'Nouveau mot de passe';

  @override
  String get profileNewPasswordHint => 'Au moins 8 caractères';

  @override
  String get profileConfirmNewPassword => 'Confirmer le nouveau mot de passe';

  @override
  String get profileConfirmNewPasswordHint => 'Répétez le nouveau mot de passe';

  @override
  String get profileUpdatePassword => 'Mettre à jour le mot de passe';

  @override
  String get profileNoPolicy => 'Aucune politique publiée pour le moment';

  @override
  String get profilePrivacyPolicy => 'Politique de confidentialité';

  @override
  String profileLastUpdated(String date) {
    return 'Dernière mise à jour : $date';
  }

  @override
  String get profileRegionAll => 'Toutes';

  @override
  String get profileRegionBrussels => 'Bruxelles';

  @override
  String get profileRegionFlanders => 'Flandre';

  @override
  String get profileRegionWallonia => 'Wallonie';

  @override
  String get profileSubsidiesEmptyTitle => 'Aucune prime trouvée';

  @override
  String get profileSubsidiesEmptyMessage => 'Essayez une autre région.';

  @override
  String profileUpTo(String amount) {
    return 'Jusqu\'à $amount';
  }

  @override
  String get profileLearnMore => 'En savoir plus';

  @override
  String profileSubscribedTo(String name) {
    return 'Vous êtes maintenant abonné à $name';
  }

  @override
  String get profilePaymentCancelled => 'Paiement annulé';

  @override
  String get profilePaymentFailed =>
      'Le paiement a échoué. Veuillez réessayer.';

  @override
  String get profileCancelSubscription => 'Résilier l\'abonnement';

  @override
  String get profileCancelSubscriptionMessage =>
      'Votre formule reste active jusqu\'à la fin de la période en cours, puis ne sera pas renouvelée.';

  @override
  String get profileKeepPlan => 'Conserver la formule';

  @override
  String get profileSubscriptionEnding =>
      'Votre abonnement prendra fin à la fin de la période';

  @override
  String get profileSubscriptionsUnavailable =>
      'Les abonnements ne sont pas disponibles pour le moment. Toutes les fonctionnalités sont gratuites.';

  @override
  String get profilePlans => 'Formules';

  @override
  String get profileNoPlans => 'Aucune formule disponible.';

  @override
  String get profileCurrentPlan => 'Formule actuelle';

  @override
  String get profilePlanPremium => 'Premium';

  @override
  String get profilePlanFree => 'Gratuit';

  @override
  String profileEndsOn(String date) {
    return 'Prend fin le $date (sans renouvellement)';
  }

  @override
  String profileRenewsOn(String date) {
    return 'Renouvellement le $date';
  }

  @override
  String profileUpToAssets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jusqu\'à $count équipements',
      one: 'Jusqu\'à $count équipement',
    );
    return '$_temp0';
  }

  @override
  String profileMessagesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages par jour',
      one: '$count message par jour',
    );
    return '$_temp0';
  }

  @override
  String get profileStatusCurrent => 'Actuelle';

  @override
  String get profileSubscribe => 'S\'abonner';

  @override
  String get profilePeriodMonth => 'mois';

  @override
  String profilePeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois',
      one: '$count mois',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Relier les savoir-faire, bâtir la confiance';
}

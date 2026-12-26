// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get activityTitle => 'Actividad';

  @override
  String get activityFilterAll => 'Todos';

  @override
  String get activityFilterAwaitingPayment => 'Pendiente de pago';

  @override
  String get activityFilterInProgress => 'En curso';

  @override
  String get activityFilterCompleted => 'Completados';

  @override
  String get activityEmptyTitle => 'Aún no hay trabajos';

  @override
  String get activityEmptyMessage =>
      'Acepte el presupuesto de un profesional y sus trabajos aparecerán aquí.';

  @override
  String get activityProvider => 'Profesional';

  @override
  String get activityPayNow => 'Pagar ahora';

  @override
  String get activityPaymentProcessingMessage =>
      'Pago recibido. Stripe lo está confirmando; su trabajo se actualizará en un momento.';

  @override
  String get activityPaymentProcessingTitle => 'Procesando';

  @override
  String get activityPaymentPaidMessage =>
      'Pago recibido. El dinero está seguro en depósito en garantía.';

  @override
  String get activityPaymentPaidTitle => 'Pagado';

  @override
  String get activityPaymentCancelled =>
      'Pago cancelado. Puede pagar más tarde desde Actividad.';

  @override
  String get activityPaymentFailedMessage =>
      'El pago ha fallado. Inténtelo de nuevo.';

  @override
  String get activityPaymentFailedTitle => 'Pago fallido';

  @override
  String get activityJobNotFound => 'No se ha encontrado este trabajo.';

  @override
  String get activityValidateDialogTitle => '¿Validar y liberar el pago?';

  @override
  String get activityValidateDialogMessage =>
      'El dinero en depósito en garantía se liberará al profesional. Esta acción no se puede deshacer.';

  @override
  String get activityReleasePayment => 'Liberar pago';

  @override
  String get activityWorkValidated =>
      'Trabajo validado. El pago se ha liberado al profesional.';

  @override
  String get activityRevisionDialogTitle => 'Solicitar una revisión';

  @override
  String get activityRevisionDialogHint => 'Explique qué falta por hacer';

  @override
  String get activitySend => 'Enviar';

  @override
  String get activityRevisionRequested =>
      'Revisión solicitada. Se ha avisado al profesional.';

  @override
  String get activityDisputeDialogTitle => 'Abrir una disputa';

  @override
  String get activityDisputeDialogHint =>
      'Describa el problema (al menos 3 caracteres)';

  @override
  String get activityOpenDispute => 'Abrir disputa';

  @override
  String get activityDisputeTooShort =>
      'Describa el problema con al menos 3 caracteres.';

  @override
  String get activityDisputeOpened =>
      'Disputa abierta. Nuestro equipo la revisará y se pondrá en contacto con usted.';

  @override
  String get activityCancelDialogTitle => '¿Cancelar este trabajo?';

  @override
  String get activityCancelDialogMessage =>
      'El trabajo se cancelará y se avisará al profesional. Esta acción no se puede deshacer.';

  @override
  String get activityCancelJob => 'Cancelar trabajo';

  @override
  String get activityKeep => 'Mantener';

  @override
  String get activityJobCancelled => 'El trabajo se ha cancelado.';

  @override
  String get activityInvoiceOpenFailed => 'No se ha podido abrir la factura.';

  @override
  String get activityReviewThanks => '¡Gracias por su reseña!';

  @override
  String get activityTaskEvidenceTitle => 'Pruebas del trabajo';

  @override
  String get activityEvidence => 'Pruebas';

  @override
  String get activityNoEvidence => 'Aún no se han enviado pruebas.';

  @override
  String get activityWorkSummary => 'Resumen del trabajo';

  @override
  String get activityNoSummary => 'No se ha proporcionado ningún resumen.';

  @override
  String get activityNote => 'Nota';

  @override
  String activitySubmittedAt(String date) {
    return 'Enviado el $date';
  }

  @override
  String get activityRevisionHistory => 'Historial de revisiones';

  @override
  String get activityValidateButton => 'Validar y liberar el pago';

  @override
  String get activityRequestRevision => 'Solicitar revisión';

  @override
  String get activityWorkDetailsTitle => 'Detalles del trabajo';

  @override
  String get activityAmount => 'Importe';

  @override
  String get activitySubtotal => 'Subtotal';

  @override
  String get activityVat => 'IVA';

  @override
  String get activityTotal => 'Total';

  @override
  String get activityEscrowTracker => 'Seguimiento del depósito en garantía';

  @override
  String activityPayAmount(String amount) {
    return 'Pagar $amount';
  }

  @override
  String get activityReviewEvidence => 'Revisar pruebas';

  @override
  String get activityLeaveReview => 'Dejar una reseña';

  @override
  String get activityDownloadInvoice => 'Descargar factura';

  @override
  String get activityOpenChat => 'Abrir chat';

  @override
  String get activityCategory => 'Categoría';

  @override
  String get activityAddress => 'Dirección';

  @override
  String get activityScheduled => 'Programado';

  @override
  String get activityCreated => 'Creado';

  @override
  String get activityCompletedOn => 'Completado';

  @override
  String activityStepOf(int step, int total, String label) {
    return 'Paso $step de $total · $label';
  }

  @override
  String get activityStatusAwaitingPayment => 'Pendiente de pago';

  @override
  String get activityStatusEscrowFunded => 'Depósito realizado';

  @override
  String get activityStatusAssigned => 'Asignado';

  @override
  String get activityStatusInProgress => 'En curso';

  @override
  String get activityStatusEvidenceSubmitted => 'Pruebas enviadas';

  @override
  String get activityStatusCompleted => 'Completado';

  @override
  String get activityStatusPaidOut => 'Pagado';

  @override
  String get activityStatusDisputed => 'En disputa';

  @override
  String get activityStatusRefunded => 'Reembolsado';

  @override
  String get activityStatusCancelled => 'Cancelado';

  @override
  String get activityRateTitle => 'Valore el trabajo';

  @override
  String get activityChooseRating => 'Elija una valoración';

  @override
  String get activityReviewHint => 'Cuente su experiencia a otros (opcional)';

  @override
  String get activitySubmit => 'Enviar';

  @override
  String get agendaTitlePlanner => 'Agenda';

  @override
  String get agendaTitleAssigned => 'Trabajos asignados';

  @override
  String get agendaSegmentUpcoming => 'Próximos';

  @override
  String get agendaSegmentInProgress => 'En curso';

  @override
  String get agendaSegmentReview => 'En revisión';

  @override
  String get agendaSegmentDone => 'Terminados';

  @override
  String get agendaEmptyUpcoming => 'No hay trabajos próximos';

  @override
  String get agendaEmptyInProgress => 'No hay trabajos en curso';

  @override
  String get agendaEmptyReview => 'No hay trabajos en revisión';

  @override
  String get agendaEmptyDone => 'No hay trabajos terminados';

  @override
  String get agendaEmptyMessage =>
      'Los trabajos aparecerán aquí cuando lleguen a esta etapa.';

  @override
  String get agendaStartJob => 'Iniciar trabajo';

  @override
  String agendaStartJobMessage(String title) {
    return '¿Iniciar «$title» ahora? Se notificará al cliente que el trabajo ha comenzado.';
  }

  @override
  String get agendaStart => 'Iniciar';

  @override
  String get agendaJobStarted => 'Trabajo iniciado';

  @override
  String get agendaMap => 'Mapa';

  @override
  String get agendaChat => 'Chat';

  @override
  String get agendaSubmitEvidence => 'Enviar pruebas';

  @override
  String get agendaJobNotFound => 'No se encontró este trabajo.';

  @override
  String agendaMaxPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Puede añadir hasta $count fotos.',
      one: 'Puede añadir hasta $count foto.',
    );
    return '$_temp0';
  }

  @override
  String get agendaWaitUploads => 'Espere hasta que se suban todas las fotos.';

  @override
  String get agendaUploadsFailed =>
      'Algunas fotos no se pudieron subir. Tóquelas para reintentar o elimínelas.';

  @override
  String get agendaEvidenceSubmitted =>
      'Pruebas enviadas. El cliente revisará su trabajo.';

  @override
  String get agendaEvidenceTitle => 'Pruebas del trabajo';

  @override
  String get agendaEvidenceLocked =>
      'Las pruebas solo se pueden enviar mientras el trabajo está en curso.';

  @override
  String get agendaRevisionRequests => 'Solicitudes de corrección';

  @override
  String get agendaSubmittedReport => 'Informe enviado';

  @override
  String get agendaSummary => 'Resumen';

  @override
  String get agendaNote => 'Nota';

  @override
  String get agendaFormTitle => 'Finalizar y enviar pruebas';

  @override
  String get agendaSummaryHint => '¿Qué se hizo?';

  @override
  String get agendaNoteOptional => 'Nota (opcional)';

  @override
  String get agendaNoteHint => 'Lo que el cliente debe saber';

  @override
  String get agendaPhotos => 'Fotos';

  @override
  String agendaUploadingProgress(int uploading, int total) {
    return 'Subiendo $uploading de $total…';
  }

  @override
  String get agendaSaveReport => 'Guardar informe';

  @override
  String get agendaAddPhoto => 'Añadir';

  @override
  String get agendaTakePhoto => 'Hacer una foto';

  @override
  String get agendaChooseGallery => 'Elegir de la galería';

  @override
  String get artisanTitle => 'Profesionales';

  @override
  String get artisanFilterAll => 'Todos';

  @override
  String get artisanFilterTechnicians => 'Técnicos';

  @override
  String get artisanFilterCompanies => 'Empresas';

  @override
  String get artisanEmptyTitle => 'No se encontraron profesionales';

  @override
  String get artisanEmptyMessage =>
      'Aún no hay técnicos ni empresas disponibles aquí.';

  @override
  String get artisanChat => 'Chat';

  @override
  String artisanJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trabajos',
      one: '1 trabajo',
    );
    return '$_temp0';
  }

  @override
  String artisanCategoryCompany(String category) {
    return '$category · Empresa';
  }

  @override
  String artisanPriceFrom(String price) {
    return 'Desde $price';
  }

  @override
  String get artisanCompany => 'Empresa';

  @override
  String get artisanTechnician => 'Técnico';

  @override
  String get artisanChatRequestQuote => 'Chatear y pedir presupuesto';

  @override
  String get artisanNoProjects => 'Aún no hay proyectos';

  @override
  String get artisanNoReviews => 'Aún no hay reseñas';

  @override
  String get artisanHoursAlways => 'Siempre';

  @override
  String get artisanInQueue => 'En cola';

  @override
  String get artisanProjectsDone => 'Proyectos realizados';

  @override
  String get artisanOpenHours => 'Horario';

  @override
  String get artisanPriceFromLabel => 'Precio desde';

  @override
  String get artisanDispatchZone => 'Zona de servicio';

  @override
  String get artisanDistance => 'Distancia';

  @override
  String get artisanPhone => 'Teléfono';

  @override
  String get artisanEmail => 'Correo electrónico';

  @override
  String get artisanTabServices => 'Servicios';

  @override
  String get artisanTabOldProjects => 'Proyectos anteriores';

  @override
  String get artisanTabReviews => 'Reseñas';

  @override
  String get artisanNoServices => 'No hay servicios indicados';

  @override
  String get artisanEmergency => 'Urgencia';

  @override
  String get artisanRegular => 'Normal';

  @override
  String get artisanFromLower => 'desde';

  @override
  String artisanCompletedOn(String date) {
    return 'Completado el $date';
  }

  @override
  String get artisanViewDetails => 'Ver detalles';

  @override
  String get artisanProjectDetails => 'Detalles del proyecto';

  @override
  String get artisanProjectNotFound => 'Proyecto no encontrado';

  @override
  String get artisanProjectUnavailable =>
      'Este proyecto ya no está disponible.';

  @override
  String get artisanStart => 'Inicio';

  @override
  String get artisanEnd => 'Fin';

  @override
  String get artisanCustomerReview => 'Reseña del cliente';

  @override
  String get artisanStatusCompleted => 'Completado';

  @override
  String get artisanStatusPaidOut => 'Pagado';

  @override
  String get artisanProfileUnavailable => 'Este perfil no está disponible.';

  @override
  String get artisanClose => 'Cerrar';

  @override
  String get authChooseRoleTitle => 'Elija su rol';

  @override
  String get authChooseRoleSubtitle => '¿Cómo usará Belwork?';

  @override
  String get authRoleCustomer => 'Cliente';

  @override
  String get authRoleCustomerSubtitle => 'Encuentre profesionales de confianza';

  @override
  String get authRoleTechnician => 'Técnico';

  @override
  String get authRoleTechnicianSubtitle => 'Trabajos cerca de usted';

  @override
  String get authForgotPasswordTitle => '¿Olvidó su contraseña?';

  @override
  String get authForgotPasswordSubtitle =>
      'Introduzca su correo electrónico y le enviaremos un código de 6 dígitos.';

  @override
  String get authEmail => 'Correo electrónico';

  @override
  String get authSendCode => 'Enviar código';

  @override
  String get authLoginTitle => 'Bienvenido de nuevo';

  @override
  String get authLoginSubtitle => 'Inicie sesión para continuar';

  @override
  String get authPassword => 'Contraseña';

  @override
  String get authRememberMe => 'Recordarme';

  @override
  String get authSignIn => 'Iniciar sesión';

  @override
  String get authNoAccount => '¿No tiene una cuenta?';

  @override
  String get authSignUp => 'Registrarse';

  @override
  String get authPrivacyPolicies => 'Privacidad y políticas';

  @override
  String get authResetPasswordTitle => 'Restablecer contraseña';

  @override
  String authResetPasswordSubtitle(String email) {
    return 'Introduzca el código enviado a $email y elija una nueva contraseña.';
  }

  @override
  String get authVerificationCode => 'Código de verificación';

  @override
  String get authNewPassword => 'Nueva contraseña';

  @override
  String get authConfirmNewPassword => 'Confirme la nueva contraseña';

  @override
  String authResendCodeIn(int seconds) {
    return 'Reenviar código en $seconds s';
  }

  @override
  String get authResendCode => 'Reenviar código';

  @override
  String get authApplicationRejected => 'Solicitud rechazada';

  @override
  String get authAccountUnderReview => 'Cuenta en revisión';

  @override
  String get authApplicationNotApproved =>
      'Su solicitud como técnico no ha sido aprobada.';

  @override
  String authUnderReviewMessage(String name) {
    return '¡Gracias por registrarse, $name! Nuestro equipo está revisando su número de IVA y su documento CBE. Podrá usar Belwork en cuanto se apruebe su cuenta.';
  }

  @override
  String authRejectionReason(String reason) {
    return 'Motivo: $reason';
  }

  @override
  String get authCheckStatus => 'Comprobar estado';

  @override
  String get authLogOut => 'Cerrar sesión';

  @override
  String get authRegisterTitle => 'Crear una cuenta';

  @override
  String get authRegisterTechnicianSubtitle =>
      'Cuenta de técnico — revisada por nuestro equipo antes de la activación';

  @override
  String get authRegisterCustomerSubtitle => 'Cuenta de cliente';

  @override
  String get authCorporateEmail => 'Correo electrónico corporativo';

  @override
  String get authFullName => 'Nombre completo';

  @override
  String get authFullNameHint => 'Ana García';

  @override
  String get authCorporateVat => 'NIF/IVA de la empresa';

  @override
  String get authCbeRequirement => 'Requisito de seguridad CBE';

  @override
  String get authCbeUpload => 'Subir documento CBE (PDF o imagen, máx. 10 MB)';

  @override
  String get authCbeRequired => 'El documento CBE es obligatorio';

  @override
  String get authPasswordHint => 'Al menos 8 caracteres';

  @override
  String get authConfirmPassword => 'Confirme la contraseña';

  @override
  String get authConfirmPasswordHint => 'Repita su contraseña';

  @override
  String get authCreateAccountButton => 'Crear una cuenta';

  @override
  String get authHaveAccount => '¿Ya tiene una cuenta?';

  @override
  String get authCodeResent =>
      'Se ha enviado un nuevo código a su correo electrónico.';

  @override
  String get authPasswordUpdated =>
      'Contraseña actualizada. Inicie sesión con su nueva contraseña.';

  @override
  String get authAccountApproved => 'Su cuenta ha sido aprobada. ¡Bienvenido!';

  @override
  String get authApplicationRejectedInfo => 'Su solicitud ha sido rechazada.';

  @override
  String get authStillUnderReview => 'Su cuenta sigue en revisión.';

  @override
  String get authFileReadError =>
      'No se ha podido leer este archivo. Pruebe con otro.';

  @override
  String get authFileTooLarge => 'El archivo es demasiado grande (máx. 10 MB).';

  @override
  String authCbeUploadFailed(String error) {
    return 'Cuenta creada, pero no se ha podido subir el documento CBE: $error';
  }

  @override
  String get chatMessagesTitle => 'Mensajes';

  @override
  String get chatListEmptyTitle => 'Aún no hay conversaciones';

  @override
  String get chatListEmptyMessage =>
      'Sus chats con clientes y técnicos aparecerán aquí.';

  @override
  String get chatTyping => 'escribiendo…';

  @override
  String get chatConversationFallback => 'Conversación';

  @override
  String get chatNoMessagesYet => 'Aún no hay mensajes';

  @override
  String get chatEmptyMessage => 'Salude para iniciar la conversación.';

  @override
  String get chatAttachment => 'Archivo adjunto';

  @override
  String get chatPhoto => 'Foto';

  @override
  String chatPreviewQuotation(String title) {
    return 'Presupuesto: $title';
  }

  @override
  String get chatPhotoLibrary => 'Fototeca';

  @override
  String get chatTakePhoto => 'Hacer una foto';

  @override
  String get chatAttachPhoto => 'Adjuntar foto';

  @override
  String get chatSendQuotation => 'Enviar presupuesto';

  @override
  String get chatMessageHint => 'Escriba un mensaje…';

  @override
  String get chatFileCannotOpen => 'No se puede abrir este archivo.';

  @override
  String get chatPaymentConfirming =>
      'Pago recibido. Stripe lo está confirmando; su trabajo se actualizará en un momento.';

  @override
  String get chatPaymentBooked => 'Pago recibido. Su trabajo está reservado.';

  @override
  String get chatQuotationAcceptedPayLater =>
      'Presupuesto aceptado. Puede completar el pago desde su actividad.';

  @override
  String get chatPaymentFailed =>
      'El pago ha fallado. Inténtelo de nuevo desde su actividad.';

  @override
  String get chatDeclineTitle => '¿Rechazar el presupuesto?';

  @override
  String chatDeclineMessage(String title) {
    return 'Se informará al técnico de que ha rechazado «$title».';
  }

  @override
  String get chatDecline => 'Rechazar';

  @override
  String get chatQuotationDeclined => 'Presupuesto rechazado.';

  @override
  String get chatWithdrawTitle => '¿Retirar el presupuesto?';

  @override
  String chatWithdrawMessage(String title) {
    return 'El cliente ya no podrá aceptar «$title».';
  }

  @override
  String get chatWithdraw => 'Retirar';

  @override
  String get chatQuotationWithdrawn => 'Presupuesto retirado.';

  @override
  String get chatQuotationSent => 'Presupuesto enviado.';

  @override
  String get chatTitleRequired => 'El título es obligatorio';

  @override
  String get chatHoursRequired => 'Las horas de trabajo son obligatorias';

  @override
  String get chatHoursMin => 'Las horas de trabajo deben ser al menos 0,25';

  @override
  String get chatRateRequired => 'La tarifa por hora es obligatoria';

  @override
  String get chatRateMin => 'La tarifa por hora debe ser al menos 0';

  @override
  String get chatAmountMin => 'El importe debe ser al menos 0';

  @override
  String get chatEnterNumber => 'Introduzca un número';

  @override
  String chatLabourLine(String hours, String rate) {
    return 'Mano de obra ($hours h × $rate)';
  }

  @override
  String get chatLabour => 'Mano de obra';

  @override
  String get chatParts => 'Piezas';

  @override
  String get chatMaterial => 'Material';

  @override
  String get chatSubtotal => 'Subtotal';

  @override
  String chatVatRate(String rate) {
    return 'IVA $rate%';
  }

  @override
  String get chatVat => 'IVA';

  @override
  String chatPercent(int rate) {
    return '$rate%';
  }

  @override
  String get chatTotal => 'Total';

  @override
  String get chatAcceptAndPay => 'Aceptar y pagar';

  @override
  String get chatStatusSent => 'Pendiente de decisión';

  @override
  String get chatStatusAccepted => 'Aceptado';

  @override
  String get chatStatusDeclined => 'Rechazado';

  @override
  String get chatStatusWithdrawn => 'Retirado';

  @override
  String get chatQuoteTitleLabel => 'Título';

  @override
  String get chatQuoteTitleHint => 'p. ej. Reparación de caldera';

  @override
  String get chatQuoteDescriptionLabel => 'Descripción (opcional)';

  @override
  String get chatQuoteDescriptionHint => 'Qué incluye el trabajo';

  @override
  String get chatQuoteHoursLabel => 'Horas de trabajo';

  @override
  String get chatQuoteRateLabel => 'Tarifa por hora (€)';

  @override
  String get chatQuotePartsLabel => 'Piezas (€)';

  @override
  String get chatQuoteMaterialLabel => 'Material (€)';

  @override
  String get chatQuoteFinalTotalNote =>
      'Belwork calcula el total final cuando se envía el presupuesto.';

  @override
  String get chatCloseImage => 'Cerrar';

  @override
  String get commonContinue => 'Continuar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonOk => 'Aceptar';

  @override
  String get commonDismiss => 'Cerrar';

  @override
  String get languageTitle => 'Elige tu idioma';

  @override
  String get languageSubtitle => 'Puedes cambiarlo más tarde en tu perfil.';

  @override
  String get languageMenu => 'Idioma';

  @override
  String get languageSaved => 'Idioma actualizado';

  @override
  String get coreAppTagline => 'Conectando talento, construyendo confianza';

  @override
  String get coreGenericError => 'Algo salió mal. Inténtelo de nuevo.';

  @override
  String get coreNoInternet =>
      'Sin conexión a internet. Compruebe su red e inténtelo de nuevo.';

  @override
  String get coreSessionExpired =>
      'Su sesión ha caducado. Vuelva a iniciar sesión.';

  @override
  String get coreRetry => 'Reintentar';

  @override
  String get coreGoHome => 'Ir al inicio';

  @override
  String get coreSubmit => 'Enviar';

  @override
  String get coreSeeAll => 'Ver todo';

  @override
  String get coreConfirm => 'Confirmar';

  @override
  String get coreAppealFalseReview => 'Reseña falsa';

  @override
  String get coreAppealAbuse => 'Abuso';

  @override
  String get coreAppealOffTopic => 'Fuera de tema';

  @override
  String get coreAppealMisleading => 'Engañoso';

  @override
  String get coreAppealPolicyViolation => 'Infracción de las normas';

  @override
  String get coreAppealSpam => 'Spam';

  @override
  String get coreAppealMistake => 'Error';

  @override
  String get coreAppealOther => 'Otro';

  @override
  String get coreNoConnectionTitle => 'Sin conexión';

  @override
  String get coreErrorNoInternetTitle => 'Sin conexión a internet';

  @override
  String get coreErrorTitle => 'Algo salió mal';

  @override
  String get coreEmptyTitle => 'Aún no hay nada';

  @override
  String get coreFieldRequired => 'Este campo es obligatorio';

  @override
  String coreValidationLabelRequired(String label) {
    return '$label: campo obligatorio';
  }

  @override
  String get coreValidationEmailRequired =>
      'El correo electrónico es obligatorio';

  @override
  String get coreValidationEmailInvalid =>
      'Introduzca un correo electrónico válido';

  @override
  String get coreValidationPasswordRequired => 'La contraseña es obligatoria';

  @override
  String coreValidationMinChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Use al menos $count caracteres',
      one: 'Use al menos $count carácter',
    );
    return '$_temp0';
  }

  @override
  String coreValidationMaxChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Use como máximo $count caracteres',
      one: 'Use como máximo $count carácter',
    );
    return '$_temp0';
  }

  @override
  String get coreValidationConfirmPassword => 'Confirme su contraseña';

  @override
  String get coreValidationPasswordsMismatch => 'Las contraseñas no coinciden';

  @override
  String get coreValidationFullNameRequired =>
      'El nombre completo es obligatorio';

  @override
  String get coreValidationFullNameShort => 'Introduzca su nombre completo';

  @override
  String get coreValidationVatRequired =>
      'El NIF-IVA de la empresa es obligatorio';

  @override
  String get coreValidationVatInvalid =>
      'Introduzca un número de IVA válido, p. ej. BE0123456789';

  @override
  String get coreValidationPhoneRequired =>
      'El número de teléfono es obligatorio';

  @override
  String get coreValidationPhoneInvalid =>
      'Introduzca un número de teléfono válido';

  @override
  String get coreValidationValue => 'Valor';

  @override
  String get coreValidationNumberInvalid => 'Introduzca un número';

  @override
  String coreValidationMin(String label, String min) {
    return '$label: mínimo $min';
  }

  @override
  String coreValidationMax(String label, String max) {
    return '$label: máximo $max';
  }

  @override
  String get coreValidationOtp => 'Introduzca el código de 6 dígitos';

  @override
  String get corePaymentsNotConfigured =>
      'Los pagos aún no están configurados. Inténtelo más tarde.';

  @override
  String get corePaymentFailed => 'El pago ha fallado.';

  @override
  String get corePaymentFailedRetry =>
      'El pago ha fallado. Inténtelo de nuevo.';

  @override
  String get corePaymentNotStarted =>
      'No se pudo iniciar el pago. Inténtelo de nuevo desde el trabajo.';

  @override
  String get corePhotoCameraDenied =>
      'Permita el acceso a la cámara en los ajustes del teléfono para añadir fotos.';

  @override
  String get corePhotoGalleryDenied =>
      'Permita el acceso a las fotos en los ajustes del teléfono para añadir fotos.';

  @override
  String get corePhotoCameraFailed => 'No se pudo abrir la cámara.';

  @override
  String get corePhotoGalleryFailed => 'No se pudo abrir la galería.';

  @override
  String get coreLinkPhoneFailed =>
      'No se pudo abrir la aplicación de teléfono.';

  @override
  String get coreLinkFailed => 'No se pudo abrir el enlace.';

  @override
  String coreHourly(String amount) {
    return '$amount/h';
  }

  @override
  String get coreYesterday => 'Ayer';

  @override
  String get coreJustNow => 'Ahora mismo';

  @override
  String coreMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count min',
    );
    return '$_temp0';
  }

  @override
  String coreHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count h',
    );
    return '$_temp0';
  }

  @override
  String coreDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count días',
      one: 'hace $count día',
    );
    return '$_temp0';
  }

  @override
  String get customerProfileTitle => 'Perfil del cliente';

  @override
  String get customerProfileFallbackName => 'Cliente';

  @override
  String get customerProfileReviewsHeading => 'Reseñas sobre este cliente';

  @override
  String get customerProfileEmptyTitle => 'Aún no hay reseñas';

  @override
  String get customerProfileEmptyMessage =>
      'Otros profesionales aún no han valorado a este cliente.';

  @override
  String get customerProfileChatQuote => 'Chatear y enviar presupuesto';

  @override
  String get customerProfileNoRatings => 'Sin valoraciones';

  @override
  String get errorNoInternetTitle => 'Sin conexión a Internet';

  @override
  String get errorNoInternetMessage =>
      'Sin conexión a Internet. Compruebe su red e inténtelo de nuevo.';

  @override
  String get errorRetry => 'Reintentar';

  @override
  String get errorGoHome => 'Ir al inicio';

  @override
  String get errorNoDataTitle => '¡Vaya!';

  @override
  String get errorNoDataMessage => 'Aún no hay datos aquí.';

  @override
  String get errorNotFoundTitle => 'No encontramos esta página';

  @override
  String get errorNotFoundMessage =>
      'La página que busca se ha movido o ya no existe.';

  @override
  String get homeAllServices => 'Todos los servicios';

  @override
  String get homeSearchServices => 'Buscar servicios';

  @override
  String get homeNoServices => 'Aún no hay servicios';

  @override
  String get homeNoMatchingServices => 'No hay servicios que coincidan';

  @override
  String get homeTryAnotherSearch => 'Pruebe con otro término de búsqueda.';

  @override
  String get homeEmptyMessage =>
      'Aquí aparecerán las categorías y los profesionales.';

  @override
  String get homeGoodMorning => 'Buenos días';

  @override
  String get homeGoodAfternoon => 'Buenas tardes';

  @override
  String get homeGoodEvening => 'Buenas noches';

  @override
  String get homeWelcome => 'Bienvenido';

  @override
  String homeHiName(String name) {
    return 'Hola, $name';
  }

  @override
  String get homeNotifications => 'Notificaciones';

  @override
  String get homeServiceCategories => 'Categorías de servicios';

  @override
  String get homeSeeAll => 'Ver todo';

  @override
  String get homeRecommendedArtisans => 'Profesionales recomendados';

  @override
  String get homeViewAll => 'Ver todos';

  @override
  String get homeInquireQuote => 'Pedir presupuesto';

  @override
  String get homeService247 => 'SERVICIO 24/7';

  @override
  String get homeUrgentHelp => '¿Necesita ayuda urgente?';

  @override
  String get homeSosMessage =>
      'Envíe una solicitud SOS y los profesionales cercanos responderán.';

  @override
  String get homeRequestDispatch => 'Solicitar intervención';

  @override
  String homeRatesFrom(String rate) {
    return 'Desde $rate';
  }

  @override
  String get mainNavHome => 'Inicio';

  @override
  String get mainNavManage => 'Gestionar';

  @override
  String get mainNavPlanner => 'Planificador';

  @override
  String get mainNavAgenda => 'Agenda';

  @override
  String get mainNavActivity => 'Actividad';

  @override
  String get mainNavChat => 'Chat';

  @override
  String get mainNavProfile => 'Perfil';

  @override
  String get manageTitle => 'Gestionar';

  @override
  String get manageHoursTitle => 'Horario de trabajo';

  @override
  String get manageHoursSubtitle => 'Cuándo pueden reservarle los clientes';

  @override
  String get manageOpens => 'Apertura';

  @override
  String get manageCloses => 'Cierre';

  @override
  String get manageSaveHours => 'Guardar horario';

  @override
  String get manageZoneTitle => 'Zona de servicio';

  @override
  String get manageZoneSubtitle => 'Hasta dónde se desplaza para trabajos';

  @override
  String manageDistanceKm(int km) {
    return '$km km';
  }

  @override
  String get manageSaveZone => 'Guardar zona';

  @override
  String get manageRouteTitle => 'Oportunidades en ruta';

  @override
  String get manageRouteSubtitle => 'Reciba ofertas de trabajos en su ruta';

  @override
  String get manageRouteEnable => 'Activar oportunidades en ruta';

  @override
  String get manageCategoriesTitle => 'Categorías';

  @override
  String get manageCategoriesSubtitle => 'Oficios en los que trabaja';

  @override
  String get manageNoCategories => 'No hay categorías disponibles.';

  @override
  String get manageSaveCategories => 'Guardar categorías';

  @override
  String get manageServicesTitle => 'Servicios';

  @override
  String get manageServicesSubtitle => 'Servicios con precio que ofrece';

  @override
  String get manageNoServices =>
      'Aún no hay servicios. Añada su primer servicio.';

  @override
  String get manageAddService => 'Añadir servicio';

  @override
  String get manageEditService => 'Editar servicio';

  @override
  String get manageLevelRegular => 'Estándar';

  @override
  String get manageLevelEmergency => 'Urgencia';

  @override
  String get manageEdit => 'Editar';

  @override
  String get manageDelete => 'Eliminar';

  @override
  String get manageDeleteServiceTitle => 'Eliminar servicio';

  @override
  String manageDeleteServiceMessage(String name) {
    return '¿Quitar «$name» de sus servicios?';
  }

  @override
  String get manageVerificationTitle => 'Verificación';

  @override
  String get manageVerificationSubtitle => 'IVA y registro en el CBE';

  @override
  String get manageVatLabel => 'NIF-IVA de la empresa';

  @override
  String get manageSaveVat => 'Guardar IVA';

  @override
  String get manageCbeDocument => 'Documento CBE';

  @override
  String get manageNoDocument => 'Ningún documento subido';

  @override
  String get manageUploadNew => 'Subir nuevo';

  @override
  String get manageStatusVerified => 'Verificado';

  @override
  String get manageStatusBlocked => 'Bloqueado';

  @override
  String get manageStatusRejected => 'Rechazado';

  @override
  String get manageStatusPending => 'Pendiente';

  @override
  String get manageHoursInvalid =>
      'La hora de cierre debe ser posterior a la de apertura.';

  @override
  String get manageHoursSaved => 'Horario guardado';

  @override
  String get manageZoneSaved => 'Zona guardada';

  @override
  String get manageRouteSaved => 'Oportunidades en ruta guardadas';

  @override
  String get manageSelectCategory => 'Seleccione al menos una categoría.';

  @override
  String get manageCategoriesSaved => 'Categorías guardadas';

  @override
  String get manageServiceAdded => 'Servicio añadido';

  @override
  String get manageServiceUpdated => 'Servicio actualizado';

  @override
  String get manageServiceRemoved => 'Servicio eliminado';

  @override
  String get manageVatRequired => 'El NIF-IVA de la empresa es obligatorio.';

  @override
  String get manageVatSaved => 'NIF-IVA guardado';

  @override
  String get manageFilePickerError =>
      'No se pudo abrir el selector de archivos.';

  @override
  String get manageCbeUploaded => 'Documento CBE subido';

  @override
  String get manageFileReadError => 'No se pudo leer el archivo seleccionado.';

  @override
  String get manageServiceName => 'Nombre del servicio';

  @override
  String get manageServiceNameHint => 'p. ej. Mantenimiento de caldera';

  @override
  String get managePriceLabel => 'Precio (€)';

  @override
  String get managePrice => 'Precio';

  @override
  String get manageLevel => 'Nivel';

  @override
  String get manageSaveChanges => 'Guardar cambios';

  @override
  String get modelsRoleCustomer => 'Cliente';

  @override
  String get modelsRoleTechnician => 'Técnico';

  @override
  String get modelsRoleEmployee => 'Empleado';

  @override
  String get modelsRoleCompanyAdmin => 'Administrador de empresa';

  @override
  String get modelsRoleAdmin => 'Administrador';

  @override
  String get modelsJobAwaitingPayment => 'Pendiente de pago';

  @override
  String get modelsJobEscrowFunded => 'Depósito en garantía realizado';

  @override
  String get modelsJobAssigned => 'Asignado';

  @override
  String get modelsJobInProgress => 'En curso';

  @override
  String get modelsJobEvidenceSubmitted => 'Evidencias enviadas';

  @override
  String get modelsJobCompleted => 'Completado';

  @override
  String get modelsJobPaidOut => 'Pagado';

  @override
  String get modelsJobDisputed => 'En disputa';

  @override
  String get modelsJobRefunded => 'Reembolsado';

  @override
  String get modelsJobCancelled => 'Cancelado';

  @override
  String get modelsQuotationAwaitingDecision => 'Pendiente de decisión';

  @override
  String get modelsQuotationAccepted => 'Aceptado';

  @override
  String get modelsQuotationDeclined => 'Rechazado';

  @override
  String get modelsQuotationWithdrawn => 'Retirado';

  @override
  String get modelsAppealUnderReview => 'En revisión';

  @override
  String get modelsAppealReviewRemoved => 'Reseña eliminada';

  @override
  String get modelsAppealDismissed => 'Desestimada';

  @override
  String get modelsAssetDispatch => 'Intervención';

  @override
  String get modelsAssetAnnualRecurring => 'Recurrente anual';

  @override
  String get modelsPeriodMonth => 'mes';

  @override
  String modelsPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '$count mes',
    );
    return '$_temp0';
  }

  @override
  String get modelsArtisanCompany => 'Empresa';

  @override
  String get notificationsTitle => 'Notificaciones';

  @override
  String get notificationsMarkAllRead => 'Marcar todo como leído';

  @override
  String get notificationsEmptyTitle => 'No hay notificaciones';

  @override
  String get notificationsEmptyMessage =>
      'Las novedades sobre sus trabajos y mensajes aparecerán aquí.';

  @override
  String get notificationsDelete => 'Eliminar';

  @override
  String get opportunitiesHello => 'Hola';

  @override
  String opportunitiesHelloName(String name) {
    return 'Hola, $name';
  }

  @override
  String get opportunitiesSubtitle => 'Oportunidades en mi ruta';

  @override
  String get opportunitiesNotifications => 'Notificaciones';

  @override
  String get opportunitiesFilterAll => 'Todas';

  @override
  String get opportunitiesAnnualRecurring => 'Anual recurrente';

  @override
  String get opportunitiesDispatch => 'Intervención';

  @override
  String get opportunitiesEmptyTitle => 'No hay oportunidades por ahora';

  @override
  String get opportunitiesEmptyMessage =>
      'Las nuevas solicitudes cerca de su ruta aparecerán aquí.';

  @override
  String get opportunitiesUrgencyLow => 'Baja';

  @override
  String get opportunitiesUrgencyMedium => 'Media';

  @override
  String get opportunitiesUrgencyHigh => 'Alta';

  @override
  String get plannerTitle => 'Planificador';

  @override
  String get plannerAddAsset => 'Añadir equipo';

  @override
  String get plannerEditAsset => 'Editar equipo';

  @override
  String get plannerEmptyTitle => 'Aún no hay equipos';

  @override
  String get plannerEmptyMessage =>
      'Añada su caldera, tejado o cualquier equipo para planificar inspecciones y recibir presupuestos.';

  @override
  String get plannerUncategorised => 'Sin categoría';

  @override
  String get plannerUrgency => 'Urgencia';

  @override
  String get plannerUrgencyHigh => 'Alta';

  @override
  String get plannerUrgencyMedium => 'Media';

  @override
  String get plannerUrgencyLow => 'Baja';

  @override
  String get plannerUrgencyHighTag => 'Urgencia alta';

  @override
  String get plannerUrgencyMediumTag => 'Urgencia media';

  @override
  String get plannerUrgencyLowTag => 'Urgencia baja';

  @override
  String get plannerKindAnnualRecurring => 'Anual recurrente';

  @override
  String get plannerKindAnnual => 'Anual';

  @override
  String get plannerKindDispatch => 'Intervención';

  @override
  String plannerOffersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count presupuestos',
      one: '1 presupuesto',
    );
    return '$_temp0';
  }

  @override
  String get plannerAssetName => 'Nombre del equipo';

  @override
  String get plannerAssetNameRequired => 'El nombre del equipo es obligatorio';

  @override
  String get plannerAssetNameHint =>
      'p. ej. Caldera de gas, Tejado, Bomba de calor';

  @override
  String get plannerType => 'Tipo';

  @override
  String get plannerAnnualHelp =>
      'Inspección anual: le avisamos a usted y a los profesionales antes de la fecha.';

  @override
  String get plannerDispatchHelp =>
      'Solicitud puntual: los profesionales cercanos reciben el aviso ahora.';

  @override
  String get plannerMonth => 'Mes';

  @override
  String get plannerDay => 'Día';

  @override
  String get plannerChooseMonth => 'Elija un mes';

  @override
  String get plannerChooseDay => 'Elija un día';

  @override
  String get plannerCategory => 'Categoría';

  @override
  String get plannerChooseCategory => 'Elija una categoría';

  @override
  String get plannerCategoriesError => 'No se pudieron cargar las categorías.';

  @override
  String get plannerRetry => 'Reintentar';

  @override
  String get plannerDescription => 'Descripción';

  @override
  String get plannerDescriptionHint =>
      'Marca, modelo, antigüedad, qué hay que hacer...';

  @override
  String get plannerAddress => 'Dirección';

  @override
  String get plannerAddressHint => 'Calle, número, código postal, ciudad';

  @override
  String get plannerPhotos => 'Fotos';

  @override
  String get plannerAddPhoto => 'Añadir';

  @override
  String get plannerSaveChanges => 'Guardar cambios';

  @override
  String plannerMaxPhotos(int max) {
    return 'Puede añadir hasta $max fotos.';
  }

  @override
  String get plannerAssetUpdated => 'Equipo actualizado.';

  @override
  String get plannerAssetAdded =>
      'Equipo añadido. Los profesionales cercanos ya pueden enviarle presupuestos.';

  @override
  String get plannerPaymentConfirming =>
      'Pago recibido. Stripe lo está confirmando; su trabajo se actualizará en un momento.';

  @override
  String get plannerPaidMessage =>
      'Presupuesto aceptado y pagado. El dinero queda en depósito en garantía hasta que valide el trabajo.';

  @override
  String get plannerPaidTitle => 'Pagado';

  @override
  String get plannerPaymentCancelled =>
      'Presupuesto aceptado. El pago se canceló; puede pagar más tarde desde Actividad.';

  @override
  String get plannerPaymentFailedMessage =>
      'El pago ha fallado. Puede reintentarlo desde Actividad.';

  @override
  String get plannerPaymentFailedTitle => 'Pago fallido';

  @override
  String get plannerNoConversation =>
      'Ninguna conversación está vinculada a este presupuesto.';

  @override
  String get plannerDeleteTitle => '¿Eliminar equipo?';

  @override
  String plannerDeleteMessage(String name) {
    return 'Se eliminarán \"$name\" y sus solicitudes abiertas.';
  }

  @override
  String get plannerDelete => 'Eliminar';

  @override
  String get plannerAssetDeleted => 'Equipo eliminado.';

  @override
  String get plannerEdit => 'Editar';

  @override
  String get plannerTargetDate => 'Fecha prevista';

  @override
  String get plannerEveryYearOn => 'Cada año el';

  @override
  String get plannerStatus => 'Estado';

  @override
  String get plannerStatusOpen => 'Abierto';

  @override
  String get plannerStatusInProgress => 'En curso';

  @override
  String get plannerStatusClosed => 'Cerrado';

  @override
  String get plannerOffers => 'Presupuestos';

  @override
  String get plannerNoOffers =>
      'Aún no hay presupuestos. Los profesionales cercanos le enviarán uno pronto.';

  @override
  String plannerLabour(String hours, String rate) {
    return 'Mano de obra ($hours h × $rate)';
  }

  @override
  String get plannerParts => 'Piezas';

  @override
  String get plannerMaterials => 'Materiales';

  @override
  String get plannerSubtotal => 'Subtotal';

  @override
  String plannerVat(String rate) {
    return 'IVA $rate %';
  }

  @override
  String get plannerChat => 'Chat';

  @override
  String get plannerAcceptPay => 'Aceptar y pagar';

  @override
  String get plannerQuoteAwaiting => 'Pendiente de decisión';

  @override
  String get plannerQuoteAccepted => 'Aceptado';

  @override
  String get plannerQuoteDeclined => 'Rechazado';

  @override
  String get plannerQuoteWithdrawn => 'Retirado';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileMenuEditProfile => 'Editar perfil';

  @override
  String get profileMenuPassword => 'Contraseña';

  @override
  String get profileMenuMyRating => 'Mi valoración';

  @override
  String get profileMenuSubscription => 'Suscripción';

  @override
  String get profileMenuPayoutHistory => 'Historial de pagos';

  @override
  String get profileMenuRegionalSubsidy => 'Subvenciones regionales';

  @override
  String get profileMenuPrivacy => 'Privacidad y políticas';

  @override
  String get profileMenuSupport => 'Contactar con soporte';

  @override
  String get profileSupportEmailSubject => 'Soporte de Belwork';

  @override
  String get profileMenuDeleteAccount => 'Eliminar cuenta';

  @override
  String get profileLogOut => 'Cerrar sesión';

  @override
  String get profileLogOutConfirm => '¿Seguro que desea cerrar sesión?';

  @override
  String get profileDeleteDialogTitle => '¿Eliminar la cuenta?';

  @override
  String get profileDeleteDialogMessage =>
      'Esta acción no se puede deshacer. Su cuenta y sus datos personales se eliminarán de forma permanente.';

  @override
  String get profileDeleteConfirmButton => 'Eliminar';

  @override
  String get profileDeleteSuccess => 'Su cuenta ha sido eliminada';

  @override
  String get profileDeleteBeforeContinue => 'Antes de continuar';

  @override
  String get profileDeleteWarningProfile =>
      'Su perfil, fotos y datos personales se eliminarán de forma permanente.';

  @override
  String get profileDeleteWarningHistory =>
      'Su historial de trabajos, presupuestos y mensajes ya no estarán disponibles.';

  @override
  String get profileDeleteWarningSubscription =>
      'Cualquier suscripción activa será cancelada.';

  @override
  String get profileDeleteWarningPending =>
      'Los pagos pendientes o los trabajos abiertos pueden impedir la eliminación hasta que se resuelvan.';

  @override
  String get profileDeleteWarningUndone => 'Esta acción no se puede deshacer.';

  @override
  String profileDeleteTypeToConfirm(String word) {
    return 'Escriba $word para confirmar';
  }

  @override
  String get profileDeleteMyAccount => 'Eliminar mi cuenta';

  @override
  String get profilePayoutSetupFailed =>
      'No se pudo iniciar la configuración de pagos. Inténtelo de nuevo.';

  @override
  String get profileWithdrawTitle => 'Retirar ganancias';

  @override
  String profileWithdrawMessage(String amount) {
    return '¿Transferir $amount a su cuenta de pagos?';
  }

  @override
  String get profileWithdrawConfirm => 'Retirar';

  @override
  String get profileWithdrawSuccess => 'Retiro solicitado';

  @override
  String profileWithdrawAmount(String amount) {
    return 'Retirar $amount';
  }

  @override
  String get profilePayouts => 'Pagos';

  @override
  String get profilePayoutsEmptyTitle => 'Aún no hay pagos';

  @override
  String get profilePayoutsEmptyMessage => 'Sus pagos aparecerán aquí.';

  @override
  String get profileNetEarning => 'Ganancia neta';

  @override
  String get profilePending => 'Pendiente';

  @override
  String profilePaidJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trabajos pagados',
      one: '$count trabajo pagado',
    );
    return '$_temp0';
  }

  @override
  String profilePendingJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trabajos pendientes',
      one: '$count trabajo pendiente',
    );
    return '$_temp0';
  }

  @override
  String get profilePayoutFinishSetup =>
      'Termine de configurar su cuenta de pagos para recibir sus ganancias.';

  @override
  String get profilePayoutStartSetup =>
      'Configure una cuenta de pagos para recibir sus ganancias.';

  @override
  String get profileSetUpPayouts => 'Configurar pagos';

  @override
  String get profileMethodStandard => 'Estándar';

  @override
  String get profileMethodInstant => 'Instantáneo';

  @override
  String get profileStatusActive => 'Activa';

  @override
  String get profileStatusTrialing => 'En prueba';

  @override
  String get profileStatusPastDue => 'Vencida';

  @override
  String get profileStatusCanceled => 'Cancelado';

  @override
  String get profileStatusIncomplete => 'Incompleto';

  @override
  String get profileStatusUnpaid => 'No pagado';

  @override
  String get profileStatusPaid => 'Pagado';

  @override
  String get profileStatusInTransit => 'En tránsito';

  @override
  String get profileStatusFailed => 'Fallido';

  @override
  String get profileStatusProcessing => 'Procesando';

  @override
  String get profileStatusCompleted => 'Completado';

  @override
  String get profileStatusSucceeded => 'Realizado';

  @override
  String profileMaxChars(int max) {
    return 'Use como máximo $max caracteres';
  }

  @override
  String get profilePhotoUpdated => 'Foto de perfil actualizada';

  @override
  String get profilePhotoUploadFailed =>
      'No se pudo subir la foto. Inténtelo de nuevo.';

  @override
  String get profileUpdated => 'Perfil actualizado';

  @override
  String get profileTakePhoto => 'Tomar una foto';

  @override
  String get profileChooseFromGallery => 'Elegir de la galería';

  @override
  String get profileFullName => 'Nombre completo';

  @override
  String get profileFullNameHint => 'Su nombre completo';

  @override
  String get profilePhone => 'Teléfono';

  @override
  String get profileAddress => 'Dirección';

  @override
  String get profileAddressHint => 'Calle, número, ciudad';

  @override
  String get profileBio => 'Biografía';

  @override
  String get profileBioHint => 'Cuéntenos un poco sobre usted';

  @override
  String get profileSaveChanges => 'Guardar cambios';

  @override
  String get profileChooseReason => 'Elija un motivo';

  @override
  String get profileAppealSubmitted => 'Su apelación ha sido enviada';

  @override
  String get profileAppealReview => 'Apelar la reseña';

  @override
  String get profileAppealSheetSubtitle =>
      'Indíquenos por qué nuestro equipo debería revisar esta reseña.';

  @override
  String get profileReason => 'Motivo';

  @override
  String get profileDescriptionOptional => 'Descripción (opcional)';

  @override
  String get profileDescriptionHint => 'Añada detalles para el moderador';

  @override
  String get profileSubmitAppeal => 'Enviar apelación';

  @override
  String get profileAppeals => 'Apelaciones';

  @override
  String get profileAppealAction => 'Apelar';

  @override
  String profileAppealStatusChip(String status) {
    return 'Apelación: $status';
  }

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reseñas',
      one: '$count reseña',
    );
    return '$_temp0';
  }

  @override
  String get profileReviewsEmptyTitle => 'Aún no hay reseñas';

  @override
  String get profileReviewsEmptyMessage =>
      'Aquí aparecen las reseñas de los trabajos completados.';

  @override
  String get profileAppealStatusOpen => 'En revisión';

  @override
  String get profileAppealStatusRemoved => 'Reseña eliminada';

  @override
  String get profileAppealStatusDismissed => 'Desestimada';

  @override
  String get profileReasonFalseReview => 'Reseña falsa';

  @override
  String get profileReasonAbuse => 'Abuso';

  @override
  String get profileReasonOffTopic => 'Fuera de tema';

  @override
  String get profileReasonMisleading => 'Engañosa';

  @override
  String get profileReasonPolicyViolation => 'Infracción de las normas';

  @override
  String get profileReasonSpam => 'Spam';

  @override
  String get profileReasonMistake => 'Error';

  @override
  String get profileReasonOther => 'Otro';

  @override
  String get profileAppealStatusTitle => 'Estado de las apelaciones';

  @override
  String get profileAppealsEmptyTitle => 'No hay apelaciones';

  @override
  String get profileAppealsEmptyMessage =>
      'Aquí aparecen las apelaciones que envía sobre reseñas.';

  @override
  String get profileReviewLabel => 'Reseña';

  @override
  String profileReviewWithCode(String code) {
    return 'Reseña $code';
  }

  @override
  String get profileCurrentPasswordRequired =>
      'La contraseña actual es obligatoria';

  @override
  String get profilePasswordSameAsCurrent =>
      'Elija una contraseña distinta de la actual';

  @override
  String get profilePasswordChanged => 'Su contraseña ha sido cambiada';

  @override
  String get profileTempPasswordNotice =>
      'Ha iniciado sesión con una contraseña temporal. Elija una nueva contraseña para continuar. Introduzca la contraseña temporal como contraseña actual.';

  @override
  String get profileCurrentPassword => 'Contraseña actual';

  @override
  String get profileCurrentPasswordHint => 'Introduzca su contraseña actual';

  @override
  String get profileNewPassword => 'Nueva contraseña';

  @override
  String get profileNewPasswordHint => 'Al menos 8 caracteres';

  @override
  String get profileConfirmNewPassword => 'Confirmar nueva contraseña';

  @override
  String get profileConfirmNewPasswordHint => 'Repita la nueva contraseña';

  @override
  String get profileUpdatePassword => 'Actualizar contraseña';

  @override
  String get profileNoPolicy => 'Aún no se ha publicado ninguna política';

  @override
  String get profilePrivacyPolicy => 'Política de privacidad';

  @override
  String profileLastUpdated(String date) {
    return 'Última actualización: $date';
  }

  @override
  String get profileRegionAll => 'Todas';

  @override
  String get profileRegionBrussels => 'Bruselas';

  @override
  String get profileRegionFlanders => 'Flandes';

  @override
  String get profileRegionWallonia => 'Valonia';

  @override
  String get profileSubsidiesEmptyTitle => 'No se encontraron subvenciones';

  @override
  String get profileSubsidiesEmptyMessage => 'Pruebe otra región.';

  @override
  String profileUpTo(String amount) {
    return 'Hasta $amount';
  }

  @override
  String get profileLearnMore => 'Más información';

  @override
  String profileSubscribedTo(String name) {
    return 'Ahora está suscrito a $name';
  }

  @override
  String get profilePaymentCancelled => 'Pago cancelado';

  @override
  String get profilePaymentFailed => 'El pago ha fallado. Inténtelo de nuevo.';

  @override
  String get profileCancelSubscription => 'Cancelar suscripción';

  @override
  String get profileCancelSubscriptionMessage =>
      'Su plan seguirá activo hasta el final del periodo actual y después no se renovará.';

  @override
  String get profileKeepPlan => 'Mantener plan';

  @override
  String get profileSubscriptionEnding =>
      'Su suscripción finalizará al final del periodo';

  @override
  String get profileSubscriptionsUnavailable =>
      'Las suscripciones no están disponibles en este momento. Todas las funciones son gratuitas.';

  @override
  String get profilePlans => 'Planes';

  @override
  String get profileNoPlans => 'No hay planes disponibles.';

  @override
  String get profileCurrentPlan => 'Plan actual';

  @override
  String get profilePlanPremium => 'Premium';

  @override
  String get profilePlanFree => 'Gratis';

  @override
  String profileEndsOn(String date) {
    return 'Finaliza el $date (no se renovará)';
  }

  @override
  String profileRenewsOn(String date) {
    return 'Se renueva el $date';
  }

  @override
  String profileUpToAssets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hasta $count equipos',
      one: 'Hasta $count equipo',
    );
    return '$_temp0';
  }

  @override
  String profileMessagesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes al día',
      one: '$count mensaje al día',
    );
    return '$_temp0';
  }

  @override
  String get profileStatusCurrent => 'Actual';

  @override
  String get profileSubscribe => 'Suscribirse';

  @override
  String get profilePeriodMonth => 'mes';

  @override
  String profilePeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '$count mes',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Conectando habilidades, generando confianza';
}

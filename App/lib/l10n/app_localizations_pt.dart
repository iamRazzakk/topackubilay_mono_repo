// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get activityTitle => 'Atividade';

  @override
  String get activityFilterAll => 'Todos';

  @override
  String get activityFilterAwaitingPayment => 'Aguardando pagamento';

  @override
  String get activityFilterInProgress => 'Em andamento';

  @override
  String get activityFilterCompleted => 'Concluídos';

  @override
  String get activityEmptyTitle => 'Ainda não há serviços';

  @override
  String get activityEmptyMessage =>
      'Aceite o orçamento de um profissional e os seus serviços aparecerão aqui.';

  @override
  String get activityProvider => 'Profissional';

  @override
  String get activityPayNow => 'Pagar agora';

  @override
  String get activityPaymentProcessingMessage =>
      'Pagamento recebido. A Stripe está a confirmá-lo; o seu serviço será atualizado em breve.';

  @override
  String get activityPaymentProcessingTitle => 'A processar';

  @override
  String get activityPaymentPaidMessage =>
      'Pagamento recebido. O dinheiro está guardado em segurança em custódia.';

  @override
  String get activityPaymentPaidTitle => 'Pago';

  @override
  String get activityPaymentCancelled =>
      'Pagamento cancelado. Pode pagar mais tarde em Atividade.';

  @override
  String get activityPaymentFailedMessage =>
      'O pagamento falhou. Tente novamente.';

  @override
  String get activityPaymentFailedTitle => 'Falha no pagamento';

  @override
  String get activityJobNotFound => 'Não foi possível encontrar este serviço.';

  @override
  String get activityValidateDialogTitle => 'Validar e libertar o pagamento?';

  @override
  String get activityValidateDialogMessage =>
      'O dinheiro em custódia será libertado para o profissional. Esta ação não pode ser anulada.';

  @override
  String get activityReleasePayment => 'Libertar pagamento';

  @override
  String get activityWorkValidated =>
      'Trabalho validado. O pagamento foi libertado para o profissional.';

  @override
  String get activityRevisionDialogTitle => 'Pedir uma revisão';

  @override
  String get activityRevisionDialogHint => 'Explique o que ainda falta fazer';

  @override
  String get activitySend => 'Enviar';

  @override
  String get activityRevisionRequested =>
      'Revisão pedida. O profissional foi notificado.';

  @override
  String get activityDisputeDialogTitle => 'Abrir uma disputa';

  @override
  String get activityDisputeDialogHint =>
      'Descreva o problema (pelo menos 3 caracteres)';

  @override
  String get activityOpenDispute => 'Abrir disputa';

  @override
  String get activityDisputeTooShort =>
      'Descreva o problema com pelo menos 3 caracteres.';

  @override
  String get activityDisputeOpened =>
      'Disputa aberta. A nossa equipa vai analisá-la e entrar em contacto consigo.';

  @override
  String get activityCancelDialogTitle => 'Cancelar este serviço?';

  @override
  String get activityCancelDialogMessage =>
      'O serviço será cancelado e o profissional notificado. Esta ação não pode ser anulada.';

  @override
  String get activityCancelJob => 'Cancelar serviço';

  @override
  String get activityKeep => 'Manter';

  @override
  String get activityJobCancelled => 'O serviço foi cancelado.';

  @override
  String get activityInvoiceOpenFailed => 'Não foi possível abrir a fatura.';

  @override
  String get activityReviewThanks => 'Obrigado pela sua avaliação!';

  @override
  String get activityTaskEvidenceTitle => 'Comprovativos do trabalho';

  @override
  String get activityEvidence => 'Comprovativos';

  @override
  String get activityNoEvidence => 'Ainda não foram enviados comprovativos.';

  @override
  String get activityWorkSummary => 'Resumo do trabalho';

  @override
  String get activityNoSummary => 'Nenhum resumo fornecido.';

  @override
  String get activityNote => 'Nota';

  @override
  String activitySubmittedAt(String date) {
    return 'Enviado em $date';
  }

  @override
  String get activityRevisionHistory => 'Histórico de revisões';

  @override
  String get activityValidateButton => 'Validar e libertar o pagamento';

  @override
  String get activityRequestRevision => 'Pedir revisão';

  @override
  String get activityWorkDetailsTitle => 'Detalhes do serviço';

  @override
  String get activityAmount => 'Montante';

  @override
  String get activitySubtotal => 'Subtotal';

  @override
  String get activityVat => 'IVA';

  @override
  String get activityTotal => 'Total';

  @override
  String get activityEscrowTracker => 'Acompanhamento da custódia';

  @override
  String activityPayAmount(String amount) {
    return 'Pagar $amount';
  }

  @override
  String get activityReviewEvidence => 'Rever comprovativos';

  @override
  String get activityLeaveReview => 'Deixar uma avaliação';

  @override
  String get activityDownloadInvoice => 'Transferir fatura';

  @override
  String get activityOpenChat => 'Abrir conversa';

  @override
  String get activityCategory => 'Categoria';

  @override
  String get activityAddress => 'Morada';

  @override
  String get activityScheduled => 'Agendado';

  @override
  String get activityCreated => 'Criado';

  @override
  String get activityCompletedOn => 'Concluído';

  @override
  String activityStepOf(int step, int total, String label) {
    return 'Passo $step de $total · $label';
  }

  @override
  String get activityStatusAwaitingPayment => 'Aguardando pagamento';

  @override
  String get activityStatusEscrowFunded => 'Custódia financiada';

  @override
  String get activityStatusAssigned => 'Atribuído';

  @override
  String get activityStatusInProgress => 'Em andamento';

  @override
  String get activityStatusEvidenceSubmitted => 'Comprovativos enviados';

  @override
  String get activityStatusCompleted => 'Concluído';

  @override
  String get activityStatusPaidOut => 'Pago';

  @override
  String get activityStatusDisputed => 'Em disputa';

  @override
  String get activityStatusRefunded => 'Reembolsado';

  @override
  String get activityStatusCancelled => 'Cancelado';

  @override
  String get activityRateTitle => 'Avalie o trabalho';

  @override
  String get activityChooseRating => 'Escolha uma classificação';

  @override
  String get activityReviewHint =>
      'Conte a sua experiência a outros (opcional)';

  @override
  String get activitySubmit => 'Enviar';

  @override
  String get agendaTitlePlanner => 'Agenda';

  @override
  String get agendaTitleAssigned => 'Serviços atribuídos';

  @override
  String get agendaSegmentUpcoming => 'Próximos';

  @override
  String get agendaSegmentInProgress => 'Em curso';

  @override
  String get agendaSegmentReview => 'Em revisão';

  @override
  String get agendaSegmentDone => 'Concluídos';

  @override
  String get agendaEmptyUpcoming => 'Sem serviços próximos';

  @override
  String get agendaEmptyInProgress => 'Sem serviços em curso';

  @override
  String get agendaEmptyReview => 'Sem serviços em revisão';

  @override
  String get agendaEmptyDone => 'Sem serviços concluídos';

  @override
  String get agendaEmptyMessage =>
      'Os serviços aparecerão aqui quando chegarem a esta etapa.';

  @override
  String get agendaStartJob => 'Iniciar serviço';

  @override
  String agendaStartJobMessage(String title) {
    return 'Iniciar \"$title\" agora? O cliente será notificado de que o trabalho começou.';
  }

  @override
  String get agendaStart => 'Iniciar';

  @override
  String get agendaJobStarted => 'Serviço iniciado';

  @override
  String get agendaMap => 'Mapa';

  @override
  String get agendaChat => 'Chat';

  @override
  String get agendaSubmitEvidence => 'Enviar comprovativos';

  @override
  String get agendaJobNotFound => 'Não foi possível encontrar este serviço.';

  @override
  String agendaMaxPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pode adicionar até $count fotografias.',
      one: 'Pode adicionar até $count fotografia.',
    );
    return '$_temp0';
  }

  @override
  String get agendaWaitUploads =>
      'Aguarde até que todas as fotografias sejam carregadas.';

  @override
  String get agendaUploadsFailed =>
      'Algumas fotografias não foram carregadas. Toque nelas para tentar novamente ou remova-as.';

  @override
  String get agendaEvidenceSubmitted =>
      'Comprovativos enviados. O cliente irá rever o seu trabalho.';

  @override
  String get agendaEvidenceTitle => 'Comprovativos do serviço';

  @override
  String get agendaEvidenceLocked =>
      'Os comprovativos só podem ser enviados enquanto o serviço estiver em curso.';

  @override
  String get agendaRevisionRequests => 'Pedidos de revisão';

  @override
  String get agendaSubmittedReport => 'Relatório enviado';

  @override
  String get agendaSummary => 'Resumo';

  @override
  String get agendaNote => 'Nota';

  @override
  String get agendaFormTitle => 'Concluir e enviar comprovativos';

  @override
  String get agendaSummaryHint => 'O que foi feito?';

  @override
  String get agendaNoteOptional => 'Nota (opcional)';

  @override
  String get agendaNoteHint => 'O que o cliente deve saber';

  @override
  String get agendaPhotos => 'Fotografias';

  @override
  String agendaUploadingProgress(int uploading, int total) {
    return 'A carregar $uploading de $total…';
  }

  @override
  String get agendaSaveReport => 'Guardar relatório';

  @override
  String get agendaAddPhoto => 'Adicionar';

  @override
  String get agendaTakePhoto => 'Tirar uma fotografia';

  @override
  String get agendaChooseGallery => 'Escolher da galeria';

  @override
  String get artisanTitle => 'Profissionais';

  @override
  String get artisanFilterAll => 'Todos';

  @override
  String get artisanFilterTechnicians => 'Técnicos';

  @override
  String get artisanFilterCompanies => 'Empresas';

  @override
  String get artisanEmptyTitle => 'Nenhum profissional encontrado';

  @override
  String get artisanEmptyMessage =>
      'Ainda não há técnicos nem empresas disponíveis aqui.';

  @override
  String get artisanChat => 'Conversar';

  @override
  String artisanJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serviços',
      one: '1 serviço',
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
  String get artisanChatRequestQuote => 'Conversar e pedir orçamento';

  @override
  String get artisanNoProjects => 'Ainda sem projetos';

  @override
  String get artisanNoReviews => 'Ainda sem avaliações';

  @override
  String get artisanHoursAlways => 'Sempre';

  @override
  String get artisanInQueue => 'Em fila';

  @override
  String get artisanProjectsDone => 'Projetos concluídos';

  @override
  String get artisanOpenHours => 'Horário';

  @override
  String get artisanPriceFromLabel => 'Preço desde';

  @override
  String get artisanDispatchZone => 'Zona de intervenção';

  @override
  String get artisanDistance => 'Distância';

  @override
  String get artisanPhone => 'Telefone';

  @override
  String get artisanEmail => 'E-mail';

  @override
  String get artisanTabServices => 'Serviços';

  @override
  String get artisanTabOldProjects => 'Projetos anteriores';

  @override
  String get artisanTabReviews => 'Avaliações';

  @override
  String get artisanNoServices => 'Nenhum serviço indicado';

  @override
  String get artisanEmergency => 'Urgência';

  @override
  String get artisanRegular => 'Normal';

  @override
  String get artisanFromLower => 'desde';

  @override
  String artisanCompletedOn(String date) {
    return 'Concluído a $date';
  }

  @override
  String get artisanViewDetails => 'Ver detalhes';

  @override
  String get artisanProjectDetails => 'Detalhes do projeto';

  @override
  String get artisanProjectNotFound => 'Projeto não encontrado';

  @override
  String get artisanProjectUnavailable =>
      'Este projeto já não está disponível.';

  @override
  String get artisanStart => 'Início';

  @override
  String get artisanEnd => 'Fim';

  @override
  String get artisanCustomerReview => 'Avaliação do cliente';

  @override
  String get artisanStatusCompleted => 'Concluído';

  @override
  String get artisanStatusPaidOut => 'Pago';

  @override
  String get artisanProfileUnavailable => 'Este perfil não está disponível.';

  @override
  String get artisanClose => 'Fechar';

  @override
  String get authChooseRoleTitle => 'Escolha o seu perfil';

  @override
  String get authChooseRoleSubtitle => 'Como vai utilizar o Belwork?';

  @override
  String get authRoleCustomer => 'Cliente';

  @override
  String get authRoleCustomerSubtitle => 'Encontre profissionais de confiança';

  @override
  String get authRoleTechnician => 'Técnico';

  @override
  String get authRoleTechnicianSubtitle => 'Serviços perto de si';

  @override
  String get authForgotPasswordTitle => 'Esqueceu-se da palavra-passe?';

  @override
  String get authForgotPasswordSubtitle =>
      'Introduza o seu e-mail e enviaremos um código de 6 dígitos.';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authSendCode => 'Enviar código';

  @override
  String get authLoginTitle => 'Bem-vindo de volta';

  @override
  String get authLoginSubtitle => 'Inicie sessão para continuar';

  @override
  String get authPassword => 'Palavra-passe';

  @override
  String get authRememberMe => 'Lembrar-me';

  @override
  String get authSignIn => 'Iniciar sessão';

  @override
  String get authNoAccount => 'Não tem conta?';

  @override
  String get authSignUp => 'Registar-se';

  @override
  String get authPrivacyPolicies => 'Privacidade e políticas';

  @override
  String get authResetPasswordTitle => 'Redefinir palavra-passe';

  @override
  String authResetPasswordSubtitle(String email) {
    return 'Introduza o código enviado para $email e escolha uma nova palavra-passe.';
  }

  @override
  String get authVerificationCode => 'Código de verificação';

  @override
  String get authNewPassword => 'Nova palavra-passe';

  @override
  String get authConfirmNewPassword => 'Confirme a nova palavra-passe';

  @override
  String authResendCodeIn(int seconds) {
    return 'Reenviar código em $seconds s';
  }

  @override
  String get authResendCode => 'Reenviar código';

  @override
  String get authApplicationRejected => 'Candidatura rejeitada';

  @override
  String get authAccountUnderReview => 'Conta em análise';

  @override
  String get authApplicationNotApproved =>
      'A sua candidatura como técnico não foi aprovada.';

  @override
  String authUnderReviewMessage(String name) {
    return 'Obrigado por se registar, $name! A nossa equipa está a verificar o seu número de IVA e o documento CBE. Poderá utilizar o Belwork assim que a sua conta for aprovada.';
  }

  @override
  String authRejectionReason(String reason) {
    return 'Motivo: $reason';
  }

  @override
  String get authCheckStatus => 'Verificar estado';

  @override
  String get authLogOut => 'Terminar sessão';

  @override
  String get authRegisterTitle => 'Criar uma conta';

  @override
  String get authRegisterTechnicianSubtitle =>
      'Conta de técnico — analisada pela nossa equipa antes da ativação';

  @override
  String get authRegisterCustomerSubtitle => 'Conta de cliente';

  @override
  String get authCorporateEmail => 'E-mail profissional';

  @override
  String get authFullName => 'Nome completo';

  @override
  String get authFullNameHint => 'Maria Silva';

  @override
  String get authCorporateVat => 'NIF/IVA da empresa';

  @override
  String get authCbeRequirement => 'Requisito de segurança CBE';

  @override
  String get authCbeUpload =>
      'Carregar documento CBE (PDF ou imagem, máx. 10 MB)';

  @override
  String get authCbeRequired => 'O documento CBE é obrigatório';

  @override
  String get authPasswordHint => 'Pelo menos 8 caracteres';

  @override
  String get authConfirmPassword => 'Confirme a palavra-passe';

  @override
  String get authConfirmPasswordHint => 'Repita a palavra-passe';

  @override
  String get authCreateAccountButton => 'Criar uma conta';

  @override
  String get authHaveAccount => 'Já tem conta?';

  @override
  String get authCodeResent => 'Foi enviado um novo código para o seu e-mail.';

  @override
  String get authPasswordUpdated =>
      'Palavra-passe atualizada. Inicie sessão com a nova palavra-passe.';

  @override
  String get authAccountApproved => 'A sua conta foi aprovada. Bem-vindo!';

  @override
  String get authApplicationRejectedInfo => 'A sua candidatura foi rejeitada.';

  @override
  String get authStillUnderReview => 'A sua conta ainda está em análise.';

  @override
  String get authFileReadError =>
      'Não foi possível ler este ficheiro. Experimente outro.';

  @override
  String get authFileTooLarge => 'O ficheiro é demasiado grande (máx. 10 MB).';

  @override
  String authCbeUploadFailed(String error) {
    return 'Conta criada, mas não foi possível carregar o documento CBE: $error';
  }

  @override
  String get chatMessagesTitle => 'Mensagens';

  @override
  String get chatListEmptyTitle => 'Ainda não há conversas';

  @override
  String get chatListEmptyMessage =>
      'As suas conversas com clientes e técnicos aparecerão aqui.';

  @override
  String get chatTyping => 'a escrever…';

  @override
  String get chatConversationFallback => 'Conversa';

  @override
  String get chatNoMessagesYet => 'Ainda não há mensagens';

  @override
  String get chatEmptyMessage => 'Diga olá para iniciar a conversa.';

  @override
  String get chatAttachment => 'Anexo';

  @override
  String get chatPhoto => 'Foto';

  @override
  String chatPreviewQuotation(String title) {
    return 'Orçamento: $title';
  }

  @override
  String get chatPhotoLibrary => 'Galeria de fotos';

  @override
  String get chatTakePhoto => 'Tirar uma foto';

  @override
  String get chatAttachPhoto => 'Anexar foto';

  @override
  String get chatSendQuotation => 'Enviar orçamento';

  @override
  String get chatMessageHint => 'Escreva uma mensagem…';

  @override
  String get chatFileCannotOpen => 'Não é possível abrir este ficheiro.';

  @override
  String get chatPaymentConfirming =>
      'Pagamento recebido. A Stripe está a confirmá-lo; o seu serviço será atualizado em instantes.';

  @override
  String get chatPaymentBooked =>
      'Pagamento recebido. O seu serviço está reservado.';

  @override
  String get chatQuotationAcceptedPayLater =>
      'Orçamento aceite. Pode concluir o pagamento a partir da sua atividade.';

  @override
  String get chatPaymentFailed =>
      'O pagamento falhou. Tente novamente a partir da sua atividade.';

  @override
  String get chatDeclineTitle => 'Recusar o orçamento?';

  @override
  String chatDeclineMessage(String title) {
    return 'O técnico será informado de que recusou \"$title\".';
  }

  @override
  String get chatDecline => 'Recusar';

  @override
  String get chatQuotationDeclined => 'Orçamento recusado.';

  @override
  String get chatWithdrawTitle => 'Retirar o orçamento?';

  @override
  String chatWithdrawMessage(String title) {
    return 'O cliente deixará de poder aceitar \"$title\".';
  }

  @override
  String get chatWithdraw => 'Retirar';

  @override
  String get chatQuotationWithdrawn => 'Orçamento retirado.';

  @override
  String get chatQuotationSent => 'Orçamento enviado.';

  @override
  String get chatTitleRequired => 'O título é obrigatório';

  @override
  String get chatHoursRequired => 'As horas de trabalho são obrigatórias';

  @override
  String get chatHoursMin => 'As horas de trabalho devem ser pelo menos 0,25';

  @override
  String get chatRateRequired => 'O valor por hora é obrigatório';

  @override
  String get chatRateMin => 'O valor por hora deve ser pelo menos 0';

  @override
  String get chatAmountMin => 'O valor deve ser pelo menos 0';

  @override
  String get chatEnterNumber => 'Introduza um número';

  @override
  String chatLabourLine(String hours, String rate) {
    return 'Mão de obra ($hours h × $rate)';
  }

  @override
  String get chatLabour => 'Mão de obra';

  @override
  String get chatParts => 'Peças';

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
  String get chatAcceptAndPay => 'Aceitar e pagar';

  @override
  String get chatStatusSent => 'A aguardar decisão';

  @override
  String get chatStatusAccepted => 'Aceite';

  @override
  String get chatStatusDeclined => 'Recusado';

  @override
  String get chatStatusWithdrawn => 'Retirado';

  @override
  String get chatQuoteTitleLabel => 'Título';

  @override
  String get chatQuoteTitleHint => 'ex.: Reparação de caldeira';

  @override
  String get chatQuoteDescriptionLabel => 'Descrição (opcional)';

  @override
  String get chatQuoteDescriptionHint => 'O que o trabalho inclui';

  @override
  String get chatQuoteHoursLabel => 'Horas de trabalho';

  @override
  String get chatQuoteRateLabel => 'Valor por hora (€)';

  @override
  String get chatQuotePartsLabel => 'Peças (€)';

  @override
  String get chatQuoteMaterialLabel => 'Material (€)';

  @override
  String get chatQuoteFinalTotalNote =>
      'O total final é calculado pela Belwork quando o orçamento é enviado.';

  @override
  String get chatCloseImage => 'Fechar';

  @override
  String get commonContinue => 'Continuar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonRetry => 'Tentar novamente';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDismiss => 'Fechar';

  @override
  String get languageTitle => 'Escolha o seu idioma';

  @override
  String get languageSubtitle => 'Pode alterá-lo mais tarde no seu perfil.';

  @override
  String get languageMenu => 'Idioma';

  @override
  String get languageSaved => 'Idioma atualizado';

  @override
  String get coreAppTagline => 'Ligando competências, construindo confiança';

  @override
  String get coreGenericError => 'Algo correu mal. Tente novamente.';

  @override
  String get coreNoInternet =>
      'Sem ligação à internet. Verifique a sua rede e tente novamente.';

  @override
  String get coreSessionExpired =>
      'A sua sessão expirou. Inicie sessão novamente.';

  @override
  String get coreRetry => 'Tentar novamente';

  @override
  String get coreGoHome => 'Ir para o início';

  @override
  String get coreSubmit => 'Enviar';

  @override
  String get coreSeeAll => 'Ver tudo';

  @override
  String get coreConfirm => 'Confirmar';

  @override
  String get coreAppealFalseReview => 'Avaliação falsa';

  @override
  String get coreAppealAbuse => 'Abuso';

  @override
  String get coreAppealOffTopic => 'Fora do tema';

  @override
  String get coreAppealMisleading => 'Enganador';

  @override
  String get coreAppealPolicyViolation => 'Violação das regras';

  @override
  String get coreAppealSpam => 'Spam';

  @override
  String get coreAppealMistake => 'Engano';

  @override
  String get coreAppealOther => 'Outro';

  @override
  String get coreNoConnectionTitle => 'Sem ligação';

  @override
  String get coreErrorNoInternetTitle => 'Sem ligação à internet';

  @override
  String get coreErrorTitle => 'Algo correu mal';

  @override
  String get coreEmptyTitle => 'Ainda não há nada aqui';

  @override
  String get coreFieldRequired => 'Este campo é obrigatório';

  @override
  String coreValidationLabelRequired(String label) {
    return '$label: campo obrigatório';
  }

  @override
  String get coreValidationEmailRequired => 'O e-mail é obrigatório';

  @override
  String get coreValidationEmailInvalid => 'Introduza um e-mail válido';

  @override
  String get coreValidationPasswordRequired => 'A palavra-passe é obrigatória';

  @override
  String coreValidationMinChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Use pelo menos $count caracteres',
      one: 'Use pelo menos $count carácter',
    );
    return '$_temp0';
  }

  @override
  String coreValidationMaxChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Use no máximo $count caracteres',
      one: 'Use no máximo $count carácter',
    );
    return '$_temp0';
  }

  @override
  String get coreValidationConfirmPassword => 'Confirme a sua palavra-passe';

  @override
  String get coreValidationPasswordsMismatch =>
      'As palavras-passe não coincidem';

  @override
  String get coreValidationFullNameRequired => 'O nome completo é obrigatório';

  @override
  String get coreValidationFullNameShort => 'Introduza o seu nome completo';

  @override
  String get coreValidationVatRequired =>
      'O número de IVA da empresa é obrigatório';

  @override
  String get coreValidationVatInvalid =>
      'Introduza um número de IVA válido, p. ex. BE0123456789';

  @override
  String get coreValidationPhoneRequired =>
      'O número de telefone é obrigatório';

  @override
  String get coreValidationPhoneInvalid =>
      'Introduza um número de telefone válido';

  @override
  String get coreValidationValue => 'Valor';

  @override
  String get coreValidationNumberInvalid => 'Introduza um número';

  @override
  String coreValidationMin(String label, String min) {
    return '$label: mínimo $min';
  }

  @override
  String coreValidationMax(String label, String max) {
    return '$label: máximo $max';
  }

  @override
  String get coreValidationOtp => 'Introduza o código de 6 dígitos';

  @override
  String get corePaymentsNotConfigured =>
      'Os pagamentos ainda não estão configurados. Tente novamente mais tarde.';

  @override
  String get corePaymentFailed => 'O pagamento falhou.';

  @override
  String get corePaymentFailedRetry => 'O pagamento falhou. Tente novamente.';

  @override
  String get corePaymentNotStarted =>
      'Não foi possível iniciar o pagamento. Tente novamente a partir do serviço.';

  @override
  String get corePhotoCameraDenied =>
      'Permita o acesso à câmara nas definições do telemóvel para adicionar fotos.';

  @override
  String get corePhotoGalleryDenied =>
      'Permita o acesso às fotos nas definições do telemóvel para adicionar fotos.';

  @override
  String get corePhotoCameraFailed => 'Não foi possível abrir a câmara.';

  @override
  String get corePhotoGalleryFailed => 'Não foi possível abrir a galeria.';

  @override
  String get coreLinkPhoneFailed =>
      'Não foi possível abrir a aplicação de telefone.';

  @override
  String get coreLinkFailed => 'Não foi possível abrir a ligação.';

  @override
  String coreHourly(String amount) {
    return '$amount/h';
  }

  @override
  String get coreYesterday => 'Ontem';

  @override
  String get coreJustNow => 'Agora mesmo';

  @override
  String coreMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count min',
    );
    return '$_temp0';
  }

  @override
  String coreHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count h',
    );
    return '$_temp0';
  }

  @override
  String coreDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count dias',
      one: 'há $count dia',
    );
    return '$_temp0';
  }

  @override
  String get customerProfileTitle => 'Perfil do cliente';

  @override
  String get customerProfileFallbackName => 'Cliente';

  @override
  String get customerProfileReviewsHeading => 'Avaliações sobre este cliente';

  @override
  String get customerProfileEmptyTitle => 'Ainda não há avaliações';

  @override
  String get customerProfileEmptyMessage =>
      'Outros profissionais ainda não avaliaram este cliente.';

  @override
  String get customerProfileChatQuote => 'Conversar e enviar orçamento';

  @override
  String get customerProfileNoRatings => 'Sem classificações';

  @override
  String get errorNoInternetTitle => 'Sem ligação à Internet';

  @override
  String get errorNoInternetMessage =>
      'Sem ligação à Internet. Verifique a sua rede e tente novamente.';

  @override
  String get errorRetry => 'Tentar novamente';

  @override
  String get errorGoHome => 'Ir para o início';

  @override
  String get errorNoDataTitle => 'Ups!';

  @override
  String get errorNoDataMessage => 'Ainda não há dados aqui.';

  @override
  String get errorNotFoundTitle => 'Não conseguimos encontrar esta página';

  @override
  String get errorNotFoundMessage =>
      'A página que procura foi movida ou já não existe.';

  @override
  String get homeAllServices => 'Todos os serviços';

  @override
  String get homeSearchServices => 'Pesquisar serviços';

  @override
  String get homeNoServices => 'Ainda não há serviços';

  @override
  String get homeNoMatchingServices => 'Nenhum serviço encontrado';

  @override
  String get homeTryAnotherSearch => 'Experimente outro termo de pesquisa.';

  @override
  String get homeEmptyMessage =>
      'As categorias e os profissionais aparecerão aqui.';

  @override
  String get homeGoodMorning => 'Bom dia';

  @override
  String get homeGoodAfternoon => 'Boa tarde';

  @override
  String get homeGoodEvening => 'Boa noite';

  @override
  String get homeWelcome => 'Bem-vindo';

  @override
  String homeHiName(String name) {
    return 'Olá, $name';
  }

  @override
  String get homeNotifications => 'Notificações';

  @override
  String get homeServiceCategories => 'Categorias de serviços';

  @override
  String get homeSeeAll => 'Ver tudo';

  @override
  String get homeRecommendedArtisans => 'Profissionais recomendados';

  @override
  String get homeViewAll => 'Ver todos';

  @override
  String get homeInquireQuote => 'Pedir orçamento';

  @override
  String get homeService247 => 'SERVIÇO 24/7';

  @override
  String get homeUrgentHelp => 'Precisa de ajuda urgente?';

  @override
  String get homeSosMessage =>
      'Envie um pedido SOS e os profissionais próximos responderão.';

  @override
  String get homeRequestDispatch => 'Pedir intervenção';

  @override
  String homeRatesFrom(String rate) {
    return 'A partir de $rate';
  }

  @override
  String get mainNavHome => 'Início';

  @override
  String get mainNavManage => 'Gerir';

  @override
  String get mainNavPlanner => 'Planeador';

  @override
  String get mainNavAgenda => 'Agenda';

  @override
  String get mainNavActivity => 'Atividade';

  @override
  String get mainNavChat => 'Chat';

  @override
  String get mainNavProfile => 'Perfil';

  @override
  String get manageTitle => 'Gerir';

  @override
  String get manageHoursTitle => 'Horário de trabalho';

  @override
  String get manageHoursSubtitle => 'Quando os clientes o podem reservar';

  @override
  String get manageOpens => 'Abertura';

  @override
  String get manageCloses => 'Encerramento';

  @override
  String get manageSaveHours => 'Guardar horário';

  @override
  String get manageZoneTitle => 'Zona de serviço';

  @override
  String get manageZoneSubtitle => 'Até onde se desloca para serviços';

  @override
  String manageDistanceKm(int km) {
    return '$km km';
  }

  @override
  String get manageSaveZone => 'Guardar zona';

  @override
  String get manageRouteTitle => 'Oportunidades no percurso';

  @override
  String get manageRouteSubtitle =>
      'Receba ofertas de serviços no seu percurso';

  @override
  String get manageRouteEnable => 'Ativar oportunidades no percurso';

  @override
  String get manageCategoriesTitle => 'Categorias';

  @override
  String get manageCategoriesSubtitle => 'Áreas em que trabalha';

  @override
  String get manageNoCategories => 'Sem categorias disponíveis.';

  @override
  String get manageSaveCategories => 'Guardar categorias';

  @override
  String get manageServicesTitle => 'Serviços';

  @override
  String get manageServicesSubtitle => 'Serviços com preço que oferece';

  @override
  String get manageNoServices =>
      'Ainda sem serviços. Adicione o seu primeiro serviço.';

  @override
  String get manageAddService => 'Adicionar serviço';

  @override
  String get manageEditService => 'Editar serviço';

  @override
  String get manageLevelRegular => 'Normal';

  @override
  String get manageLevelEmergency => 'Urgência';

  @override
  String get manageEdit => 'Editar';

  @override
  String get manageDelete => 'Eliminar';

  @override
  String get manageDeleteServiceTitle => 'Eliminar serviço';

  @override
  String manageDeleteServiceMessage(String name) {
    return 'Remover \"$name\" dos seus serviços?';
  }

  @override
  String get manageVerificationTitle => 'Verificação';

  @override
  String get manageVerificationSubtitle => 'IVA e registo no CBE';

  @override
  String get manageVatLabel => 'NIF/IVA da empresa';

  @override
  String get manageSaveVat => 'Guardar IVA';

  @override
  String get manageCbeDocument => 'Documento CBE';

  @override
  String get manageNoDocument => 'Nenhum documento carregado';

  @override
  String get manageUploadNew => 'Carregar novo';

  @override
  String get manageStatusVerified => 'Verificado';

  @override
  String get manageStatusBlocked => 'Bloqueado';

  @override
  String get manageStatusRejected => 'Rejeitado';

  @override
  String get manageStatusPending => 'Pendente';

  @override
  String get manageHoursInvalid =>
      'A hora de encerramento deve ser posterior à de abertura.';

  @override
  String get manageHoursSaved => 'Horário guardado';

  @override
  String get manageZoneSaved => 'Zona guardada';

  @override
  String get manageRouteSaved => 'Definição guardada';

  @override
  String get manageSelectCategory => 'Selecione pelo menos uma categoria.';

  @override
  String get manageCategoriesSaved => 'Categorias guardadas';

  @override
  String get manageServiceAdded => 'Serviço adicionado';

  @override
  String get manageServiceUpdated => 'Serviço atualizado';

  @override
  String get manageServiceRemoved => 'Serviço removido';

  @override
  String get manageVatRequired => 'O NIF/IVA da empresa é obrigatório.';

  @override
  String get manageVatSaved => 'NIF/IVA guardado';

  @override
  String get manageFilePickerError =>
      'Não foi possível abrir o seletor de ficheiros.';

  @override
  String get manageCbeUploaded => 'Documento CBE carregado';

  @override
  String get manageFileReadError =>
      'Não foi possível ler o ficheiro selecionado.';

  @override
  String get manageServiceName => 'Nome do serviço';

  @override
  String get manageServiceNameHint => 'ex. Manutenção de caldeira';

  @override
  String get managePriceLabel => 'Preço (€)';

  @override
  String get managePrice => 'Preço';

  @override
  String get manageLevel => 'Nível';

  @override
  String get manageSaveChanges => 'Guardar alterações';

  @override
  String get modelsRoleCustomer => 'Cliente';

  @override
  String get modelsRoleTechnician => 'Técnico';

  @override
  String get modelsRoleEmployee => 'Funcionário';

  @override
  String get modelsRoleCompanyAdmin => 'Administrador da empresa';

  @override
  String get modelsRoleAdmin => 'Administrador';

  @override
  String get modelsJobAwaitingPayment => 'A aguardar pagamento';

  @override
  String get modelsJobEscrowFunded => 'Custódia financiada';

  @override
  String get modelsJobAssigned => 'Atribuído';

  @override
  String get modelsJobInProgress => 'Em curso';

  @override
  String get modelsJobEvidenceSubmitted => 'Provas enviadas';

  @override
  String get modelsJobCompleted => 'Concluído';

  @override
  String get modelsJobPaidOut => 'Pago';

  @override
  String get modelsJobDisputed => 'Em disputa';

  @override
  String get modelsJobRefunded => 'Reembolsado';

  @override
  String get modelsJobCancelled => 'Cancelado';

  @override
  String get modelsQuotationAwaitingDecision => 'A aguardar decisão';

  @override
  String get modelsQuotationAccepted => 'Aceite';

  @override
  String get modelsQuotationDeclined => 'Recusado';

  @override
  String get modelsQuotationWithdrawn => 'Retirado';

  @override
  String get modelsAppealUnderReview => 'Em análise';

  @override
  String get modelsAppealReviewRemoved => 'Avaliação removida';

  @override
  String get modelsAppealDismissed => 'Rejeitado';

  @override
  String get modelsAssetDispatch => 'Intervenção';

  @override
  String get modelsAssetAnnualRecurring => 'Recorrente anual';

  @override
  String get modelsPeriodMonth => 'mês';

  @override
  String modelsPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '$count mês',
    );
    return '$_temp0';
  }

  @override
  String get modelsArtisanCompany => 'Empresa';

  @override
  String get notificationsTitle => 'Notificações';

  @override
  String get notificationsMarkAllRead => 'Marcar tudo como lido';

  @override
  String get notificationsEmptyTitle => 'Sem notificações';

  @override
  String get notificationsEmptyMessage =>
      'As atualizações sobre os seus serviços e mensagens aparecerão aqui.';

  @override
  String get notificationsDelete => 'Eliminar';

  @override
  String get opportunitiesHello => 'Olá';

  @override
  String opportunitiesHelloName(String name) {
    return 'Olá, $name';
  }

  @override
  String get opportunitiesSubtitle => 'Oportunidades no meu percurso';

  @override
  String get opportunitiesNotifications => 'Notificações';

  @override
  String get opportunitiesFilterAll => 'Todas';

  @override
  String get opportunitiesAnnualRecurring => 'Anual recorrente';

  @override
  String get opportunitiesDispatch => 'Intervenção';

  @override
  String get opportunitiesEmptyTitle => 'Sem oportunidades de momento';

  @override
  String get opportunitiesEmptyMessage =>
      'Os novos pedidos perto do seu percurso aparecerão aqui.';

  @override
  String get opportunitiesUrgencyLow => 'Baixa';

  @override
  String get opportunitiesUrgencyMedium => 'Média';

  @override
  String get opportunitiesUrgencyHigh => 'Alta';

  @override
  String get plannerTitle => 'Planeador';

  @override
  String get plannerAddAsset => 'Adicionar equipamento';

  @override
  String get plannerEditAsset => 'Editar equipamento';

  @override
  String get plannerEmptyTitle => 'Ainda sem equipamentos';

  @override
  String get plannerEmptyMessage =>
      'Adicione a sua caldeira, telhado ou qualquer equipamento para planear inspeções e receber orçamentos.';

  @override
  String get plannerUncategorised => 'Sem categoria';

  @override
  String get plannerUrgency => 'Urgência';

  @override
  String get plannerUrgencyHigh => 'Alta';

  @override
  String get plannerUrgencyMedium => 'Média';

  @override
  String get plannerUrgencyLow => 'Baixa';

  @override
  String get plannerUrgencyHighTag => 'Urgência alta';

  @override
  String get plannerUrgencyMediumTag => 'Urgência média';

  @override
  String get plannerUrgencyLowTag => 'Urgência baixa';

  @override
  String get plannerKindAnnualRecurring => 'Anual recorrente';

  @override
  String get plannerKindAnnual => 'Anual';

  @override
  String get plannerKindDispatch => 'Intervenção';

  @override
  String plannerOffersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orçamentos',
      one: '1 orçamento',
    );
    return '$_temp0';
  }

  @override
  String get plannerAssetName => 'Nome do equipamento';

  @override
  String get plannerAssetNameRequired => 'O nome do equipamento é obrigatório';

  @override
  String get plannerAssetNameHint =>
      'ex.: Caldeira a gás, Telhado, Bomba de calor';

  @override
  String get plannerType => 'Tipo';

  @override
  String get plannerAnnualHelp =>
      'Inspeção anual: lembramos a si e aos profissionais antes da data.';

  @override
  String get plannerDispatchHelp =>
      'Pedido pontual: os profissionais perto de si são notificados agora.';

  @override
  String get plannerMonth => 'Mês';

  @override
  String get plannerDay => 'Dia';

  @override
  String get plannerChooseMonth => 'Escolha um mês';

  @override
  String get plannerChooseDay => 'Escolha um dia';

  @override
  String get plannerCategory => 'Categoria';

  @override
  String get plannerChooseCategory => 'Escolha uma categoria';

  @override
  String get plannerCategoriesError =>
      'Não foi possível carregar as categorias.';

  @override
  String get plannerRetry => 'Tentar novamente';

  @override
  String get plannerDescription => 'Descrição';

  @override
  String get plannerDescriptionHint =>
      'Marca, modelo, idade, o que é preciso fazer...';

  @override
  String get plannerAddress => 'Morada';

  @override
  String get plannerAddressHint => 'Rua, número, código postal, cidade';

  @override
  String get plannerPhotos => 'Fotos';

  @override
  String get plannerAddPhoto => 'Adicionar';

  @override
  String get plannerSaveChanges => 'Guardar alterações';

  @override
  String plannerMaxPhotos(int max) {
    return 'Pode adicionar até $max fotos.';
  }

  @override
  String get plannerAssetUpdated => 'Equipamento atualizado.';

  @override
  String get plannerAssetAdded =>
      'Equipamento adicionado. Os profissionais perto de si já podem enviar orçamentos.';

  @override
  String get plannerPaymentConfirming =>
      'Pagamento recebido. A Stripe está a confirmá-lo; o seu serviço será atualizado em breve.';

  @override
  String get plannerPaidMessage =>
      'Orçamento aceite e pago. O dinheiro fica em custódia até validar o trabalho.';

  @override
  String get plannerPaidTitle => 'Pago';

  @override
  String get plannerPaymentCancelled =>
      'Orçamento aceite. O pagamento foi cancelado; pode pagar mais tarde em Atividade.';

  @override
  String get plannerPaymentFailedMessage =>
      'O pagamento falhou. Pode tentar novamente em Atividade.';

  @override
  String get plannerPaymentFailedTitle => 'Pagamento falhado';

  @override
  String get plannerNoConversation =>
      'Nenhuma conversa está associada a este orçamento.';

  @override
  String get plannerDeleteTitle => 'Eliminar equipamento?';

  @override
  String plannerDeleteMessage(String name) {
    return '\"$name\" e os pedidos em aberto serão removidos.';
  }

  @override
  String get plannerDelete => 'Eliminar';

  @override
  String get plannerAssetDeleted => 'Equipamento eliminado.';

  @override
  String get plannerEdit => 'Editar';

  @override
  String get plannerTargetDate => 'Data prevista';

  @override
  String get plannerEveryYearOn => 'Todos os anos a';

  @override
  String get plannerStatus => 'Estado';

  @override
  String get plannerStatusOpen => 'Aberto';

  @override
  String get plannerStatusInProgress => 'Em curso';

  @override
  String get plannerStatusClosed => 'Fechado';

  @override
  String get plannerOffers => 'Orçamentos';

  @override
  String get plannerNoOffers =>
      'Ainda sem orçamentos. Os profissionais perto de si vão enviar um em breve.';

  @override
  String plannerLabour(String hours, String rate) {
    return 'Mão de obra ($hours h × $rate)';
  }

  @override
  String get plannerParts => 'Peças';

  @override
  String get plannerMaterials => 'Materiais';

  @override
  String get plannerSubtotal => 'Subtotal';

  @override
  String plannerVat(String rate) {
    return 'IVA $rate%';
  }

  @override
  String get plannerChat => 'Conversar';

  @override
  String get plannerAcceptPay => 'Aceitar e pagar';

  @override
  String get plannerQuoteAwaiting => 'A aguardar decisão';

  @override
  String get plannerQuoteAccepted => 'Aceite';

  @override
  String get plannerQuoteDeclined => 'Recusado';

  @override
  String get plannerQuoteWithdrawn => 'Retirado';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileMenuEditProfile => 'Editar perfil';

  @override
  String get profileMenuPassword => 'Palavra-passe';

  @override
  String get profileMenuMyRating => 'A minha avaliação';

  @override
  String get profileMenuSubscription => 'Subscrição';

  @override
  String get profileMenuPayoutHistory => 'Histórico de pagamentos';

  @override
  String get profileMenuRegionalSubsidy => 'Subsídios regionais';

  @override
  String get profileMenuPrivacy => 'Privacidade e políticas';

  @override
  String get profileMenuSupport => 'Contactar o suporte';

  @override
  String get profileSupportEmailSubject => 'Suporte Belwork';

  @override
  String get profileMenuDeleteAccount => 'Eliminar conta';

  @override
  String get profileLogOut => 'Terminar sessão';

  @override
  String get profileLogOutConfirm =>
      'Tem a certeza de que pretende terminar sessão?';

  @override
  String get profileDeleteDialogTitle => 'Eliminar a conta?';

  @override
  String get profileDeleteDialogMessage =>
      'Esta ação não pode ser anulada. A sua conta e os seus dados pessoais serão eliminados permanentemente.';

  @override
  String get profileDeleteConfirmButton => 'Eliminar';

  @override
  String get profileDeleteSuccess => 'A sua conta foi eliminada';

  @override
  String get profileDeleteBeforeContinue => 'Antes de continuar';

  @override
  String get profileDeleteWarningProfile =>
      'O seu perfil, fotografias e dados pessoais serão eliminados permanentemente.';

  @override
  String get profileDeleteWarningHistory =>
      'O histórico de serviços, orçamentos e mensagens deixará de estar acessível.';

  @override
  String get profileDeleteWarningSubscription =>
      'Qualquer subscrição ativa será cancelada.';

  @override
  String get profileDeleteWarningPending =>
      'Pagamentos pendentes ou serviços em aberto podem impedir a eliminação até serem regularizados.';

  @override
  String get profileDeleteWarningUndone => 'Esta ação não pode ser anulada.';

  @override
  String profileDeleteTypeToConfirm(String word) {
    return 'Escreva $word para confirmar';
  }

  @override
  String get profileDeleteMyAccount => 'Eliminar a minha conta';

  @override
  String get profilePayoutSetupFailed =>
      'Não foi possível iniciar a configuração de pagamentos. Tente novamente.';

  @override
  String get profileWithdrawTitle => 'Levantar ganhos';

  @override
  String profileWithdrawMessage(String amount) {
    return 'Transferir $amount para a sua conta de pagamentos?';
  }

  @override
  String get profileWithdrawConfirm => 'Levantar';

  @override
  String get profileWithdrawSuccess => 'Levantamento solicitado';

  @override
  String profileWithdrawAmount(String amount) {
    return 'Levantar $amount';
  }

  @override
  String get profilePayouts => 'Pagamentos';

  @override
  String get profilePayoutsEmptyTitle => 'Ainda sem pagamentos';

  @override
  String get profilePayoutsEmptyMessage =>
      'Os seus pagamentos aparecerão aqui.';

  @override
  String get profileNetEarning => 'Ganho líquido';

  @override
  String get profilePending => 'Pendente';

  @override
  String profilePaidJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serviços pagos',
      one: '$count serviço pago',
    );
    return '$_temp0';
  }

  @override
  String profilePendingJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serviços pendentes',
      one: '$count serviço pendente',
    );
    return '$_temp0';
  }

  @override
  String get profilePayoutFinishSetup =>
      'Conclua a configuração da sua conta de pagamentos para receber os seus ganhos.';

  @override
  String get profilePayoutStartSetup =>
      'Configure uma conta de pagamentos para receber os seus ganhos.';

  @override
  String get profileSetUpPayouts => 'Configurar pagamentos';

  @override
  String get profileMethodStandard => 'Normal';

  @override
  String get profileMethodInstant => 'Imediato';

  @override
  String get profileStatusActive => 'Ativa';

  @override
  String get profileStatusTrialing => 'Em período experimental';

  @override
  String get profileStatusPastDue => 'Em atraso';

  @override
  String get profileStatusCanceled => 'Cancelado';

  @override
  String get profileStatusIncomplete => 'Incompleto';

  @override
  String get profileStatusUnpaid => 'Não pago';

  @override
  String get profileStatusPaid => 'Pago';

  @override
  String get profileStatusInTransit => 'Em trânsito';

  @override
  String get profileStatusFailed => 'Falhado';

  @override
  String get profileStatusProcessing => 'Em processamento';

  @override
  String get profileStatusCompleted => 'Concluído';

  @override
  String get profileStatusSucceeded => 'Concluído com êxito';

  @override
  String profileMaxChars(int max) {
    return 'Use no máximo $max caracteres';
  }

  @override
  String get profilePhotoUpdated => 'Fotografia de perfil atualizada';

  @override
  String get profilePhotoUploadFailed =>
      'Não foi possível carregar a fotografia. Tente novamente.';

  @override
  String get profileUpdated => 'Perfil atualizado';

  @override
  String get profileTakePhoto => 'Tirar uma fotografia';

  @override
  String get profileChooseFromGallery => 'Escolher da galeria';

  @override
  String get profileFullName => 'Nome completo';

  @override
  String get profileFullNameHint => 'O seu nome completo';

  @override
  String get profilePhone => 'Telefone';

  @override
  String get profileAddress => 'Morada';

  @override
  String get profileAddressHint => 'Rua, número, cidade';

  @override
  String get profileBio => 'Biografia';

  @override
  String get profileBioHint => 'Fale um pouco sobre si';

  @override
  String get profileSaveChanges => 'Guardar alterações';

  @override
  String get profileChooseReason => 'Escolha um motivo';

  @override
  String get profileAppealSubmitted => 'O seu recurso foi enviado';

  @override
  String get profileAppealReview => 'Recorrer da avaliação';

  @override
  String get profileAppealSheetSubtitle =>
      'Diga-nos porque é que a nossa equipa deve verificar esta avaliação.';

  @override
  String get profileReason => 'Motivo';

  @override
  String get profileDescriptionOptional => 'Descrição (opcional)';

  @override
  String get profileDescriptionHint => 'Adicione detalhes para o moderador';

  @override
  String get profileSubmitAppeal => 'Enviar recurso';

  @override
  String get profileAppeals => 'Recursos';

  @override
  String get profileAppealAction => 'Recorrer';

  @override
  String profileAppealStatusChip(String status) {
    return 'Recurso: $status';
  }

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avaliações',
      one: '$count avaliação',
    );
    return '$_temp0';
  }

  @override
  String get profileReviewsEmptyTitle => 'Ainda sem avaliações';

  @override
  String get profileReviewsEmptyMessage =>
      'As avaliações dos serviços concluídos aparecem aqui.';

  @override
  String get profileAppealStatusOpen => 'Em análise';

  @override
  String get profileAppealStatusRemoved => 'Avaliação removida';

  @override
  String get profileAppealStatusDismissed => 'Indeferido';

  @override
  String get profileReasonFalseReview => 'Avaliação falsa';

  @override
  String get profileReasonAbuse => 'Abuso';

  @override
  String get profileReasonOffTopic => 'Fora do tema';

  @override
  String get profileReasonMisleading => 'Enganadora';

  @override
  String get profileReasonPolicyViolation => 'Violação das regras';

  @override
  String get profileReasonSpam => 'Spam';

  @override
  String get profileReasonMistake => 'Erro';

  @override
  String get profileReasonOther => 'Outro';

  @override
  String get profileAppealStatusTitle => 'Estado dos recursos';

  @override
  String get profileAppealsEmptyTitle => 'Sem recursos';

  @override
  String get profileAppealsEmptyMessage =>
      'Os recursos que enviar sobre avaliações aparecem aqui.';

  @override
  String get profileReviewLabel => 'Avaliação';

  @override
  String profileReviewWithCode(String code) {
    return 'Avaliação $code';
  }

  @override
  String get profileCurrentPasswordRequired =>
      'A palavra-passe atual é obrigatória';

  @override
  String get profilePasswordSameAsCurrent =>
      'Escolha uma palavra-passe diferente da atual';

  @override
  String get profilePasswordChanged => 'A sua palavra-passe foi alterada';

  @override
  String get profileTempPasswordNotice =>
      'Iniciou sessão com uma palavra-passe temporária. Escolha uma nova palavra-passe para continuar. Introduza a palavra-passe temporária como palavra-passe atual.';

  @override
  String get profileCurrentPassword => 'Palavra-passe atual';

  @override
  String get profileCurrentPasswordHint =>
      'Introduza a sua palavra-passe atual';

  @override
  String get profileNewPassword => 'Nova palavra-passe';

  @override
  String get profileNewPasswordHint => 'Pelo menos 8 caracteres';

  @override
  String get profileConfirmNewPassword => 'Confirmar nova palavra-passe';

  @override
  String get profileConfirmNewPasswordHint => 'Repita a nova palavra-passe';

  @override
  String get profileUpdatePassword => 'Atualizar palavra-passe';

  @override
  String get profileNoPolicy => 'Ainda não há política publicada';

  @override
  String get profilePrivacyPolicy => 'Política de privacidade';

  @override
  String profileLastUpdated(String date) {
    return 'Última atualização: $date';
  }

  @override
  String get profileRegionAll => 'Todas';

  @override
  String get profileRegionBrussels => 'Bruxelas';

  @override
  String get profileRegionFlanders => 'Flandres';

  @override
  String get profileRegionWallonia => 'Valónia';

  @override
  String get profileSubsidiesEmptyTitle => 'Nenhum subsídio encontrado';

  @override
  String get profileSubsidiesEmptyMessage => 'Experimente outra região.';

  @override
  String profileUpTo(String amount) {
    return 'Até $amount';
  }

  @override
  String get profileLearnMore => 'Saber mais';

  @override
  String profileSubscribedTo(String name) {
    return 'Tem agora uma subscrição de $name';
  }

  @override
  String get profilePaymentCancelled => 'Pagamento cancelado';

  @override
  String get profilePaymentFailed => 'O pagamento falhou. Tente novamente.';

  @override
  String get profileCancelSubscription => 'Cancelar subscrição';

  @override
  String get profileCancelSubscriptionMessage =>
      'O seu plano mantém-se ativo até ao fim do período atual e depois não será renovado.';

  @override
  String get profileKeepPlan => 'Manter plano';

  @override
  String get profileSubscriptionEnding =>
      'A sua subscrição terminará no fim do período';

  @override
  String get profileSubscriptionsUnavailable =>
      'As subscrições não estão disponíveis de momento. Todas as funcionalidades são gratuitas.';

  @override
  String get profilePlans => 'Planos';

  @override
  String get profileNoPlans => 'Não há planos disponíveis.';

  @override
  String get profileCurrentPlan => 'Plano atual';

  @override
  String get profilePlanPremium => 'Premium';

  @override
  String get profilePlanFree => 'Gratuito';

  @override
  String profileEndsOn(String date) {
    return 'Termina a $date (não será renovado)';
  }

  @override
  String profileRenewsOn(String date) {
    return 'Renova a $date';
  }

  @override
  String profileUpToAssets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Até $count equipamentos',
      one: 'Até $count equipamento',
    );
    return '$_temp0';
  }

  @override
  String profileMessagesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens por dia',
      one: '$count mensagem por dia',
    );
    return '$_temp0';
  }

  @override
  String get profileStatusCurrent => 'Atual';

  @override
  String get profileSubscribe => 'Subscrever';

  @override
  String get profilePeriodMonth => 'mês';

  @override
  String profilePeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '$count mês',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Ligar competências, construir confiança';
}

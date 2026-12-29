// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppStringsPt extends AppStrings {
  AppStringsPt([String locale = 'pt']) : super(locale);

  @override
  String get tabFeed => 'Feed';

  @override
  String get tabLibrary => 'Biblioteca';

  @override
  String get tabLocalLibrary => 'Local';

  @override
  String get tabNetworkLibrary => 'Rede';

  @override
  String get tabBrowser => 'Navegador';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get sectionAppearanceLanguage => 'Aparência e Idioma';

  @override
  String get themeTitle => 'Tema';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get followSystem => 'Seguir o sistema (Recomendado)';

  @override
  String get followSystemShort => 'Sistema';

  @override
  String get followSystemSubtitle =>
      'Usa o idioma do dispositivo, com traduções refinadas nos 20 principais idiomas';

  @override
  String get searchLanguageHint => 'Buscar idioma ou região…';

  @override
  String get languagePickerTitle => 'Escolher idioma (20 principais)';

  @override
  String get themeIosDark => 'iOS Escuro';

  @override
  String get themeIosLight => 'iOS Claro';

  @override
  String get themeObsidian => 'Obsidiana Dourado';

  @override
  String get themeAurora => 'Aurora Ciano';

  @override
  String get themeSakura => 'Névoa Sakura';

  @override
  String get themeCatppuccin => 'Catppuccin Mocha';

  @override
  String get themeTokyoNight => 'Tokyo Night';

  @override
  String get themeNordFrost => 'Nord Frost';

  @override
  String get themeRosePineDawn => 'Rosé Pine Dawn';

  @override
  String get themeEverforest => 'Everforest';

  @override
  String get sectionPlaybackStorage => 'Exclusão e Cache';

  @override
  String get deleteMoveToTrashTitle => 'Mover para .swipe_trash (Recomendado)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'Restaure ou esvazie depois pelo filtro Lixeira';

  @override
  String get deletePermanentTitle => 'Excluir permanentemente após confirmar';

  @override
  String get deletePermanentSubtitle =>
      'Remove arquivos imediatamente do dispositivo ou NAS (irreversível)';

  @override
  String get thumbnailCacheTitle => 'Cache de Miniaturas';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return 'Oculto com .nomedia · Limite $cap · Usando $size MB';
  }

  @override
  String get clearCacheButton => 'Limpar';

  @override
  String get cacheClearedSnack => 'Cache de miniaturas limpo';

  @override
  String get sectionPrivacy => 'Privacidade e Segurança';

  @override
  String get privacyCurtainTitle => 'Desfocar e pausar em segundo plano';

  @override
  String get privacyCurtainSubtitle =>
      'Desfoca a tela assim que você sai do app';

  @override
  String get secureScreenTitle => 'Bloquear capturas e prévia recente';

  @override
  String get secureScreenSubtitle =>
      'Oculta o quadro atual no seletor de apps do Android (FLAG_SECURE)';

  @override
  String get appLockTitle => 'Bloqueio do app (PIN)';

  @override
  String get appLockSubtitle => 'Exigir desbloqueio ao abrir ou retomar';

  @override
  String get biometricTitle => 'Permitir desbloqueio biométrico';

  @override
  String get sectionAiEngine => 'Análise e Modelo de IA';

  @override
  String get aiSubtitle =>
      'Compatível com modelos multimodais com visão (local ou nuvem) para resumos, tags e busca semântica.';

  @override
  String get saveAndTestConnection => 'Salvar e testar';

  @override
  String get testingConnection => 'Testando…';

  @override
  String get favorite => 'Favoritar';

  @override
  String get favorited => 'Favoritado';

  @override
  String get notInterested => 'Sem interesse';

  @override
  String get undoNotInterested => 'Desfazer';

  @override
  String get markedNotInterestedSnack => 'Marcado como sem interesse';

  @override
  String get undoAction => 'Desfazer';

  @override
  String get manageTags => 'Gerenciar Tags';

  @override
  String get tagInputHint => 'Digite tags (separadas por vírgula)…';

  @override
  String get addTagButton => 'Adicionar';

  @override
  String get saveButton => 'Salvar';

  @override
  String get existingTagsTitle => 'Tags existentes';

  @override
  String get enterFullscreen => 'Tela cheia';

  @override
  String get exitFullscreen => 'Sair da tela cheia';

  @override
  String get exitClearScreen => 'Mostrar controles';

  @override
  String get audioOnlyHeader => 'Modo áudio · Em segundo plano';

  @override
  String get switchToVideo => 'Mostrar vídeo';

  @override
  String get emptyFeedTitle => 'Nenhum vídeo ainda';

  @override
  String get emptyFeedSubtitle =>
      'Vá à Biblioteca para adicionar pastas locais ou um NAS (SMB) na rede e comece a deslizar.';

  @override
  String get scanLocalNow => 'Carregar vídeos locais';

  @override
  String get goToLibrary => 'Abrir Biblioteca';

  @override
  String get viewsUnit => 'visualizações';

  @override
  String get libraryTitle => 'Biblioteca';

  @override
  String get localLibraryTitle => 'Local';

  @override
  String get networkLibraryTitle => 'Rede';

  @override
  String get allSources => 'Todas as fontes';

  @override
  String get filterAll => 'Tudo';

  @override
  String get filterFavorites => 'Favoritos';

  @override
  String get filterDisliked => 'Rejeitados';

  @override
  String get filterTrash => 'Lixeira';

  @override
  String get searchLibraryHint => 'Buscar título ou tags…';

  @override
  String get tagMatchAny => 'Qualquer';

  @override
  String get tagMatchAll => 'Todas';

  @override
  String get clearTagFilter => 'Limpar filtro de tags';

  @override
  String get batchSelect => 'Selecionar';

  @override
  String get exitBatchSelect => 'Concluir';

  @override
  String get selectAll => 'Selecionar tudo';

  @override
  String get deselectAll => 'Desmarcar tudo';

  @override
  String get restoreInterested => 'Restaurar';

  @override
  String get deleteSelected => 'Excluir';

  @override
  String get autoPlayNext => 'Reproduzir próximo';

  @override
  String get autoPlayNextHint => 'Avançar automaticamente ao fim do vídeo';

  @override
  String get cleanupToTrash => 'Mover para Lixeira';

  @override
  String get tagFilterLabel => 'Tags';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonConfirm => 'Confirmar';

  @override
  String get commonSave => 'Salvar';

  @override
  String get commonCopy => 'Copiar';

  @override
  String get commonClose => 'Fechar';

  @override
  String get commonDelete => 'Excluir';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonAdd => 'Adicionar';

  @override
  String get commonRetry => 'Tentar novamente';

  @override
  String get commonDone => 'Concluir';

  @override
  String get commonReset => 'Redefinir';

  @override
  String get commonClear => 'Limpar';

  @override
  String get commonBack => 'Voltar';

  @override
  String get commonGotIt => 'Entendi';

  @override
  String get commonUnknown => 'Desconhecido';

  @override
  String get commonEnabled => 'Ativado';

  @override
  String get commonDisabled => 'Desativado';

  @override
  String get commonLoading => 'Carregando…';

  @override
  String get commonRefresh => 'Atualizar';

  @override
  String get commonSearch => 'Buscar';

  @override
  String get commonMore => 'Mais';

  @override
  String get commonOk => 'OK';

  @override
  String get commonYes => 'Sim';

  @override
  String get commonNo => 'Não';

  @override
  String get commonNever => 'Nunca';

  @override
  String commonSeconds(String count) {
    return '${count}s';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'AIxPlayer Pro Vitalício';

  @override
  String get proHeroSubtitle =>
      'Compra única · Offline em vários dispositivos · Todas as atualizações incluídas';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'Ativo: $tier (ID $id)';
  }

  @override
  String get proPromoBanner =>
      'Promoção limitada: ¥4.9 (de ¥24.9). Termina em 3 meses. Licença vitalícia.';

  @override
  String get proBenefitsTitle => 'Benefícios Pro';

  @override
  String get proBenefitVaultTitle => 'Pastas privadas ocultas';

  @override
  String get proBenefitVaultSub =>
      'Grava .nomedia para que as pastas fiquem visíveis apenas no AIxPlayer, fora da galeria';

  @override
  String get proBenefitAiTitle => 'Suíte de tags e busca por IA';

  @override
  String get proBenefitAiSub =>
      'Tags por quadros-chave, busca em linguagem natural, recomendações e modelos de taxonomia por IA';

  @override
  String get proBenefitThemesTitle => '10 temas e ícones personalizados';

  @override
  String get proBenefitThemesSub =>
      'Desbloqueia Catppuccin, Tokyo Night, Nord, Rosé Pine e ícones de favoritos personalizados';

  @override
  String get proBenefitDownloadsTitle => 'Downloads rápidos ilimitados';

  @override
  String get proBenefitDownloadsSub =>
      'Remove o limite gratuito de 3/dia com downloads multithread e retomada';

  @override
  String get proBenefitStatsTitle => 'Estatísticas e limpeza profunda';

  @override
  String get proBenefitStatsSub =>
      'Detector de duplicatas por assinatura, limpeza de arquivos antigos e relatórios completos';

  @override
  String get proBenefitPriorityTitle =>
      'Suporte prioritário e acesso antecipado';

  @override
  String get proBenefitPrioritySub =>
      'Sugestões populares têm prioridade, além de acesso antecipado a novas versões';

  @override
  String get proPromoSectionTitle => 'Preço promocional de lançamento';

  @override
  String get proPromoSectionSub =>
      'Promoção por 3 meses. Licenças compradas valem para sempre sem taxas extras.';

  @override
  String get proPromoTag => 'PROMO';

  @override
  String get proPromoPermanentNote =>
      'Licença vitalícia · Volta a ¥24.9 após 3 meses';

  @override
  String get proPromoOriginalPrice => 'De ¥24.9';

  @override
  String get proHowToBuyTitle => 'Como obter uma chave de licença';

  @override
  String get proHowToBuyStepsZh =>
      '1. Copie o número do grupo oficial QQ abaixo e entre\n2. Fale com o administrador para receber sua chave (AIX-...)\n3. Cole no app para desbloquear o Pro offline';

  @override
  String proOfficialQqGroup(String group) {
    return 'Grupo QQ oficial: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'Grupo QQ copiado: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'Grupo QQ $group copiado. Pesquise no QQ para entrar e falar com o admin.';
  }

  @override
  String get proCopyQqBuyBtn => 'Copiar grupo QQ para comprar';

  @override
  String get proHowToBuyStepsIntl =>
      '1. Copie ou acesse o repositório oficial no GitHub abaixo\n2. Abra uma Issue para falar com o autor e pedir uma chave Pro (AIX-...)\n3. Cole sua chave no app para desbloquear o Pro offline';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'URL do GitHub copiada: $url';
  }

  @override
  String get proCopyGithubBtn => 'Copiar URL do GitHub';

  @override
  String get proEnterExistingKeyBtn => 'Já tenho uma chave · Ativar agora';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '\"$feature\" é um recurso Pro. Reprodução básica, tags manuais, .nfo local, temas base e 3 downloads/dia seguem gratuitos.';
  }

  @override
  String get proFeatureDialogPromo =>
      'Promoção vitalícia por tempo limitado:\n· Preço promo ¥4.9 (de ¥24.9)\n· Termina em 3 meses, voltando ao preço normal';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'Obter chave de licença:\nGrupo QQ: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'Fale no GitHub para obter uma chave:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'Inserir chave';

  @override
  String get proBuyCodeBtn => 'Obter Pro';

  @override
  String get proActivateDialogTitle => 'Ativar AIxPlayer Pro';

  @override
  String get proActivateDesc =>
      'Cole sua chave offline começando com AIX- para desbloquear todos os recursos Pro sem internet.';

  @override
  String get proActivateEmptyErr =>
      'Digite uma chave de licença começando com AIX-';

  @override
  String get proActivateInvalidErr =>
      'Chave inválida, expirada ou malformada. Confira e tente novamente.';

  @override
  String proActivatedSnack(String tier, String id) {
    return 'Ativado $tier (ID $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'Ainda não tem chave? Promoção vitalícia ¥4.9 (de ¥24.9, acaba em 3 meses). Entre no grupo QQ $group.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'Ainda não tem chave? Fale com o autor no GitHub ($url) para pedir uma chave Pro vitalícia.';
  }

  @override
  String get proActivateBuyRowBtn =>
      'Obter chave · Ver benefícios e preços Pro';

  @override
  String get proClearLicenseBtn => 'Limpar licença';

  @override
  String get proActivateNowBtn => 'Ativar';

  @override
  String get proTierFounder50 => 'Membro Fundador';

  @override
  String get proTierEarly100 => 'Fundador Antecipado';

  @override
  String get proTierEarly300 => 'Vitalício Antecipado';

  @override
  String get proTierEarly500 => 'Acesso Antecipado Vitalício';

  @override
  String get proTierDefault => 'Pro Vitalício';

  @override
  String get speedQualityLatencyOnly => 'Apenas teste de latência';

  @override
  String get speedQualityUltra => 'Ultra (remux 4K fluido)';

  @override
  String get speedQualitySmooth => 'Fluido (1080p / 4K fácil)';

  @override
  String get speedQualityGood => 'Bom (1080p fluido)';

  @override
  String get speedQualitySlow => 'Lento (taxa alta pode travar)';

  @override
  String get cacheStrategyInstant => 'Cache imediato';

  @override
  String get cacheStrategyBalanced => 'Equilibrado inteligente';

  @override
  String get cacheStrategyDeepWatch => 'Assistido (Padrão)';

  @override
  String get cacheStrategyDisabled => 'Apenas streaming (Sem cache)';

  @override
  String get cacheStrategyInstantDesc =>
      'Faz cache do vídeo inteiro em segundo plano ao iniciar; ideal em Wi-Fi rápido';

  @override
  String get cacheStrategyBalancedDesc =>
      'Faz cache após ≥ 5s ou ≥ 30% reproduzidos para poupar espaço ao pular vídeos';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'Faz cache após ≥ 15s ou ≥ 60% reproduzidos para economizar armazenamento';

  @override
  String get cacheStrategyDisabledDesc =>
      'Reproduz em tempo real sem salvar arquivos de cache local';

  @override
  String get cacheRetention1Day => '1 dia';

  @override
  String get cacheRetention3Days => '3 dias';

  @override
  String get cacheRetention7Days => '7 dias (Padrão)';

  @override
  String get cacheRetention30Days => '30 dias';

  @override
  String get cacheRetentionForever => 'Para sempre';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (Padrão)';

  @override
  String get cacheTriggerAuto => 'Cache auto';

  @override
  String get cacheTriggerManual => 'Cache manual';

  @override
  String get cachePausedDownload => 'Pausado';

  @override
  String get cacheCanceledDownload => 'Cancelado';

  @override
  String get aiModeStrict => 'Estrito (Só existentes)';

  @override
  String get aiModePreferExisting => 'Preferir existentes + poucas novas';

  @override
  String get aiModeFree => 'Geração livre';

  @override
  String get aiModeStrictDesc =>
      'Usa apenas tags predefinidas das categorias escolhidas; nunca cria novas tags.';

  @override
  String get aiModePreferExistingDesc =>
      'Prioriza tags existentes e adiciona 1–2 novas só quando necessário.';

  @override
  String get aiModeFreeDesc =>
      'Permite à IA criar tags livremente a partir de quadros e títulos.';

  @override
  String get portraitAutoClear1s => '1s';

  @override
  String get portraitAutoClear3s => '3s (Padrão)';

  @override
  String get portraitAutoClear5s => '5s';

  @override
  String get portraitAutoClear10s => '10s';

  @override
  String get portraitAutoClearNever => 'Nunca';

  @override
  String get favIconHeart => 'Coração suave';

  @override
  String get favIconStar => 'Estrela arredondada';

  @override
  String get favIconBookmark => 'Fita de marcador';

  @override
  String get favIconDiamond => 'Diamante brilhante';

  @override
  String get favIconSparkle => 'Brilho';

  @override
  String get favIconCustom => 'Ícone personalizado';

  @override
  String get favIconHidden => 'Oculto';

  @override
  String get edgeSpeedTiered => 'Barra em níveis (Recomendado)';

  @override
  String get edgeSpeedCapsule => 'Barra cápsula Apple';

  @override
  String get edgeSpeedTieredDesc =>
      'Mostra claramente 2x / 1.5x / 1.25x / 1x / 0.75x para controle fácil sem olhar';

  @override
  String get edgeSpeedCapsuleDesc =>
      'Barra fina translúcida que obstrui menos a tela; some após 1s';

  @override
  String get edgeActionVariableSpeed => 'Barra multivelocidade';

  @override
  String get edgeActionFixed2xLock => '2x fixo (Deslize p/ baixo p/ travar)';

  @override
  String get edgeActionMenu => 'Abrir menu de reprodução';

  @override
  String get edgeActionDeleteSlide => 'Excluir vídeo (Deslize p/ confirmar)';

  @override
  String get edgeActionFixed2xLockShort => '2x fixo';

  @override
  String get edgeActionMenuShort => 'Menu';

  @override
  String get edgeActionDeleteSlideShort => 'Excluir deslizando';

  @override
  String get edgeActionVariableSpeedDesc =>
      'Segure para abrir a barra de 5 níveis; deslize e solte para aplicar';

  @override
  String get edgeActionFixed2xLockDesc =>
      'Segure para 2x, deslize até o cadeado para travar; solte no lugar para restaurar';

  @override
  String get edgeActionMenuDesc =>
      'Abre o menu de opções de reprodução por qualquer borda';

  @override
  String get edgeActionDeleteSlideDesc =>
      'Mostra um botão de excluir ao lado do dedo; deslize e solte para excluir';

  @override
  String get videoFitContain => 'Ajustar';

  @override
  String get videoFitCover => 'Preencher tela';

  @override
  String get videoFitFill => 'Esticar';

  @override
  String get libBrowseFolder => 'Pastas';

  @override
  String get libBrowseGrid2 => 'Grade 2 col.';

  @override
  String get libBrowseGrid3 => 'Grade 3 col.';

  @override
  String get libBrowseList => 'Lista';

  @override
  String get feedSourceAll => 'Todos os vídeos';

  @override
  String get feedSourceLocalOnly => 'Apenas locais';

  @override
  String get feedSourceNetworkOnly => 'Apenas rede';

  @override
  String get feedSourceCustom => 'Fontes personalizadas';

  @override
  String get feedSourceAllDesc =>
      'Mistura vídeos das bibliotecas local e de rede';

  @override
  String get feedSourceLocalOnlyDesc =>
      'Apenas vídeos deste dispositivo e pastas locais';

  @override
  String get feedSourceNetworkOnlyDesc =>
      'Apenas vídeos de SMB / WebDAV / NFS / feeds remotos';

  @override
  String get feedSourceCustomDesc =>
      'Apenas vídeos das fontes e pastas selecionadas';

  @override
  String get netThumbAlways => 'Sempre extrair';

  @override
  String get netThumbCachedOnly => 'Sob demanda (Recomendado)';

  @override
  String get netThumbDisabled => 'Desativado';

  @override
  String get netThumbAlwaysDesc =>
      'Extrai capas automaticamente ao navegar e durante a reprodução';

  @override
  String get netThumbCachedOnlyDesc =>
      'Sem streaming em segundo plano; salva capas ao fazer cache, baixar ou assistir por 3s';

  @override
  String get netThumbDisabledDesc =>
      'Não extrai nem salva capas de vídeos de rede; mostra apenas placeholders';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (Padrão)';

  @override
  String get iosDestAsk => 'Perguntar sempre';

  @override
  String get iosDestAskDesc => 'Escolha onde salvar antes de cada download';

  @override
  String get iosDestPhotos => 'Fotos';

  @override
  String get iosDestPhotosDesc =>
      'Vídeos salvos aparecem direto no app Fotos do iPhone';

  @override
  String get iosDestFiles => 'Arquivos · AIxPlayer';

  @override
  String get iosDestFilesDesc =>
      'Salvo na pasta do app em Arquivos sem ir para Fotos';

  @override
  String get iosDestPrivate => 'Apenas AIxPlayer';

  @override
  String get iosDestPrivateDesc =>
      'Armazenado de forma privada no app; removido ao desinstalar';

  @override
  String get iosDestDialogTitle => 'Escolher destino do download';

  @override
  String get iosDestRemember => 'Lembrar minha escolha';

  @override
  String get dupReasonFingerprint =>
      'Tamanho e assinatura inicial/final idênticos';

  @override
  String get dupReasonNameSize => 'Nome de arquivo e tamanho idênticos';

  @override
  String get dupReasonSimilarTitle =>
      'Título normalizado igual (pode variar em qualidade)';

  @override
  String get updateErrRateLimited =>
      'Limite do GitHub atingido. Tente mais tarde.';

  @override
  String updateErrHttp(String code) {
    return 'Falha ao verificar (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'Não foi possível ler a versão remota';

  @override
  String get updateErrTimeout =>
      'Tempo esgotado. O GitHub pode estar inacessível.';

  @override
  String get updateErrParse => 'Falha ao ler informações da versão';

  @override
  String get updateErrNetwork =>
      'Erro de rede. O GitHub pode estar inacessível.';

  @override
  String get updateUnknownVersion => 'Versão desconhecida';

  @override
  String get updateDlUnsupported =>
      'Atualização de APK no app não suportada nesta plataforma';

  @override
  String get updateDlUnsupportedWeb =>
      'Atualização de APK no app não suportada na Web';

  @override
  String updateDlFailedHttp(String code) {
    return 'Falha no download (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'O arquivo baixado está vazio';

  @override
  String get updateDlCanceled => 'Download cancelado';

  @override
  String get privacyBiometricReason =>
      'Autentique para desbloquear o AIxPlayer';

  @override
  String get privacyLockTitle => 'AIxPlayer bloqueado';

  @override
  String get privacyLockSubtitle =>
      'Digite seu PIN ou use biometria para desbloquear';

  @override
  String get privacyPinHint => 'Digite o PIN';

  @override
  String get privacyPinWrong => 'PIN incorreto. Tente novamente.';

  @override
  String get privacyUnlockBtn => 'Desbloquear';

  @override
  String get privacyBiometricBtn => 'Usar biometria';

  @override
  String get privacyVaultUnavailableWeb =>
      'Pastas ocultas não são suportadas na versão Web';

  @override
  String get defaultLocalSourceName => 'Biblioteca do dispositivo (Padrão)';

  @override
  String get defaultBrowserDownloadTag => 'Download do navegador';

  @override
  String get folderHideInvalidPath => 'Caminho de pasta inválido';

  @override
  String get folderHideWebUnsupported =>
      'Não é possível alterar a visibilidade na galeria na Web';

  @override
  String get folderHideSimulated =>
      'Marcado como oculto (simulado fora do celular)';

  @override
  String get folderUnhideDone => 'Reexibido';

  @override
  String get folderHideCleared => 'Estado oculto removido';

  @override
  String get folderHideNoNativeResult =>
      'Nenhum resultado retornado pela ponte nativa';

  @override
  String get folderHideIosHint =>
      'O iOS não suporta ocultar Fotos via .nomedia. Ative o Bloqueio do app (Face ID) em Ajustes.';

  @override
  String get folderHideRecorded => 'Pasta oculta registrada';

  @override
  String get folderUnhideRecorded => 'Registro de pasta oculta removido';

  @override
  String get folderHideFailed =>
      'Não foi possível alterar a visibilidade da pasta';

  @override
  String llmTestConnected(String code) {
    return 'Conectado (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'Status inesperado: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'Falha na conexão: $error';
  }

  @override
  String get errNetworkOpenStream =>
      'Não foi possível abrir o stream de vídeo da rede';

  @override
  String get errNetworkEmptyStream => 'Stream de vídeo vazio';

  @override
  String errSmbConnectFailed(String detail) {
    return 'Falha ao conectar SMB: $detail';
  }

  @override
  String get errSmbAuthFailed =>
      'Falha na autenticação SMB. Confira usuário e senha.';

  @override
  String get errSmbShareNotFound => 'Compartilhamento SMB não encontrado';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'Falha ao conectar WebDAV: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'Falha na autenticação WebDAV. Confira credenciais ou token.';

  @override
  String get errWebdavNotFound => 'Caminho WebDAV não encontrado (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'Falha ao conectar NFS: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'Falha ao montar NFS. Confira caminho de exportação e permissões.';

  @override
  String get errSourceTimeout =>
      'Tempo esgotado. Confira a rede ou o endereço do servidor.';

  @override
  String errGenericFailed(String detail) {
    return 'Falha na operação: $detail';
  }

  @override
  String get brwSiteBingSearch => 'Busca Bing';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'Marcador removido';

  @override
  String get brwBookmarkAdded => 'Adicionado aos favoritos';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return 'Adicionado a \"$folder\"';
  }

  @override
  String get brwSniffedTag => 'Detectado';

  @override
  String get brwSniffedSourceName => 'Vídeos detectados na Web';

  @override
  String get brwSavedToNetworkLib => 'Salvo em Biblioteca → Rede';

  @override
  String get brwDailyLimitTitle => 'Limite diário de downloads atingido';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'O plano gratuito permite $limit downloads/dia ($usedToday/$limit usados hoje), renovado às 00:00. Reprodução online e salvar na Rede são ilimitados. Faça upgrade para o Pro para downloads ilimitados.';
  }

  @override
  String get brwViewProBenefits => 'Ver benefícios Pro';

  @override
  String brwDownloadStartedTo(String target) {
    return 'Baixando para $target…';
  }

  @override
  String get brwViewProgress => 'Ver progresso';

  @override
  String brwDownloadedTo(String target) {
    return 'Baixado para $target';
  }

  @override
  String get brwPlayNow => 'Reproduzir';

  @override
  String brwDownloadInterrupted(String error) {
    return 'Download interrompido (retome em Tarefas): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Exportar favoritos do Chrome';

  @override
  String get brwBookmarksExported =>
      'Favoritos exportados (compatível com Chrome/Edge)';

  @override
  String get brwBookmarksCopiedHtml => 'HTML de favoritos do Chrome copiado';

  @override
  String get brwImportBookmarksDialogTitle =>
      'Importar HTML de favoritos Chrome / Edge';

  @override
  String get brwImportNoValidBookmarks =>
      'Nenhum favorito válido encontrado no arquivo';

  @override
  String brwBookmarksImportedCount(String count) {
    return '$count novos favoritos importados';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'Favoritos ($count)';
  }

  @override
  String get brwImportBtn => 'Importar';

  @override
  String get brwExportChromeBtn => 'Exportar';

  @override
  String brwAllCount(String count) {
    return 'Todos ($count)';
  }

  @override
  String get brwUngrouped => 'Sem pasta';

  @override
  String get brwBookmarksEmpty =>
      'Sem favoritos ainda. Toque na estrela na barra de endereço para salvar.';

  @override
  String get brwBookmarkFolderEmpty => 'Nenhum favorito nesta pasta';

  @override
  String get brwMoveFolderTooltip => 'Mover para pasta';

  @override
  String brwHistorySheetTitle(String count) {
    return 'Histórico ($count)';
  }

  @override
  String get brwClearAll => 'Limpar tudo';

  @override
  String get brwHistoryEmpty => 'Nenhum histórico ainda';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Erro no Eruda: $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'Abra uma página antes de executar um script';

  @override
  String brwScriptRanOnPage(String name) {
    return '\"$name\" executado na página atual';
  }

  @override
  String get brwHome => 'Início';

  @override
  String get brwHomeSearchHint => 'Pesquisar ou digitar URL';

  @override
  String get brwGoTooltip => 'Ir';

  @override
  String get brwFrequentSites => 'Acesso rápido';

  @override
  String get brwMyBookmarks => 'Meus favoritos';

  @override
  String get brwManageExport => 'Gerenciar / Exportar';

  @override
  String get brwNavBack => 'Voltar';

  @override
  String get brwNavForward => 'Avançar';

  @override
  String get brwStopLoading => 'Parar';

  @override
  String get brwMenuTooltip => 'Menu do navegador';

  @override
  String get brwMenuBookmarks => 'Favoritos';

  @override
  String get brwMenuHistory => 'Histórico';

  @override
  String get brwMenuDownloads => 'Downloads';

  @override
  String get brwMenuUserscripts => 'Userscripts';

  @override
  String get brwAdblockOn => 'Bloqueador: On';

  @override
  String get brwAdblockOff => 'Bloqueador: Off';

  @override
  String get brwAddBookmark => 'Adicionar favorito';

  @override
  String get brwReloadPage => 'Recarregar';

  @override
  String get brwBackToHome => 'Início';

  @override
  String get brwAddressBarHint => 'Digite uma URL ou busca';

  @override
  String get brwUnbookmarkTooltip => 'Remover favorito';

  @override
  String get brwBookmarkTooltip => 'Salvar página';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'Baixando ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'Baixando ($count): $title · $size';
  }

  @override
  String get brwView => 'Ver';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'Falha ao carregar: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'Voltar ao início';

  @override
  String brwFoundVideosCount(String count) {
    return '$count vídeos encontrados';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return '$count vídeos detectados';
  }

  @override
  String get brwProbingDurationSize => 'Detectando duração e tamanho…';

  @override
  String get brwNoSniffedVideos => 'Nenhum vídeo baixável detectado ainda';

  @override
  String get brwRenameFileTooltip => 'Renomear arquivo';

  @override
  String get brwProbing => 'Analisando…';

  @override
  String brwVariantHighest(String label) {
    return '$label (Melhor)';
  }

  @override
  String get brwPlay => 'Reproduzir';

  @override
  String get brwDownload => 'Baixar';

  @override
  String get brwCustomFileNameTitle => 'Nome personalizado';

  @override
  String get brwDownloadFileNameLabel => 'Nome do arquivo (sem extensão)';

  @override
  String get brwSelectedFileEmpty => 'O arquivo selecionado está vazio';

  @override
  String brwScriptImported(String name) {
    return 'Script importado: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'Falha ao importar: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Userscripts ($count)';
  }

  @override
  String get brwErudaTitle => 'Depurador Web (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'Carregado sob demanda via CDN (sem pesar o app)';

  @override
  String get brwRun => 'Executar';

  @override
  String get brwPasteUserscriptLabel =>
      'Cole o userscript JS (suporta // ==UserScript==)';

  @override
  String get brwImportFile => 'Importar arquivo';

  @override
  String get brwAddScript => 'Adicionar script';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'Logs do console ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'Sem logs ainda (saídas e erros aparecem aqui)';

  @override
  String get brwEditScriptTitle => 'Editar script';

  @override
  String get brwScriptNameLabel => 'Nome do script';

  @override
  String get brwScriptMatchesLabel =>
      'Padrões de URL (separados por vírgula, ex.: *://*/*)';

  @override
  String get brwScriptCodeLabel => 'Código JS';

  @override
  String get brwNameLabel => 'Nome';

  @override
  String get brwFolderInputLabel => 'Pasta (em branco para sem pasta)';

  @override
  String get brwMoveBookmarkFolderTitle => 'Mover pasta de favoritos';

  @override
  String get brwFolderNameInputLabel =>
      'Nome da pasta (em branco para sem pasta)';

  @override
  String get brwOpenWindowTitle => 'Abrir janela';

  @override
  String get brwCloseWindowTooltip => 'Fechar janela';

  @override
  String get feedModeSequential => 'Sequencial';

  @override
  String get feedModeListLoop => 'Repetir lista';

  @override
  String get feedModeSingleLoop => 'Repetir um';

  @override
  String get feedModeShuffleNoRepeat => 'Aleatório';

  @override
  String get feedModeSmartRecommend => 'Sugestões IA';

  @override
  String get feedModeUnwatchedRecommend => 'Não vistos primeiro';

  @override
  String get feedDefaultLocalSourceName => 'Biblioteca do dispositivo (Padrão)';

  @override
  String get feedAiNotConfiguredTitle => 'IA não configurada';

  @override
  String get feedAiNotConfiguredContent =>
      'A IA ainda não está configurada. Configure-a em Ajustes primeiro.';

  @override
  String get feedAiGoToSettingsBtn => 'Abrir Ajustes';

  @override
  String get feedIntroTitle => 'Dicas rápidas';

  @override
  String get feedIntroContent =>
      '· Pressione e segure para escolher Fontes do Feed (até pastas locais ou NAS), velocidade, detalhes, brilho e volume até 200%.\n· Segure para acelerar e deslize até o cadeado abaixo para travar/destravar.';

  @override
  String get feedIntroDontShowAgain => 'Não mostrar mais';

  @override
  String get feedIntroConfirm => 'OK';

  @override
  String get feedLocalCacheDeleted => 'Cache local removido';

  @override
  String get feedLocalCacheStarted => 'Fazendo cache local em segundo plano';

  @override
  String get feedAlreadyDownloadedPermanent =>
      'Já salvo permanentemente no dispositivo';

  @override
  String get feedPromotingCacheToDownload =>
      'Salvando cache como download permanente…';

  @override
  String feedPromotedToDestination(String dest) {
    return 'Salvo em $dest';
  }

  @override
  String get feedPromoteFailedRetry => 'Falha ao salvar. Tente novamente.';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return 'Baixando permanentemente para $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return 'Retomado em $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'Sugestões inteligentes IA';

  @override
  String get feedProSmartRecommendDesc =>
      'Sugestões inteligentes IA são Pro. Sequencial, Repetir lista, Repetir um e Aleatório seguem gratuitos.';

  @override
  String get feedProAiEnrichTitle => 'Tags por visão IA';

  @override
  String get feedProAiEnrichDesc =>
      'Tags multimodais por quadros-chave são Pro. Tags manuais e .nfo local seguem gratuitos.';

  @override
  String get feedCastSystemHint =>
      'Abra Tela sem fio / Espelhamento nos ajustes do sistema para transmitir';

  @override
  String get feedAiEnriching => 'Analisando e gerando tags…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source concluído: $count tags geradas';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'Falha na análise: $error';
  }

  @override
  String get feedDeletePermanentTitle => 'Excluir permanentemente?';

  @override
  String feedDeletePermanentContent(String title) {
    return 'Excluir \"$title\" permanentemente? Exclusões SMB remotas não passam pela Lixeira e são irreversíveis.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'Excluir para sempre';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'Arquivo ausente; registro limpo: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm =>
      'Falha ao excluir: arquivo ausente ou sem permissão';

  @override
  String feedDeletePermanentDone(String title) {
    return 'Excluído permanentemente: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'Falha ao excluir: $error';
  }

  @override
  String get feedTrashCanceled => 'Cancelado. O vídeo não foi movido.';

  @override
  String feedTrashFailed(String error) {
    return 'Falha ao mover para Lixeira: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'Movido para Lixeira: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'Falha ao desfazer: $error';
  }

  @override
  String get feedUnfavoritedToast => 'Removido dos favoritos';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'Rede lenta (~$speed). Segure para fazer cache.';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'Rede lenta. Use uma conexão melhor ou segure para fazer cache.';

  @override
  String get feedVideoLoadFailed => 'Falha ao carregar vídeo';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'Falha ao carregar vídeo: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'Não foi possível reproduzir o vídeo de rede. Verifique a conexão ou o servidor.';

  @override
  String get feedReloadVideo => 'Recarregar';

  @override
  String get feedUnlockScreenTooltip => 'Desbloquear tela';

  @override
  String get feedLockScreenTooltip => 'Bloquear tela';

  @override
  String get feedSpeedLabel => 'Velocidade';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'Sugestão IA · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'Nenhum vídeo reproduzível';

  @override
  String get feedSourceSummaryAll => 'Todos os vídeos (Local + Rede)';

  @override
  String get feedSourceSummaryCustomEmpty => 'Personalizado (nada selecionado)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'Personalizado ($sources fontes · $folders pastas)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'Personalizado ($count fontes)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'Personalizado: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'Personalizado: $names +$count';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(Raiz)';

  @override
  String get feedSourceSheetTitle => 'Fontes do Feed';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'Fontes e pastas ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'Limpar tudo';

  @override
  String get feedSourceNoConfigured =>
      'Nenhuma fonte configurada ainda. Vá à Biblioteca para escanear ou adicionar uma fonte de rede.';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · Todas as pastas';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · $count pastas selecionadas';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'Recolher pastas';

  @override
  String get feedSourceExpandFoldersTooltip => 'Selecionar pastas na árvore';

  @override
  String get feedSourceCollapseAll => 'Recolher tudo';

  @override
  String get feedSourceExpandAll => 'Expandir tudo';

  @override
  String get feedSourceRestoreAllFolders => 'Restaurar todas as pastas';

  @override
  String get feedOptFavoriteTapToCancel => 'Toque para remover';

  @override
  String get feedOptNotFavorited => 'Não favoritado';

  @override
  String get feedOptAiEnrichTitle => 'Análise IA / Buscar tags';

  @override
  String get feedOptCachedDeleteTitle => 'Em cache · Remover cache';

  @override
  String get feedOptCacheToLocalTitle => 'Fazer cache local';

  @override
  String get feedOptCachedBadge => 'Em cache';

  @override
  String get feedOptTempCleanableBadge => 'Temporário';

  @override
  String get feedOptDownloadedTitle => 'Salvo na galeria';

  @override
  String get feedOptDownloadingTitle => 'Salvando na galeria…';

  @override
  String get feedOptPromoteCacheTitle => 'Manter cache para sempre';

  @override
  String get feedOptDownloadPermanentTitle =>
      'Baixar para galeria (Permanente)';

  @override
  String get feedOptDownloadedBadge => 'Salvo';

  @override
  String get feedOptDownloadingBadge => 'Baixando';

  @override
  String get feedOptQuickPromoteBadge => 'Instantâneo';

  @override
  String get feedOptExemptCleanBadge => 'Protegido';

  @override
  String get feedOptVideoDetailsTitle => 'Detalhes do vídeo';

  @override
  String get feedOptVideoDetailsTrailing => 'Codec / Res / Taxa';

  @override
  String get feedOptBrightnessTitle => 'Brilho';

  @override
  String get feedOptResetDefault => 'Redefinir';

  @override
  String get feedOptVolumeTitle => 'Volume';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (Ganho)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return 'Ganho de $percent%';
  }

  @override
  String get feedOptVideoFitTitle => 'Proporção';

  @override
  String get feedOptVideoZoomTitle => 'Zoom da tela';

  @override
  String get feedOptPlaybackOrderTitle => 'Ordem';

  @override
  String get feedOptCastTitle => 'Transmitir';

  @override
  String get feedOptCastTrailing => 'Tela sem fio';

  @override
  String get feedOptAudioOnlyTitle => 'Modo áudio';

  @override
  String get feedOptAudioOnlyOnTrailing => 'Ativo (toque p/ sair)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'Áudio em segundo plano';

  @override
  String get feedOptClearScreenTitle => 'Tela limpa';

  @override
  String get feedOptRotateScreenTitle => 'Girar tela';

  @override
  String get feedOptClearScreenOffTrailing => 'Ocultar botões e texto';

  @override
  String get feedDetailsSourceLocal => 'Biblioteca local';

  @override
  String get feedDetailsSourceSmb => 'Compartilhamento SMB';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV';

  @override
  String get feedDetailsSourceNfs => 'Compartilhamento NFS';

  @override
  String get feedDetailsSourceRemoteFeed => 'Feed remoto / Stream';

  @override
  String get feedDetailsSourceScript => 'Fonte de extensão';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'Vídeo $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'Áudio $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'Título';

  @override
  String get feedDetailsFieldContainer => 'Contêiner';

  @override
  String get feedDetailsFieldVideoCodec => 'Codec de vídeo';

  @override
  String get feedDetailsFieldAudioCodec => 'Codec de áudio';

  @override
  String get feedDetailsFieldResolution => 'Resolução';

  @override
  String get feedDetailsFieldFps => 'Taxa de quadros';

  @override
  String get feedDetailsFieldBitrate => 'Taxa de bits';

  @override
  String get feedDetailsFieldDuration => 'Duração';

  @override
  String get feedDetailsFieldSize => 'Tamanho';

  @override
  String get feedDetailsFieldSource => 'Fonte';

  @override
  String get feedDetailsFieldPath => 'Caminho / URL';

  @override
  String get feedSpeedPickerTitle => 'Velocidade';

  @override
  String get feedSpeedNormal1x => '1.0x Normal';

  @override
  String get feedZoomRestoredToast => 'Zoom redefinido';

  @override
  String feedZoomPercentToast(String pct) {
    return 'Zoom $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => 'Velocidade voltou para 1x';

  @override
  String get feedSpeedLocked2xToast => 'Travado em 2x';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'Velocidade: $speed';
  }

  @override
  String get feedZoomResetButton => 'Redefinir';

  @override
  String get feedDeleteReleaseConfirm => 'Solte para excluir';

  @override
  String get feedDeleteSlideInHint => 'Deslize para excluir';

  @override
  String get feedSpeedReleaseRestore1x => 'Solte para 1x';

  @override
  String get feedSpeedReleaseLock2x => 'Solte para travar 2x';

  @override
  String get feedSpeedSlideDownLock2x => 'Deslize p/ travar 2x';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'Deslize · Solte para $speed';
  }

  @override
  String get setFavIconTitle => 'Ícone de favorito';

  @override
  String get setFavIconBuiltinSection => 'Ícones integrados';

  @override
  String get setFavIconCustomSection => 'Ícone personalizado';

  @override
  String get setFavIconCustomFeatureName => 'Ícone de favorito personalizado';

  @override
  String get setFavIconCustomProDesc =>
      'Importar uma imagem própria como ícone de favorito é Pro. Os ícones integrados seguem gratuitos.';

  @override
  String get setFavIconWebUnsupported =>
      'Importação de imagens não suportada na Web';

  @override
  String get setFavIconPickerTitle => 'Escolher ícone personalizado';

  @override
  String get setFavIconImportedSnack => 'Ícone personalizado aplicado';

  @override
  String get setFavIconImportRowTitle => 'Importar da galeria (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub => 'Ícone ativo · Toque para trocar';

  @override
  String get setFavIconImportEmptySub => 'Recomendado PNG transparente';

  @override
  String get setFavIconClearRestore => 'Limpar ícone personalizado';

  @override
  String get setFavIconDisplayModeSection => 'Modo de exibição';

  @override
  String get setFavIconHiddenSub =>
      'Oculta o botão no player; o status segue no menu e no toque duplo';

  @override
  String get setGestureTitle => 'Gestos';

  @override
  String get setGesturePortraitSection => 'Feed vertical';

  @override
  String get setGestureLandscapeSection => 'Tela cheia horizontal';

  @override
  String get setGestureVerticalSection =>
      'Deslizes verticais (Esq. / Dir. 1/4)';

  @override
  String get setGestureLeftBrightnessTitle => 'Brilho na esquerda';

  @override
  String get setGestureLeftBrightnessSub =>
      'Deslize cima/baixo no quarto esquerdo (5%–100%)';

  @override
  String get setGestureRightVolumeTitle => 'Volume na direita';

  @override
  String get setGestureRightVolumeSub =>
      'Deslize cima/baixo no quarto direito (0%–200%)';

  @override
  String get setGestureEdgeSection => 'Segurar nas bordas (Clássico · 1/4)';

  @override
  String get setGestureLeftEdgeTitle => 'Segurar borda esquerda';

  @override
  String get setGestureLeftEdgeSheetTitle => 'Ação da borda esquerda';

  @override
  String get setGestureRightEdgeTitle => 'Segurar borda direita';

  @override
  String get setGestureRightEdgeSheetTitle => 'Ação da borda direita';

  @override
  String get setGestureQuickBothVariable => 'Ambas multivelocidade';

  @override
  String get setGestureQuickBothFixed2x => 'Ambas 2x fixo';

  @override
  String get setGestureSpeedBarSection => 'Estilo da barra de velocidade';

  @override
  String get setGestureClassicTitle => 'Deslize clássico';

  @override
  String get setGestureClassicSub =>
      'Toque pausa/reproduz · Duplo favorita · Segure abre menu';

  @override
  String get setGestureDouyinTitle => 'Modo vídeo curto';

  @override
  String get setGestureDouyinSub =>
      'Toque alterna UI · Duplo pausa/reproduz · Segure acelera';

  @override
  String get setVideoFitTitle => 'Proporção e escala';

  @override
  String get setVideoFitLandscapeSection =>
      'Horizontal (Recomendado: Preencher)';

  @override
  String get setVideoFitPortraitSection => 'Vertical (Recomendado: Ajustar)';

  @override
  String get setVideoFitContainTitle => 'Ajustar (Proporção original)';

  @override
  String get setVideoFitContainSub =>
      'Mostra todo o quadro; pode ter bordas pretas';

  @override
  String get setVideoFitCoverTitle => 'Preencher tela (Recortar)';

  @override
  String get setVideoFitCoverSub =>
      'Escala para remover bordas pretas com leve corte lateral';

  @override
  String get setVideoFitFillTitle => 'Esticar (Ajuste exato)';

  @override
  String get setVideoFitFillSub =>
      'Preenche sem cortes; pode distorcer levemente a proporção';

  @override
  String get setNetFeedTitle => 'Feeds e WebDAV';

  @override
  String get setNetFeedSavedSnack => 'Configurações de feeds e WebDAV salvas';

  @override
  String get setNetFeedIntro =>
      'Defina cabeçalhos padrão e intervalos de atualização para feeds M3U/JSON. Cada fonte pode substituir isso.';

  @override
  String get setNetFeedUaLabel => 'User-Agent padrão (opcional)';

  @override
  String get setNetFeedRefererLabel => 'Referer padrão (opcional)';

  @override
  String get setNetFeedRefreshTitle => 'Atualização automática';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'Verificar atualizações a cada $hours horas';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '${hours}h';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '${days}d';
  }

  @override
  String get setNetCacheTitle => 'Cache de rede';

  @override
  String get setNetCacheThumbClearedSnack => 'Cache de miniaturas limpo';

  @override
  String get setNetCacheClearedSnack => 'Cache de vídeos de rede limpo';

  @override
  String get setNetCacheStrategySheetTitle => 'Política de cache';

  @override
  String get setNetCacheThumbPolicySheetTitle => 'Extração de capas de rede';

  @override
  String get setNetCacheRetentionSheetTitle => 'Retenção do cache';

  @override
  String get setNetCacheThumbCapSheetTitle => 'Limite de miniaturas';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'Subpastas de prévia atualizadas. Reescaneie a rede para aplicar.';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'Limite de cache';

  @override
  String get setNetCacheIosLocTitle => 'Local de download no iOS';

  @override
  String get setNetCacheStorageSection => 'Armazenamento e limpeza';

  @override
  String get setNetCacheUsageTitle => 'Cache de vídeos de rede';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return 'Usando $size ($count vídeos) · Limite $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'Tarefas de cache e progresso';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count ativas';
  }

  @override
  String get setNetCacheTasksViewList => 'Ver lista';

  @override
  String get setNetCachePolicySection => 'Cache automático e retenção';

  @override
  String get setNetCacheStrategyTitle => 'Gatilho de cache';

  @override
  String get setNetCacheRetentionTitle => 'Retenção';

  @override
  String get setNetCacheMaxSizeTitle => 'Limite de cache';

  @override
  String get setNetCacheThumbPolicyTitle => 'Capas de rede';

  @override
  String get setNetCacheSidecarTitle => 'Preferir imagens de prévia do NAS';

  @override
  String get setNetCacheSidecarSub =>
      'Busca imagens homônimas na mesma pasta ou subpastas antes de extrair';

  @override
  String get setNetCacheRemoteFolderTitle => 'Subpastas de prévia';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'Usando $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'Nomes separados por vírgula. Imagens JPG/PNG/WebP correspondentes têm prioridade.';

  @override
  String get setNetCacheRestoreDefault => 'Restaurar padrões';

  @override
  String get setPlaybackTitle => 'Reprodução e tela';

  @override
  String get setPlaybackImmersiveSection => 'Tela cheia imersiva';

  @override
  String get setPlaybackImmersiveTitle => 'Ocultar barra de status no vídeo';

  @override
  String get setPlaybackImmersiveSub =>
      'Oculta hora e bateria ao assistir; deslize do topo para ver';

  @override
  String get setPlaybackAutoClearSection => 'Ocultar UI (Modo clássico)';

  @override
  String get setPlaybackAutoClearDesc =>
      'Oculta controles e abas após inatividade no modo clássico. Toque para mostrar.';

  @override
  String get setPlaybackAutoClearCustomChip => 'Tempo personalizado';

  @override
  String get setPlaybackAutoClearDelayLabel => 'Atraso para ocultar';

  @override
  String get setPlaybackAutoClearDelayHint => 'ex.: 3';

  @override
  String get setPlaybackSecondsSuffix => 's';

  @override
  String get setPlaybackAutoClearDelayHelper =>
      'Faixa: 1–600 segundos (padrão 3s)';

  @override
  String get setPlaybackHideBottomBarTitle => 'Ocultar abas inferiores no Feed';

  @override
  String get setPlaybackHideBottomBarSub =>
      'Oculta as 4 abas no Feed para trocas de vídeo mais estáveis';

  @override
  String get setPlaybackBottomBarWakeLabel => 'Mostrar abas ao';

  @override
  String get setPlaybackWakeBackOnly => 'Apenas botão Voltar';

  @override
  String get setPlaybackWakeTapOrBack => 'Toque ou Voltar';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'Tocar para pausar mantém as abas ocultas; pressione Voltar para mostrar.';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'Tocar para ver controles ou pressionar Voltar mostra as 4 abas.';

  @override
  String get setPlaybackAutoResumeSection => 'Retomar reprodução';

  @override
  String get setPlaybackAutoResumeTitle => 'Retomar da última posição';

  @override
  String get setPlaybackAutoResumeSub =>
      'Pula automaticamente para onde você parou';

  @override
  String get setPlaybackResumeMinLabel => 'Duração mínima do vídeo';

  @override
  String get setPlaybackMinutesSuffix => 'min';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 = sem mínimo (padrão ≥ 3 min para pular clipes curtos)';

  @override
  String get setPlaybackResumeToastTitle => 'Mostrar aviso ao retomar';

  @override
  String get setPlaybackResumeToastSub =>
      'Mostra \"Retomado em XX:XX\" no canto inferior direito';

  @override
  String get setPlaybackResumeSafeRule =>
      'Regra: retoma apenas após ≥ 10s vistos e ≥ 15s restantes (< 95%).';

  @override
  String get setPlaybackInfoSection => 'Informações na tela';

  @override
  String get setPlaybackResBadgeTitle => 'Selo de resolução';

  @override
  String get setPlaybackResBadgeSub =>
      'Mostra a resolução (ex.: 1920 x 1080) no topo por 3s ao iniciar';

  @override
  String get setPlaybackZoomResetTitle => 'Botão redefinir zoom';

  @override
  String get setPlaybackZoomResetSub =>
      'Mostra um botão Redefinir com zoom; toque com dois dedos também redefine';

  @override
  String get setPlaybackVisualSection => 'Exibição e ícones';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'Vertical $portrait · Horizontal $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack => 'Link copiado. Abra no navegador.';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'Nova versão $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'Atual: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'Nova versão disponível. Instale por cima para manter sua biblioteca, tags e favoritos.';

  @override
  String get setUpdateIgnoreBtn => 'Ignorar';

  @override
  String get setUpdateLaterBtn => 'Depois';

  @override
  String get setUpdateNowBtn => 'Atualizar';

  @override
  String get setUpdateCheckFailedTitle => 'Falha ao verificar atualizações';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nTente depois, ou baixe em GitHub Releases / espelho ou nos arquivos do grupo QQ.';
  }

  @override
  String get setUpdateGithubDlBtn => 'GitHub';

  @override
  String get setUpdateMirrorDlBtn => 'Espelho';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      'Não foi possível abrir o instalador. Baixe e instale pelo navegador.';

  @override
  String get setUpdateDownloadingPct => 'Baixando…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return 'Baixando $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => 'Permissão necessária';

  @override
  String get setUpdateDlFailedTitle => 'Falha no download da atualização';

  @override
  String get setUpdateNeedsPermBody =>
      'O APK terminou de baixar.\n\nPermita que o AIxPlayer instale apps desconhecidos e toque em Tentar instalar.';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nVocê também pode abrir a página no navegador.';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'Erro de rede';

  @override
  String get setUpdateRetryInstallBtn => 'Tentar instalar';

  @override
  String get setStatsTitle => 'Estatísticas e preferências';

  @override
  String get setStatsPeriodDay => 'Dia';

  @override
  String get setStatsPeriodWeek => 'Semana';

  @override
  String get setStatsPeriodMonth => 'Mês';

  @override
  String get setStatsPeriodYear => 'Ano';

  @override
  String get setStatsPeriodCustom => 'Período';

  @override
  String get setStatsWindowAll => 'Todo o período';

  @override
  String setStatsWindowYear(String year) {
    return '$year';
  }

  @override
  String get setStatsWindowCustom => 'Período personalizado';

  @override
  String get setStatsAdvFilterTitle => 'Filtro avançado de datas';

  @override
  String get setStatsQuickRanges => 'Atalhos';

  @override
  String get setStatsYesterday => 'Ontem';

  @override
  String get setStatsLast7Days => 'Últimos 7 dias';

  @override
  String get setStatsLast30Days => 'Últimos 30 dias';

  @override
  String get setStatsLastMonth => 'Mês passado';

  @override
  String get setStatsLastYear => 'Ano passado';

  @override
  String get setStatsDatePickerHelp => 'Selecione um intervalo de datas';

  @override
  String get setStatsCustomRangeBtn => 'Intervalo personalizado';

  @override
  String get setStatsDurZeroMin => '0 min';

  @override
  String setStatsDurMin(String mins) {
    return '$mins min';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours h';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours h $mins min';
  }

  @override
  String get setStatsAdvFilterTooltip =>
      'Filtro avançado (intervalo personalizado)';

  @override
  String get setStatsPeriodHint =>
      'Agrupado pela última reprodução · Toque na data para filtrar';

  @override
  String get setStatsHeroAllLabel => 'Tempo total estimado';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'Tempo assistido ($period)';
  }

  @override
  String get setStatsMetricPlays => 'Reproduções';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count';
  }

  @override
  String get setStatsMetricCompletion => 'Conclusão média';

  @override
  String get setStatsMetricFavRatio => 'Favoritos';

  @override
  String get setStatsRankTitle => 'Mais vistos (Toque p/ abrir)';

  @override
  String get setStatsRankRewatched => 'Mais revistos';

  @override
  String get setStatsRankLongest => 'Mais tempo';

  @override
  String get setStatsRankRecent => 'Recentes';

  @override
  String get setStatsRankEmptyAll =>
      'Sem histórico ainda. Assista alguns vídeos para ver estatísticas.';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return 'Sem histórico em $period';
  }

  @override
  String get setStatsRankPlayerTitle => 'Mais vistos';

  @override
  String get setStatsLibraryTitle => 'Resumo da biblioteca';

  @override
  String get setStatsNetworkLibLabel => 'Rede (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count vídeos · $size';
  }

  @override
  String get setStatsCatRankTitle => 'Top categorias';

  @override
  String get setStatsCatRankSub =>
      'Ponderado por reproduções, conclusão e favoritos';

  @override
  String get setStatsCatRankEmpty =>
      'Dados insuficientes de categorias e histórico';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% afinidade';
  }

  @override
  String get setStatsTagRankTitle => 'Top 8 tags';

  @override
  String get setStatsTagRankEmpty => 'Sem histórico com tags ainda';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'Sem grupo';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return '$plays repr. · $watch · $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'Falha ao salvar PIN. Verifique permissões de armazenamento seguro.';

  @override
  String get setPinSavedSnack => 'PIN criptografado e bloqueio ativado';

  @override
  String get setLlmTestingStatus => 'Testando conexão…';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'Você já está atualizado ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback => 'Erro de rede. Tente mais tarde.';

  @override
  String get setLangSectionTop20 => 'Idiomas populares (Top 20)';

  @override
  String get setLangSectionExtended => 'Mais idiomas (Estendido)';

  @override
  String get setGestureShortClassic => 'Clássico';

  @override
  String get setGestureShortDouyin => 'Vídeo curto';

  @override
  String get setStartupTabTitle => 'Aba inicial';

  @override
  String setStartupTabSub(String tab) {
    return 'Aba padrão ao abrir: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'Todos os vídeos (Local + Rede)';

  @override
  String get setFeedSourceCustomEmpty => 'Personalizado (nada selecionado)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'Personalizado ($sources fontes · $folders pastas)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'Personalizado ($sources fontes)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'Personalizado: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'Personalizado: $names +$count';
  }

  @override
  String get setAiHelpTitle => 'Protocolos e modelos suportados';

  @override
  String get setAiHelpS1Title => '1. Protocolo de API';

  @override
  String get setAiHelpS1Body =>
      'Usa Chat Completions compatível com OpenAI:\n• Teste: GET <Base URL>/models\n• Análise / Busca / Sugestões: POST <Base URL>/chat/completions\n• Auth: Authorization: Bearer <API Key> (opcional em servidor local)';

  @override
  String get setAiHelpS2Title => '2. Requisito do modelo (Importante)';

  @override
  String get setAiHelpS2Body =>
      'A análise de quadros envia image_url (data:image/jpeg;base64,...), exigindo um modelo multimodal/visão. Modelos só de texto funcionam apenas para busca e sugestões.';

  @override
  String get setAiHelpS3Title => '3. Exemplos de Base URL';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (local/LAN): http://192.168.1.100:11434/v1\n  Modelos visão: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (compatível Gemini):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• Outras APIs compatíveis (vLLM, OpenAI, OpenRouter, etc.): use Base URL terminando em /v1, API Key e modelo de visão.';

  @override
  String get setAiHelpS4Title => '4. Privacidade';

  @override
  String get setAiHelpS4Body =>
      'Quadros e metadados só são enviados quando você aciona análise, busca ou sugestões por IA. Servidores LAN nunca enviam dados à internet.';

  @override
  String setThemeLockedFeatureName(String name) {
    return 'Tema $name';
  }

  @override
  String get setThemeLockedProDesc =>
      'O plano gratuito inclui 3 temas (iOS Escuro, iOS Claro, Aurora Ciano). Os outros 7 temas são desbloqueados no Pro.';

  @override
  String get setSectionAdvanced => 'Avançado';

  @override
  String get setAutoPlayEnterFeedTitle => 'Reproduzir ao abrir o Feed';

  @override
  String get setAutoPlayEnterFeedSub =>
      'Se desligado, o Feed abre pausado para evitar som inesperado';

  @override
  String get setFeedSourceTitle => 'Fontes do Feed';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'Vertical $portrait · Horizontal $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'Imersivo · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'Ocultar $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'Retomar ≥${min}m';
  }

  @override
  String get setPlaybackResumeAnyShort => 'Retomar tudo';

  @override
  String get setPlaybackResumeOffShort => 'Retomar off';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return 'Usando $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'Fontes de rede e scripts';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'Cabeçalhos M3U/JSON · atualiza a cada ${hours}h';
  }

  @override
  String get setSectionStats => 'Estatísticas e preferências';

  @override
  String get setStatsEntryTitle => 'Relatório de estatísticas';

  @override
  String get setStatsEntrySub =>
      'Tempo assistido, conclusão, categorias e tags';

  @override
  String get setStatsProFeatureName => 'Relatório de estatísticas';

  @override
  String get setStatsProDesc =>
      'Tempo total, rankings de preferência e análise da biblioteca são recursos Pro.';

  @override
  String get setAiHelpEntrySub =>
      'Protocolos OpenAI, requisitos de visão e exemplos de URL';

  @override
  String get setAiModelLabel => 'Nome do modelo';

  @override
  String get setAiApiKeyLabel => 'API Key (opcional)';

  @override
  String get setAiTmdbKeyLabel => 'TMDB API Key (opcional · capas e tags)';

  @override
  String get setAiTmdbKeyHint => 'Em branco: prefere .nfo local, depois IA';

  @override
  String get setAiStrategyTitle => 'Política de tags IA';

  @override
  String get setAiCategoryMgrTitle => 'Categorias e tags';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats categorias · $tags tags IA (suporta lote)';
  }

  @override
  String get setSectionCommunityPro => 'Comunidade e licença Pro';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · Ativo';

  @override
  String get setProActivateTileTitle => 'Ativar AIxPlayer Pro';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (ID $id)';
  }

  @override
  String get setProActivateTileSub =>
      'Insira a chave offline (AIX-...) para liberar o Pro';

  @override
  String get setQqGroupTitle => 'Grupo QQ do AIxPlayer';

  @override
  String setQqGroupSub(String group) {
    return 'Grupo: $group (suporte, sugestões e chaves Pro)';
  }

  @override
  String get setVersionLoading => 'Lendo versão…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (Debug)';

  @override
  String get setLicenseFree => 'Gratuito';

  @override
  String get setAppVersionTitle => 'Versão do app';

  @override
  String get setVersionCopiedSnack => 'Versão e ambiente copiados';

  @override
  String get setCheckUpdateTitle => 'Verificar atualizações';

  @override
  String get setCheckUpdateChecking => 'Buscando nova versão…';

  @override
  String get setCheckUpdateIdle =>
      'Verificação automática silenciosa; manual notifica';

  @override
  String get setPinDialogTitle => 'Definir PIN de privacidade';

  @override
  String get setPinDialogLabel => 'Digite 4–6 dígitos';

  @override
  String get setPinDialogMinErr => 'Digite pelo menos 4 dígitos';

  @override
  String get libSizeFilterLabel => 'Tamanho';

  @override
  String get libSizeUnlimited => 'Qualquer';

  @override
  String get libSizeFilterTitle => 'Filtrar por tamanho';

  @override
  String get libSizeRangeInvalid => 'Intervalo inválido';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return '$matched / $total encontrados';
  }

  @override
  String get libSizeQuickRanges => 'Predefinições';

  @override
  String get libSizeDragToAdjust => 'Arraste para ajustar';

  @override
  String get libSizeNoLimit => 'Sem limite';

  @override
  String get libSizeExactInputHint => 'Valor exato (vazio = livre)';

  @override
  String get libSizeMin => 'Mín.';

  @override
  String get libSizeMax => 'Máx.';

  @override
  String get libSizeMinGreaterThanMax => 'Mín. não pode ser maior que Máx.';

  @override
  String get libSizeIncludeUnknown => 'Incluir tamanho desconhecido';

  @override
  String get libSizeIncludeUnknownSub =>
      'Mantém itens com tamanho 0 ao filtrar';

  @override
  String libSizeApplyMatched(String matched) {
    return 'Aplicar ($matched)';
  }

  @override
  String get libSizeApplyUnlimited => 'Aplicar (Tudo)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | $count repr.';
  }

  @override
  String libColdExportCopied(String count) {
    return '$count caminhos copiados para transcodificação H.265';
  }

  @override
  String get libColdConfirmMoveTitle => 'Mover para Lixeira?';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return '$count vídeos selecionados ($size).\nVocê ainda pode restaurá-los da Lixeira. Continuar?';
  }

  @override
  String get libColdConfirmMoveBtn => 'Mover';

  @override
  String get libColdConfirmEmptyTitle => 'Esvaziar Lixeira?';

  @override
  String get libColdConfirmEmptyBody =>
      'Todos os vídeos na Lixeira serão excluídos permanentemente. Irreversível.';

  @override
  String get libColdEmptyConfirmBtn => 'Esvaziar para sempre';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return '$selected / $total selecionados ($size)';
  }

  @override
  String get libColdEmptyState =>
      'Nenhum vídeo grande não visto. Espaço em ordem!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · $count repr. · $path';
  }

  @override
  String get libDupNoneFound => 'Nenhuma duplicata encontrada';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return '$exact grupos exatos (libera $reclaim) · $suspected similares';
  }

  @override
  String get libDupSelectExtras => 'Selecionar extras';

  @override
  String get libDupEmptyState => 'Ótimo! Nenhum vídeo duplicado detectado.';

  @override
  String get libDupExactBadge => 'Exato';

  @override
  String get libDupSuspectedBadge => 'Similar';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count cópias';
  }

  @override
  String get libDupRecommendedKeep => 'Manter';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · $count repr. · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'Limpeza de espaço';

  @override
  String get libColdEmptyTrashBtn => 'Esvaziar Lixeira';

  @override
  String libCleanupTabCold(String count) {
    return 'Grandes parados ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'Duplicatas ($count)';
  }

  @override
  String get libColdExportBtn => 'Exportar lista';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'Lixeira ($count)';
  }

  @override
  String get libFolderGoUp => 'Nível acima';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos vídeos · $subs pastas · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos vídeos · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'Só no app';

  @override
  String get libFolderActions => 'Ações da pasta';

  @override
  String get libFolderOpen => 'Abrir pasta';

  @override
  String get libFolderPlayAll => 'Reproduzir tudo';

  @override
  String get libFolderUnhideMenu => 'Reexibir (Mostrar na galeria)';

  @override
  String get libFolderHideMenu => 'Ocultar e bloquear (Só no app)';

  @override
  String get libAiSearchEx1 => 'Favoritos que vi recentemente';

  @override
  String get libAiSearchEx2 => 'Ficção ou ação acima de 10 min';

  @override
  String get libAiSearchEx3 => 'Clipes engraçados do NAS';

  @override
  String get libAiSearchEx4 => 'Vídeos HD de praia ou viagem';

  @override
  String libAiSearchFailed(String error) {
    return 'Falha na busca IA: $error';
  }

  @override
  String get libAiSearchAllIndexed =>
      'Todos os vídeos do escopo estão indexados';

  @override
  String libAiSearchBackfillDone(String count) {
    return '$count vídeos indexados';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'Indexação interrompida: $error';
  }

  @override
  String get libAiSearchTitle => 'Busca semântica IA';

  @override
  String libAiSearchPlayAll(String count) {
    return 'Reproduzir ($count)';
  }

  @override
  String get libAiSearchHint => 'Descreva o que deseja assistir…';

  @override
  String get libAiSearchSubmit => 'Buscar';

  @override
  String get libAiSearchScopeAll => 'Tudo';

  @override
  String get libAiSearchScopeLocal => 'Local';

  @override
  String get libAiSearchScopeNetwork => 'Rede (NAS)';

  @override
  String get libAiSearchTryLabel => 'Tente perguntar:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'Intenção IA · $count resultados';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'Intenção offline · $count resultados';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'Indexando em segundo plano ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '$count vídeos ainda sem resumo/tags';
  }

  @override
  String get libAiSearchBackfillBtn => 'Indexar mais 10';

  @override
  String get libAiSearchEmpty =>
      'Nenhum resultado. Tente reformular ou indexar mais vídeos.';

  @override
  String get libBadgeLocal => 'Local';

  @override
  String libCachePromoteSuccess(String dest) {
    return 'Salvo permanentemente em $dest';
  }

  @override
  String get libCachePromoteFailed =>
      'Falha ao salvar. Arquivo de cache pode estar ausente.';

  @override
  String get libCacheTasksTitle => 'Downloads e cache';

  @override
  String get libCacheClearFinished => 'Limpar concluídos';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'Downloads ($total) · $active ativos';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'Downloads ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'Cache ($total) · $active ativos';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'Cache ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'Todos ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'Ativos ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'Concluídos ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'Nenhum download permanente ainda\nSalvos em Movies/AIxPlayer e fora da limpeza de cache';

  @override
  String get libCacheEmptyDownloadsActive => 'Nenhum download ativo';

  @override
  String get libCacheEmptyDownloadsCompleted => 'Nenhum download concluído';

  @override
  String get libCacheEmptyCachesAll =>
      'Nenhum cache temporário ainda\nReproduza da rede ou toque em Cache local';

  @override
  String get libCacheEmptyCachesActive => 'Nenhuma tarefa de cache ativa';

  @override
  String get libCacheEmptyCachesCompleted =>
      'Nenhuma tarefa de cache concluída';

  @override
  String get libCacheStatusQueued => 'Na fila…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return 'Baixado $received…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'Pausado · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'Pausado · $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'Concluído · $received';
  }

  @override
  String get libCacheStatusCancelled => 'Cancelado';

  @override
  String libCacheStatusFailed(String error) {
    return 'Falhou: $error';
  }

  @override
  String get libCacheUnknownError => 'Erro desconhecido';

  @override
  String get libCacheTooltipPause => 'Pausar';

  @override
  String get libCacheTooltipResume => 'Retomar';

  @override
  String get libCacheTooltipCancel => 'Cancelar';

  @override
  String get libCacheTooltipDeleteTask => 'Remover tarefa';

  @override
  String get libCacheTooltipPromote => 'Salvar para sempre';

  @override
  String get libCacheTooltipPlayDownload => 'Reproduzir download';

  @override
  String get libCacheTooltipPlayCache => 'Reproduzir cache';

  @override
  String get libTagBatchCreateCatsTitle => 'Criar categorias em lote';

  @override
  String get libTagBatchCreateCatsSub =>
      'Separe por vírgulas ou quebras de linha:';

  @override
  String get libTagBatchCreateCatsHint =>
      'ex.: Gênero, Estilo, Elenco\nou uma por linha';

  @override
  String get libTagCreateAction => 'Criar';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return '$count categorias criadas';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return 'Adicionar tags a \"$category\"';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'Separe por vírgulas, # ou linhas (tags em outras categorias serão movidas):';

  @override
  String get libTagBatchAddToCatHint =>
      'ex.: Ação, Ficção, Mistério\nou #Drama #HD';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return '$count tags adicionadas a \"$category\"';
  }

  @override
  String get libTagRenameCatTitle => 'Renomear categoria';

  @override
  String get libTagCatNameLabel => 'Nome da categoria';

  @override
  String libTagPickColorTitle(String category) {
    return 'Escolher cor para \"$category\"';
  }

  @override
  String get libTagApplyTplTitle => 'Aplicar modelo';

  @override
  String get libTagAiGenTplBtn => 'Gerar com IA';

  @override
  String get libTagTplMergeTitle => 'Mesclar com existentes (Recomendado)';

  @override
  String get libTagTplMergeOnSub =>
      'Mantém categorias e tags atuais; adiciona só as que faltam';

  @override
  String get libTagTplMergeOffSub =>
      'Substitui categorias personalizadas pelo modelo escolhido';

  @override
  String libTagTplAppliedSnack(String title) {
    return 'Modelo \"$title\" aplicado';
  }

  @override
  String get libTagTplApplyBtn => 'Aplicar';

  @override
  String get libTagAiGenTplProName => 'Gerador de modelos por IA';

  @override
  String get libTagAiGenTplProDesc =>
      'Gerar modelos de categorias com IA é Pro. Os modelos integrados seguem gratuitos.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return '$count categorias geradas e mescladas';
  }

  @override
  String get libTagNeedAtLeastOneCat =>
      'Crie pelo menos uma categoria primeiro';

  @override
  String libTagMoveSelectedTitle(String count) {
    return 'Mover $count tags selecionadas para';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '$count tags';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return '$count tags movidas';
  }

  @override
  String get libTagNeedTwoToMerge => 'Selecione pelo menos 2 tags para mesclar';

  @override
  String libTagMergedSnack(String count, String target) {
    return '$count tags mescladas em #$target';
  }

  @override
  String get libTagBatchDeleteTitle => 'Excluir tags selecionadas?';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'Remove $count tags das categorias e de todos os vídeos (os arquivos não são excluídos).';
  }

  @override
  String get libTagRemoveBtn => 'Remover';

  @override
  String libTagBatchDeletedSnack(String count) {
    return '$count tags removidas';
  }

  @override
  String get libTagUngrouped => 'Sem grupo';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'Categoria: $category · $count vídeos';
  }

  @override
  String get libTagMoveToOtherCat => 'Mover para categoria';

  @override
  String get libTagRenameSyncAll => 'Renomear (todos os vídeos)';

  @override
  String get libTagRemoveFromCatKeepUngrouped =>
      'Remover da categoria (sem grupo)';

  @override
  String get libTagDeleteFromAllVideos => 'Excluir de todos os vídeos';

  @override
  String get libTagRenameTitle => 'Renomear tag';

  @override
  String get libTagNewNameLabel => 'Novo nome da tag';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '#$oldTag renomeada para #$newTag';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '#$tag removida da categoria';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '#$tag excluída de todos os vídeos';
  }

  @override
  String get libTagAiPolicyTitle => 'Política de tags IA';

  @override
  String get libTagAiBuildTplShort => 'Modelo IA';

  @override
  String libTagCatGroupHeader(String count) {
    return 'Categorias ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'Modelos';

  @override
  String get libTagBatchCreateShort => 'Em lote';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count tags · Toque para recolher';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count tags · Toque para expandir';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return 'Categoria \"$category\" excluída';
  }

  @override
  String get libTagBatchAddTagsMenu => 'Adicionar tags em lote';

  @override
  String get libTagDeleteCatMenu => 'Excluir categoria';

  @override
  String get libTagCatEmptyHint =>
      'Sem tags ainda. Toque abaixo para adicionar em lote.';

  @override
  String get libTagBatchAddShort => 'Adicionar tags';

  @override
  String get libTagSearchHint => 'Buscar tags…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'Sem grupo ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'Sem uso ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'Selecionar visíveis';

  @override
  String get libTagEmptyFilter => 'Nenhuma tag correspondente';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count vídeos';
  }

  @override
  String libTagSelectedCount(String count) {
    return '$count selecionadas';
  }

  @override
  String get libTagManagerTitle => 'Categorias e tags';

  @override
  String get libTagMultiSelectTooltip => 'Seleção múltipla';

  @override
  String libTagPoolTab(String count) {
    return 'Todas as tags ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'Mover';

  @override
  String get libTagMergeBtn => 'Mesclar';

  @override
  String get libTagCleanupBtn => 'Remover';

  @override
  String libTagParsedCount(String count) {
    return 'Detectadas $count:';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return 'Mesclar $count tags';
  }

  @override
  String get libTagMergeDialogSub =>
      'Essas tags serão unidas em uma só em todos os vídeos:';

  @override
  String get libTagMergeTargetLabel => 'Nome da tag final';

  @override
  String get libTagMergeConfirmBtn => 'Mesclar';

  @override
  String get libTagAiTplEmptyErr =>
      'A IA não retornou categorias válidas. Adicione uma descrição e tente novamente.';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'Falha ao gerar: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'Gerador de categorias IA';

  @override
  String get libTagAiTplDialogSub =>
      'Descreva sua biblioteca ou preferências (opcional; a IA também analisa títulos e tags):';

  @override
  String get libTagAiTplDialogHint =>
      'ex.: Animes e MMD, Camping, Filmes de ficção…';

  @override
  String get libTagAiTplGenerating => 'Gerando…';

  @override
  String get libTagAiTplGenAndMerge => 'Gerar e mesclar';

  @override
  String get libSrcPasswordSavedKeep => 'Senha (salva · vazio mantém)';

  @override
  String get libSrcPasswordKeepOrig => 'Senha (vazio mantém atual)';

  @override
  String get libSrcPasswordKeep => 'Senha (vazio mantém)';

  @override
  String get libSrcPasswordOptional => 'Senha (opcional)';

  @override
  String get libSrcNeedHost => 'Digite o host ou IP primeiro';

  @override
  String get libSrcFetchingShares => 'Buscando compartilhamentos SMB…';

  @override
  String get libSrcNoSharesFound =>
      'Conectado, mas sem compartilhamentos visíveis. Digite manualmente ou verifique permissões.';

  @override
  String libSrcSharesFound(String count) {
    return '$count compartilhamentos encontrados. Selecione para adicionar.';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count comp.)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'Compartilhamento selecionado: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return '$count compartilhamentos selecionados: $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'Falha ao buscar compartilhamentos: $error';
  }

  @override
  String get libSrcFetchingExports => 'Buscando exports NFS…';

  @override
  String get libSrcNoExportsFound =>
      'Conectado, mas sem exports visíveis. Digite manualmente (ex.: /volume1/video).';

  @override
  String libSrcExportsFound(String count) {
    return '$count exports encontrados. Escolha um.';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'Escolher export NFS ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'Export selecionado: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'Falha ao buscar exports: $error';
  }

  @override
  String get libSrcNeedHostAndExport =>
      'Digite host e caminho de export primeiro';

  @override
  String get libSrcNeedExportPath =>
      'Digite ou escolha um caminho de export primeiro';

  @override
  String get libSrcTestingNfs => 'Testando conexão NFS…';

  @override
  String get libSrcTestNfsOk => 'Conectado. Export NFS acessível.';

  @override
  String libSrcTestFailed(String error) {
    return 'Falha na conexão: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'Digite a URL WebDAV primeiro';

  @override
  String get libSrcTestingWebDav => 'Testando conexão WebDAV…';

  @override
  String get libSrcDefaultWebDavName => 'Drive WebDAV';

  @override
  String get libSrcTestWebDavOk => 'Conectado. Diretório WebDAV acessível.';

  @override
  String get libSrcCloudGuideTitle => 'Montar nuvens via WebDAV';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. Rode OpenList (AList) ou CloudDrive2 no PC, NAS ou roteador e entre na sua conta na nuvem.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. Ative WebDAV (redirecionamento 302 recomendado no OpenList para streaming direto).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. Digite http://<IP-LAN>:<porta>/dav e credenciais aqui, toque em Testar e salve.';

  @override
  String get libSrcCloudGuideNote =>
      'Nota: Montar via WebDAV é o método mais estável e seguro quando APIs oficiais são restritas.';

  @override
  String get libSrcNeedHostAndShare =>
      'Digite host e selecione um compartilhamento primeiro';

  @override
  String get libSrcTestingConn => 'Testando conexão…';

  @override
  String get libSrcTestSmbOk => 'Conectado. Compartilhamento acessível.';

  @override
  String get libSrcWebDemoDir => 'Pasta demo Web';

  @override
  String get libSrcPickLocalDirTitle => 'Selecionar pasta local de vídeos';

  @override
  String get libSrcDefaultLocalFolder => 'Pasta local';

  @override
  String get libSrcDefaultLocalDirName => 'Diretório local';

  @override
  String get libSrcDefaultFeedName => 'Feed remoto';

  @override
  String get libSrcNeedNfsExport => 'Digite ou escolha um export NFS primeiro';

  @override
  String get libSrcNeedSmbShare =>
      'Digite ou escolha um compartilhamento SMB primeiro';

  @override
  String get libSrcEditLocalTitle => 'Editar pasta local';

  @override
  String get libSrcEditNetworkTitle => 'Editar fonte de rede';

  @override
  String get libAddLocalDir => 'Adicionar pasta local';

  @override
  String get libAddNetworkResource => 'Adicionar fonte de rede';

  @override
  String get libSrcAddTitle => 'Adicionar fonte';

  @override
  String get libSrcLocalFolderSeg => 'Pasta local';

  @override
  String get libSrcProtocolLabel => 'Protocolo';

  @override
  String get libSrcProtoWebDav => 'WebDAV (incl. Nuvens)';

  @override
  String get libSrcProtoFeed => 'Feed M3U / JSON';

  @override
  String get libSrcDisplayNameLabel => 'Nome de exibição (opcional)';

  @override
  String get libSrcWebDavUrlLabel => 'URL WebDAV';

  @override
  String get libSrcUserOptionalLabel => 'Usuário (opcional)';

  @override
  String get libSrcCloudHintTitle => 'Usando nuvem?';

  @override
  String get libSrcCloudGuideBtn => 'Guia';

  @override
  String get libSrcCloudHintSub =>
      'Monte via OpenList / AList / CloudDrive2 como WebDAV e digite a URL acima (suporta 302).';

  @override
  String get libSrcOpenListName => 'Drive OpenList';

  @override
  String get libSrcCloudDrive2Name => 'Drive CloudDrive2';

  @override
  String get libSrcHostRequiredLabel => 'Host / IP *';

  @override
  String get libSrcPortLabel => 'Porta';

  @override
  String get libSrcExportPathRequiredLabel => 'Caminho de export *';

  @override
  String get libSrcNfsExportHelper =>
      'Ative portas inseguras no NAS; rw necessário para excluir/Lixeira';

  @override
  String get libSrcBrowseBtn => 'Procurar';

  @override
  String get libSrcSubdirOptionalLabel => 'Subpasta (opcional)';

  @override
  String get libSrcFeedUrlLabel => 'URL do Feed';

  @override
  String get libSrcFeedFormatLabel => 'Formato';

  @override
  String get libSrcFeedFormatAuto => 'Auto (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'Lista M3U / M3U8';

  @override
  String get libSrcFeedFormatJson => 'JSON / MacCMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (opcional)';

  @override
  String get libSrcAllLocalVideosChip => 'Todos os vídeos locais';

  @override
  String get libSrcLocalLibraryShort => 'Biblioteca local';

  @override
  String get libSrcDirPathLabel => 'Caminho da pasta';

  @override
  String get libSrcPickBtn => 'Procurar';

  @override
  String get libSrcSmbUserLabel => 'Usuário (vazio = convidado)';

  @override
  String get libSrcShareRequiredLabel => 'Compartilhamento *';

  @override
  String get libSrcShareHint => 'movies ou procurar';

  @override
  String get libSrcShareHelper =>
      'Toque em Procurar para selecionar vários; omita /';

  @override
  String get libSrcMultiShareRootHelper =>
      'Escaneia a raiz de cada compartilhamento';

  @override
  String get libSrcDomainOptionalLabel => 'Grupo / Domínio (opcional)';

  @override
  String get libSrcTestConnBtn => 'Testar';

  @override
  String get libSrcSaveAndScanBtn => 'Salvar e escanear';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'Selecionar compartilhamentos ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return '$selected / $total selecionados';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'OK ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Biblioteca demo Web';

  @override
  String libOfflineSourcesSuffix(String count) {
    return ' ($count offline)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return '$count vídeos analisados';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'Falha na análise: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return '$count vídeos em cache local';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'Falha no cache: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return '$count caches locais limpos';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return '$count vídeos restaurados';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return '$count vídeos restaurados da Lixeira';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return '$restored restaurados, $failed falharam. Verifique a pasta original ou nomes duplicados.';
  }

  @override
  String get libRestoreCancelled => 'Restauração cancelada';

  @override
  String libRestoreFailed(String error) {
    return 'Falha ao restaurar: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'Excluir permanentemente?';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return 'Excluir $count vídeos selecionados ($size) para sempre? Irreversível.';
  }

  @override
  String get libPermDeleteBtn => 'Excluir para sempre';

  @override
  String libBatchDeletedPermSnack(String count) {
    return '$count vídeos excluídos permanentemente';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return '$count vídeos movidos para a Lixeira';
  }

  @override
  String get libCleanupCancelled => 'Cancelado';

  @override
  String get libDeleteSourceTitle => 'Remover fonte';

  @override
  String libDeleteSourceBody(String name) {
    return 'Remover \"$name\"?\nIsso limpa os registros da biblioteca sem apagar os arquivos originais no dispositivo ou NAS.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return '\"$name\" removida';
  }

  @override
  String get libSourceEditConfig => 'Editar';

  @override
  String get libSourceRescan => 'Reescanear';

  @override
  String get libSourceSpeedTest => 'Teste de velocidade';

  @override
  String get libScanCancelledNote =>
      ' (parado antes; itens escaneados mantidos)';

  @override
  String get libScanLimitNote => ' (limite atingido; tente uma subpasta)';

  @override
  String libScanSkippedNote(String count) {
    return ', $count pastas com erro ignoradas';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', $count registros antigos limpos';
  }

  @override
  String libScanDoneRemote(
    String name,
    String count,
    String removed,
    String skipped,
    String limit,
    String cancelled,
  ) {
    return 'Escaneado: $count vídeos em \"$name\"$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'Escaneado: $count vídeos em \"$name\", $removed registros antigos limpos';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'Escaneado: $count vídeos em \"$name\"';
  }

  @override
  String libScanFailed(String error) {
    return 'Falha ao escanear: $error';
  }

  @override
  String get libAllFilesAccessTitle => 'Permitir acesso a todos os arquivos';

  @override
  String get libAllFilesAccessBody =>
      'Ocultar pastas exige essa permissão uma única vez. Depois, ocultar e restaurar funciona com um toque.';

  @override
  String get libAllFilesAccessGrantBtn => 'Conceder';

  @override
  String get libAllFilesAccessDeniedSnack =>
      'Acesso negado. Ocultação de pasta cancelada.';

  @override
  String get libMigrateLegacyTitle => 'Migrar vídeos privados antigos?';

  @override
  String get libMigrateLegacyBody =>
      'Os vídeos migrados abrem direto na Biblioteca e no Feed sob seu bloqueio do app.';

  @override
  String libMigrateLegacyDone(String count) {
    return '$count vídeos migrados para downloads privados';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'Migração incompleta: $error';
  }

  @override
  String get libContinueBtn => 'Continuar';

  @override
  String get libLockHideShort => 'Ocultar e bloquear';

  @override
  String get libIosMoveProDesc =>
      'Move vídeos de Fotos para armazenamento privado do app.';

  @override
  String get libIosFilesAppName => 'Arquivos';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return 'Restaurar $count vídeos para $dest?';
  }

  @override
  String libIosLockTitle(String count) {
    return 'Ocultar e bloquear $count vídeos?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'Os vídeos restaurados aparecerão em $dest.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'Os vídeos restaurados aparecerão em $dest como novos itens.';
  }

  @override
  String libIosLockBody(String size) {
    return 'Cerca de $size serão importados; o iOS pedirá para excluir os originais após verificar. Afeta o iCloud. Desinstalar o AIxPlayer apaga vídeos privados—faça backup.';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return 'Restaurado para $dest';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'Movido para armazenamento privado (só AIxPlayer)';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'Incompleto. Atualize a Biblioteca para conferir: $error';
  }

  @override
  String get libIosLockFolderTitle => 'Bloquear e ocultar toda a pasta?';

  @override
  String get libIosLockFolderBody =>
      'Todos os arquivos saem de Arquivos para o AIxPlayer e são apagados se o app for desinstalado. Faça backup.';

  @override
  String get libToggleFolderVisFailed =>
      'Falha ao alterar visibilidade da pasta';

  @override
  String libFolderHiddenSnack(String name) {
    return '\"$name\" ocultada (Só no app)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return '\"$name\" reexibida (galeria reescaneada)';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'Atualizado: $count novos vídeos locais';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'Biblioteca local atualizada ($count vídeos)';
  }

  @override
  String get libNetRefreshFailed =>
      'Falha ao atualizar rede. Verifique a conexão.';

  @override
  String libNetRefreshFailNote(String count) {
    return ', $count fontes falharam';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'Rede atualizada ($count vídeos$removed$failed)';
  }

  @override
  String get libCleanupProName => 'Duplicatas e limpeza de espaço';

  @override
  String get libCleanupProDesc =>
      'Análise de arquivos grandes antigos e duplicatas por assinatura são Pro. Excluir e Lixeira seguem gratuitos.';

  @override
  String libCleanupFailed(String error) {
    return 'Falha na limpeza: $error';
  }

  @override
  String get libIosUnknownLocalSource =>
      'Não foi possível verificar a origem local do vídeo';

  @override
  String libIosDeletedCount(String count) {
    return '$count vídeos excluídos';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return '$count excluídos, $failed falharam (registros mantidos)';
  }

  @override
  String get libLocalTrashEmpty => 'A Lixeira local está vazia';

  @override
  String get libEmptyLocalTrashTitle => 'Esvaziar Lixeira local?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'Exclui todos os vídeos da Lixeira local ($count, $size), inclusive filtrados. Arquivos do app não voltam. Cancelar o aviso do Fotos interrompe tudo.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'Exclui todos os vídeos da Lixeira local ($count, $size), inclusive filtrados. Arquivos do app não voltam.';
  }

  @override
  String get libConfirmEmptyBtn => 'Esvaziar';

  @override
  String get libEmptyTrashCancelled =>
      'Cancelado. Todos os vídeos foram mantidos.';

  @override
  String libEmptyTrashFailed(String error) {
    return 'Incompleto: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return '.swipe_trash esvaziada ($count arquivos liberados)';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'Restaurado: $title';
  }

  @override
  String get libAiSearchProName => 'Busca semântica IA';

  @override
  String get libAiSearchProDesc =>
      'Busca semântica e reclassificação entre bibliotecas são Pro. Busca por palavra-chave e filtros de tag seguem gratuitos.';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'Layout: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'Escolher layout';

  @override
  String get libSortNewestShort => 'Mais novos';

  @override
  String get libSortOldestShort => 'Mais antigos';

  @override
  String get libSortNameAscShort => 'Nome A–Z';

  @override
  String get libSortNameDescShort => 'Nome Z–A';

  @override
  String get libSortSizeDescShort => 'Maiores';

  @override
  String get libSortSizeAscShort => 'Menores';

  @override
  String get libSortDurationDescShort => 'Mais longos';

  @override
  String get libSortDurationAscShort => 'Mais curtos';

  @override
  String get libSortLastPlayed => 'Recentes';

  @override
  String get libSortPlayCountDescShort => 'Mais vistos';

  @override
  String get libSortPlayCountAscShort => 'Menos vistos';

  @override
  String get libSortColdLargeShort => 'Grandes parados';

  @override
  String get libEmptyTrashIos => 'A Lixeira está vazia';

  @override
  String get libEmptyTrashSwipe => 'A Lixeira (.swipe_trash) está vazia';

  @override
  String get libEmptyUnwatched => 'Nenhum vídeo não assistido';

  @override
  String get libEmptyDisliked => 'Nenhum vídeo rejeitado';

  @override
  String get libEmptyCached => 'Nenhum vídeo de rede em cache';

  @override
  String libEmptySizeFilter(String range) {
    return 'Nenhum vídeo nesta faixa de tamanho ($range)';
  }

  @override
  String get libEmptyTagFilter => 'Nenhum vídeo corresponde às categorias/tags';

  @override
  String get libEmptyNetwork =>
      'Nenhum vídeo de rede ainda. Suporta SMB / NFS / WebDAV.';

  @override
  String get libEmptyLocal =>
      'Nenhum vídeo local ainda. Escaneie o aparelho ou adicione uma pasta.';

  @override
  String get libTagFilterSheetTitle => 'Filtrar por categoria e tag';

  @override
  String get libManageCatsBtn => 'Gerenciar';

  @override
  String get libSearchCatOrTagHint => 'Buscar categorias ou tags…';

  @override
  String get libCatGroupSelected => 'Grupo selecionado';

  @override
  String get libFilterWholeCat => 'Filtrar grupo';

  @override
  String get libCatTagFilterChip => 'Tags';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'Tags ($count)';
  }

  @override
  String get libSortNewestOpt => 'Mais novos primeiro';

  @override
  String get libSortOldestOpt => 'Mais antigos primeiro';

  @override
  String get libSortSizeDescOpt => 'Tamanho: maiores primeiro';

  @override
  String get libSortSizeAscOpt => 'Tamanho: menores primeiro';

  @override
  String get libSortNameAscOpt => 'Nome: A–Z';

  @override
  String get libSortNameDescOpt => 'Nome: Z–A';

  @override
  String get libSortDurationDescOpt => 'Duração: maiores primeiro';

  @override
  String get libSortDurationAscOpt => 'Duração: menores primeiro';

  @override
  String get libSortPlayCountDescOpt => 'Mais reproduzidos';

  @override
  String get libSortPlayCountAscOpt => 'Menos reproduzidos';

  @override
  String get libSortColdLargeOpt => 'Grandes parados primeiro';

  @override
  String get libCloseSortMenu => 'Fechar ordenação';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first ($count offline)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nMostrando registros em cache; vídeos em cache seguem reproduzíveis.';
  }

  @override
  String get libCheckingSourcesBtn => 'Verificando';

  @override
  String get libSortModeTooltip => 'Ordenar';

  @override
  String get libClearFiltersBtn => 'Limpar filtros';

  @override
  String get libRestoreToPhotosBtn => 'Restaurar para Fotos';

  @override
  String get libRestoreBtn => 'Restaurar';

  @override
  String get libBatchClearCacheBtn => 'Limpar cache';

  @override
  String get libBatchCacheSelectedBtn => 'Cache';

  @override
  String get libBatchAiEnrichBtn => 'Tag IA';

  @override
  String get libIosMovingBanner =>
      'Movendo e verificando vídeos. Mantenha o app aberto.';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (toque alterna · segure escolhe)';
  }

  @override
  String get libSearchVideosHint => 'Buscar vídeos…';

  @override
  String get libClearSearchTooltip => 'Limpar busca';

  @override
  String get libMoreActionsTooltip => 'Mais';

  @override
  String libScanAllLocalDone(String count) {
    return 'Escaneamento concluído: $count vídeos encontrados';
  }

  @override
  String get libMigrateLegacyMenu => 'Migrar vídeos privados antigos';

  @override
  String get libScanAllLocalMenu => 'Escanear todos os vídeos locais';

  @override
  String get libCacheTasksMenu => 'Downloads e cache';

  @override
  String get libManageSourceTooltip => 'Opções da fonte';

  @override
  String get libFilterUnwatched => 'Não vistos';

  @override
  String get libFilterCached => 'Em cache';

  @override
  String get libEmptyLocalTrashTooltip => 'Esvaziar Lixeira local';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'Escaneando WebDAV: $dirs pastas · $videos vídeos · $concurrency×';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return 'Escaneando $protocol: $dirs pastas · $videos vídeos$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · $count ignoradas';
  }

  @override
  String get libStopBtn => 'Parar';

  @override
  String get libAddNetworkSourceBtn => 'Adicionar fonte de rede';

  @override
  String get libCurrentFolderEmpty => 'Nenhum vídeo nesta pasta';

  @override
  String get libBackToRootBtn => 'Voltar à raiz';

  @override
  String get libFolderLockProName => 'Pastas privadas ocultas';

  @override
  String get libFolderLockProDesc =>
      'Pastas bloqueadas ficam visíveis apenas no AIxPlayer e ocultas da galeria. Faça upgrade para o Pro.';

  @override
  String libSpeedTestTitle(String name) {
    return 'Teste de velocidade · $name';
  }

  @override
  String get libSpeedTestRunning =>
      'Testando latência e velocidade de leitura…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'Latência: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'Leitura: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'Amostra: $mb MB / ${sec}s';
  }

  @override
  String get libSpeedTestNoVideos => 'Sem vídeos nesta fonte para medir taxa';

  @override
  String get libSpeedTestNoSample => 'Não foi possível medir a taxa';

  @override
  String libSpeedTestQuality(String quality) {
    return 'Avaliação: $quality';
  }

  @override
  String get libSpeedTestFailed => 'Falha no teste de velocidade';

  @override
  String get libSpeedTestRetestBtn => 'Retestar';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return '$count repr.';
  }

  @override
  String get proBenefitNasUploadTitle => 'Upload Local Videos to NAS';

  @override
  String get proBenefitNasUploadSub =>
      'Batch & folder upload to SMB, WebDAV, and NFS with optional local space cleanup.';

  @override
  String get nasUploadFeatureName => 'Upload to NAS';

  @override
  String get nasUploadProDesc =>
      'Upload single videos, multi-selected batches, or whole folders from your device to SMB, WebDAV, or NFS shares with remote folder browsing, conflict handling, and optional local cleanup.';

  @override
  String get nasUploadActionLabel => 'Upload to NAS';

  @override
  String get nasUploadFolderActionLabel => 'Upload folder to NAS';

  @override
  String get nasUploadPickLocalBtn => 'Upload local videos';

  @override
  String get nasUploadSheetTitle => 'Upload to NAS';

  @override
  String nasUploadSummaryCount(String count, String size) {
    return '$count video(s) to upload ($size)';
  }

  @override
  String get nasUploadNoSourcesTitle => 'No writable NAS sources configured';

  @override
  String get nasUploadNoSourcesSub =>
      'Add an SMB, WebDAV, or NFS source in Library → Network first to upload local videos.';

  @override
  String get nasUploadSelectTargetLabel => 'Target NAS source';

  @override
  String get nasUploadTargetDirLabel => 'Target folder';

  @override
  String get nasUploadRootDirLabel => 'Root';

  @override
  String get nasUploadNewFolderBtn => 'New folder';

  @override
  String get nasUploadNewFolderTitle => 'Create remote folder';

  @override
  String get nasUploadNewFolderHint => 'Folder name (e.g. PhoneBackup)';

  @override
  String get nasUploadDirEmpty => 'No subfolders here';

  @override
  String get nasUploadConflictLabel => 'If file exists';

  @override
  String get nasUploadConflictRename => 'Auto-rename';

  @override
  String get nasUploadConflictSkip => 'Skip';

  @override
  String get nasUploadConflictOverwrite => 'Overwrite';

  @override
  String get nasUploadDeleteLocalTitle => 'Clean up local source after upload';

  @override
  String get nasUploadDeleteLocalSub =>
      'Only removes successfully uploaded files per your delete preference to free phone storage';

  @override
  String get nasUploadStartBtn => 'Start upload';

  @override
  String nasUploadEnqueuedToast(String count) {
    return 'Added $count video(s) to upload queue';
  }

  @override
  String get nasUploadViewProgressBtn => 'View';

  @override
  String libCacheTabUploads(String count) {
    return 'Uploads ($count)';
  }

  @override
  String libCacheTabUploadsActive(String count, String active) {
    return 'Uploads ($count · $active active)';
  }

  @override
  String get proTierYear1 => '1-Year Pro';

  @override
  String get proTierYear3 => '3-Year Pro';

  @override
  String get proTierYear5 => '5-Year Pro';

  @override
  String proActivatedStatusWithExpiry(
    String tier,
    String id,
    String date,
    int days,
  ) {
    return 'Active: $tier (ID $id) · Valid until $date (${days}d left)';
  }

  @override
  String proValidUntilShort(String date) {
    return 'Valid until $date';
  }

  @override
  String get proClockRollbackWarning =>
      'System clock rollback detected. Term-based Pro access is paused until automatic date & time are restored (lifetime keys are unaffected).';

  @override
  String get proPlanYear1Title => '1-Year Plan';

  @override
  String get proPlanYear1Sub => 'Easy start · 1 full year of Pro';

  @override
  String get proPlanYear3Title => '3-Year Plan';

  @override
  String get proPlanYear3Sub => 'Legacy plan (discontinued)';

  @override
  String get proPlanLifetimeTitle => 'Lifetime Plan';

  @override
  String get proPlanLifetimeSub =>
      'Just ¥5 more · True lifetime · Future updates included';

  @override
  String get proPlanRecommendedBadge => 'BEST VALUE';

  @override
  String get proFreeAlwaysAvailableNote =>
      'Free tier includes local/NAS playback, manual tags, 4 themes, and 3 sniffed downloads/day. Core free features remain available forever even after a term plan expires.';

  @override
  String proCopiedMallUrl(String url) {
    return 'Copied store link: $url';
  }

  @override
  String get proCopiedMallUrlGuide =>
      'Copied authorized store link. Open in your browser to purchase and receive your key automatically.';

  @override
  String get proCopyMallBuyBtn => 'Copy Authorized Store Link';

  @override
  String get proOpenMallBuyBtn => 'Open Authorized Store';

  @override
  String get proOpenGithubBtn => 'Open GitHub Repository';

  @override
  String proSupportQqFooter(String group) {
    return 'Support · chat · feedback · custom requests: QQ Group $group (tap to copy)';
  }

  @override
  String get welcomeDialogTitle => 'Welcome to AIxPlayer';

  @override
  String get welcomeTagline =>
      'A local short-video player even better than TikTok';

  @override
  String get welcomePoint1Title => 'Privacy & Security Promise';

  @override
  String get welcomePoint1Body =>
      'AIxPlayer never uploads your local files. Zero ads, zero telemetry, zero hidden background malware — open source for full transparency.';

  @override
  String get welcomePoint2Title => 'Free Tier Covers Everyday Use';

  @override
  String get welcomePoint2Body =>
      'Local & NAS playback, manual tags, 4 free themes, and 3 sniffed downloads/day stay free — built with passion.';

  @override
  String get welcomePoint3Title => 'A Note from the Developer';

  @override
  String get welcomePoint3Body =>
      'Built by a developer with years of mobile experience, spending billions of tokens on top-tier paid AI models over weeks of late nights. If you enjoy it, consider a Pro plan to support ongoing updates — thanks to AI lowering software costs, great tools can stay affordable and keep evolving.';

  @override
  String get welcomeViewDetailsBtn => 'Learn More';

  @override
  String get welcomeConfirmBtn => 'Got It, Let\'s Go';

  @override
  String get aboutAppTitle => 'About App & Author';

  @override
  String get aboutAppEntrySub => 'Version, updates & developer note';

  @override
  String get aboutTrustBadges => 'No Ads · No Telemetry · Data Stays Local';

  @override
  String get aboutPrivacyTitle => 'Privacy & Security Promise';

  @override
  String get aboutPrivacyPoint1 =>
      'Never uploads your local videos, photos, or private files.';

  @override
  String get aboutPrivacyPoint2 =>
      'No background viruses, trojans, stealth tasks, or hidden tracking.';

  @override
  String get aboutPrivacyPoint3 =>
      'No splash ads or commercial telemetry — watch history stays strictly on your device.';

  @override
  String get aboutPrivacyPoint4 =>
      'Open-source codebase for auditing; Pro keys use offline Ed25519 verification with no account required.';

  @override
  String get aboutAuthorTitle => 'About the Author & Story';

  @override
  String get aboutAuthorParagraph1 =>
      'I am an indie developer with years of mobile engineering experience. To build a truly smooth, private, no-nonsense local & NAS short-video player, I spent weeks of late nights in the AI era leveraging top-tier paid models and billions of tokens to polish AIxPlayer.';

  @override
  String get aboutAuthorParagraph2 =>
      'The free tier already covers everyday needs for most users — feel free to enjoy it as long as you like.';

  @override
  String get aboutAuthorParagraph3 =>
      'If AIxPlayer genuinely helps you, consider supporting with a Pro plan. Pricing is kept modest (1-Year ¥4.9 / Lifetime ¥9.9) — AI has brought software costs down, and I hope fair pricing helps thoughtful indie software survive and keep improving.';

  @override
  String get aboutLinksTitle => 'Support & Community';

  @override
  String get aboutViewProBtn => 'View Pro Benefits & 2-Tier Pricing';

  @override
  String aboutCopyQqBtn(String group) {
    return 'Copy QQ Group $group';
  }

  @override
  String get aboutCopyQqSub => 'Support · chat · feedback · custom requests';

  @override
  String get aboutCopyGithubBtn => 'Copy GitHub Repository URL';

  @override
  String get proPasteKeyTooltip => 'Paste from clipboard';

  @override
  String get proActivateBuyCardTitle => 'No key yet? View Benefits & Plans';

  @override
  String get proActivateBuyCardSubZh => '1-Year ¥4.9 · Lifetime ¥9.9';

  @override
  String get proActivateBuyCardSubIntl =>
      'View Pro benefits & get a license key';

  @override
  String proActivateSupportQqLine(String group) {
    return 'QQ Group $group (support/custom · tap to copy)';
  }

  @override
  String proActivateSupportQqBuyLine(String group) {
    return 'QQ Group $group (buy/support/custom · tap to copy)';
  }

  @override
  String get proHowToBuyStepsQqZh =>
      '1. Copy the official QQ group number below and join\n2. Contact the admin to get your offline key (AIX-...)\n3. Paste it back in the app to unlock all Pro features';

  @override
  String proCopyQqGroupBuyBtn(String group) {
    return 'Copy QQ Group $group to Buy';
  }

  @override
  String proPlanSelectedDialogTitle(String plan, String price) {
    return '$plan ($price)';
  }

  @override
  String proPlanSelectedDialogBodyQq(String group, String plan) {
    return 'Offline license keys are issued via our community group. Join official QQ group $group and message the admin for \"$plan\". Paste your AIX-... key back here to unlock instantly.';
  }

  @override
  String proPlanSelectedDialogBodyMall(String plan) {
    return 'Tap below to open the authorized store, choose \"$plan\", and receive your offline key (AIX-...) automatically.';
  }

  @override
  String proPlanSelectedDialogBodyIntl(String plan) {
    return 'Tap below to open the official GitHub repository and open an Issue mentioning \"$plan\" to request your offline key (AIX-...).';
  }

  @override
  String get setNetCachePlaybackSection => 'Playback Buffer & Preload';

  @override
  String get setNetCacheBufferCapTitle => 'Player Buffer Limit';

  @override
  String get setNetCacheBufferCapSheetTitle => 'Select Player Buffer Limit';

  @override
  String get setNetCachePreloadModeTitle => 'Adjacent Video Preload';

  @override
  String get setNetCachePreloadModeSheetTitle => 'Select Preload Mode';

  @override
  String get playerBufferAdaptiveAuto => 'Smart Adaptive (Recommended)';

  @override
  String get playerBufferAdaptiveAutoDesc =>
      'Dynamically tunes buffer ceiling, HTTP window, and preload budget from live throughput, TTFB, and video bitrate';

  @override
  String get playerBufferLight8Mb => '8 MB (Fast Start)';

  @override
  String get playerBufferLight8MbDesc =>
      'Minimal memory & instant start, ideal for low-RAM phones or cellular networks';

  @override
  String get playerBufferBalanced32Mb => '32 MB (Balanced · Recommended)';

  @override
  String get playerBufferBalanced32MbDesc =>
      'Balanced first-frame speed and smooth seek-back caching (neighbor preloads stay 4 MB)';

  @override
  String get playerBufferLarge64Mb => '64 MB (Large)';

  @override
  String get playerBufferLarge64MbDesc =>
      'Larger read-ahead & seek-back window for high-bitrate 4K NAS streams';

  @override
  String get playerBufferUltra128Mb => '128 MB (Ultra)';

  @override
  String get playerBufferUltra128MbDesc =>
      'Maximum demuxer cache for high-RAM devices on fast wired/Wi-Fi LANs';

  @override
  String get feedPreloadOff => 'Off';

  @override
  String get feedPreloadOffDesc =>
      'Load only the active video; zero background bandwidth or NAS concurrency';

  @override
  String get feedPreloadLight => 'Light (Recommended)';

  @override
  String get feedPreloadLightDesc =>
      'Preloads 4 MB / 2 s of the next video only after the current video starts rendering';

  @override
  String get feedPreloadAggressive => 'Aggressive';

  @override
  String get feedPreloadAggressiveDesc =>
      'Preloads both adjacent directions after playback starts for instant back-and-forth swiping';

  @override
  String get libBatchMoveBtn => 'Move';

  @override
  String get moveToFolderSheetTitle => 'Move to Folder';

  @override
  String moveToFolderSummaryCount(String count) {
    return 'Move $count video(s) physically';
  }

  @override
  String get moveToFolderHintBanner =>
      'Files will be physically moved to the target folder (visible on other devices via NAS). Favorites, tags, progress, and covers are preserved.';

  @override
  String get moveToFolderConfirmBtn => 'Move Here';

  @override
  String get moveToFolderLocalRootLabel => 'Storage Root';

  @override
  String get moveToFolderNewFolderTitle => 'New Folder';

  @override
  String get moveToFolderNewFolderHint => 'Folder name (e.g. Favorites)';

  @override
  String get moveToFolderMultiSourceError =>
      'Selected videos belong to multiple sources. Please filter to a single source before moving.';

  @override
  String get moveToFolderUnsupportedSource =>
      'This source does not support moving files.';

  @override
  String get moveToFolderCrossShareUnsupported =>
      'Moving across SMB share roots is not supported yet.';

  @override
  String get moveToFolderWebDavUnsupported =>
      'This WebDAV server does not support server-side MOVE.';

  @override
  String get moveToFolderNeedPermissionTitle => 'All Files Access Required';

  @override
  String get moveToFolderNeedPermissionBody =>
      'On Android 11+, moving local videos to another folder requires All Files Access permission. Open settings now?';

  @override
  String moveToFolderProgress(String current, String total) {
    return 'Moving $current/$total…';
  }

  @override
  String moveToFolderDoneSummary(String moved, String skipped, String failed) {
    return 'Done: $moved moved, $skipped skipped, $failed failed';
  }

  @override
  String get debugLogTitle => 'Debug Logs';

  @override
  String get debugLogEntrySubOff =>
      'Disabled · Enable only for troubleshooting';

  @override
  String debugLogEntrySubOn(String count) {
    return 'Enabled · $count entries';
  }

  @override
  String get debugLogSearchHint => 'Search logs…';

  @override
  String get debugLogPrevMatch => 'Previous match';

  @override
  String get debugLogNextMatch => 'Next match';

  @override
  String get debugLogFilterAll => 'All';

  @override
  String get debugLogFilterError => 'Error';

  @override
  String get debugLogFilterWarn => 'Warn';

  @override
  String get debugLogFilterPerf => 'Perf';

  @override
  String get debugLogFilterInfo => 'Info';

  @override
  String get debugLogEmptyDisabled =>
      'Debug logging is off.\nEnable it below and reproduce the issue to collect diagnostic logs.';

  @override
  String get debugLogEmptyNoMatches =>
      'No log entries match your current filter or search.';

  @override
  String get debugLogEmptyWaiting =>
      'Logging is active. Waiting for new entries…\n(Play or swipe videos to capture timing and status logs)';

  @override
  String get debugLogCopyBtn => 'Copy Logs';

  @override
  String get debugLogExportBtn => 'Download / Export';

  @override
  String get debugLogFeedbackBtn => 'Copy Bug Report Template';

  @override
  String debugLogCopiedSnack(String count) {
    return 'Copied debug logs ($count entries, secrets redacted)';
  }

  @override
  String get debugLogLineCopiedSnack => 'Log entry copied';

  @override
  String get debugLogFeedbackCopiedSnack =>
      'Copied report template. Paste it and add issue details.';

  @override
  String get debugLogExportedSnack => 'Debug log exported to file';

  @override
  String get debugLogExportFallbackSnack =>
      'Save canceled — copied logs to clipboard instead';

  @override
  String get debugLogExportDialogTitle => 'Export Debug Logs';

  @override
  String get debugLogSwitchTitle => 'Enable Debug Logging';

  @override
  String debugLogSwitchSubOn(String count) {
    return 'Local only · $count entries captured';
  }

  @override
  String get debugLogSwitchSubOff =>
      'Off by default · Keeps recent errors in memory only';

  @override
  String get debugLogMaxLinesTitle => 'Max Log Lines';

  @override
  String debugLogMaxLinesSub(String current) {
    return 'Current $current lines (default 5000)';
  }

  @override
  String get debugLogMaskPathsTitle => 'Hide Filenames & Paths on Export';

  @override
  String get debugLogMaskPathsSub =>
      'Passwords, tokens, and license keys are always redacted';

  @override
  String get debugLogClearTitle => 'Clear All Logs';

  @override
  String get debugLogClearSub => 'Deletes both in-memory and local log file';

  @override
  String get debugLogClearConfirmTitle => 'Clear debug logs?';

  @override
  String get debugLogClearConfirmBody =>
      'All saved log entries will be deleted permanently.';

  @override
  String get debugLogClearedSnack => 'All debug logs cleared';

  @override
  String get debugLogPrivacyNotice =>
      'Stored locally only · Never auto-uploaded · Exported only when you tap Copy or Export';

  @override
  String get debugLogJumpBottomTooltip => 'Jump to latest';

  @override
  String get debugLogClearTooltip => 'Clear logs';
}

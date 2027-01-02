import 'package:flutter_animation_progress_bar/flutter_animation_progress_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/duration_constants.dart';
import 'package:smooth_app/helpers/analytics_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/food_preferences/food_preferences_controller.dart';
import 'package:smooth_app/pages/food_preferences/models/pending_preferences.dart';
import 'package:smooth_app/pages/food_preferences/pages/introduction_page.dart';
import 'package:smooth_app/pages/food_preferences/pages/summary_page.dart';
import 'package:smooth_app/pages/food_preferences/preferences_page_projects.dart';
import 'package:smooth_app/pages/food_preferences/widgets/attribute_group_page.dart';
import 'package:smooth_app/pages/food_preferences/widgets/food_preferences_navigation_bar.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';
import 'package:smooth_app/widgets/v2/smooth_topbar2.dart';

class FoodPreferencesPage extends StatefulWidget {
  const FoodPreferencesPage({required this.project, super.key});

  final PreferencesPageProjects project;

  @override
  State<FoodPreferencesPage> createState() => _FoodPreferencesPageState();
}

class _FoodPreferencesPageState extends State<FoodPreferencesPage> {
  late final FoodPreferencesController _controller;
  late final PendingPreferences _pendingPreferences;

  List<AttributeGroup>? _attributeGroups;
  bool _isInitialized = false;
  bool _isLoading = true;
  bool _isSaving = false; // prevents two saves from running at the same time

  @override
  void initState() {
    super.initState();
    _loadAttributeGroups();
  }

  Future<void> _loadAttributeGroups() async {
    setState(() {
      _isLoading = true;
    });

    // Try to fetch attribute groups for the specific project
    final List<AttributeGroup>? fetchedGroups = await widget.project
        .fetchAttributeGroups();

    if (fetchedGroups != null && fetchedGroups.isNotEmpty) {
      _attributeGroups = fetchedGroups;
    } else if (widget.project == PreferencesPageProjects.food) {
      // Fallback to ProductPreferences for foods project
      if (mounted) {
        final ProductPreferences productPreferences = context
            .read<ProductPreferences>();
        _attributeGroups = productPreferences.attributeGroups;
      }
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
      _initializeController();
    }
  }

  void _initializeController() {
    final UserPreferences userPreferences = context.read<UserPreferences>();

    if (_attributeGroups == null ||
        _attributeGroups!.isEmpty ||
        _isInitialized) {
      return;
    }

    _controller = FoodPreferencesController(
      attributeGroups: _attributeGroups!,
      showIntroduction: true,
      showSummary: true,
      startAtSummary: userPreferences.hasCompletedPreferencesWizard(
        widget.project,
      ),
    )..addListener(_onControllerChanged);

    _pendingPreferences = PendingPreferences(
      userPreferences: userPreferences,
      attributeGroups: _attributeGroups!,
      project: widget.project,
    )..addListener(_onPendingPreferencesChanged);

    _isInitialized = true;
  }

  @override
  void dispose() {
    if (_isInitialized) {
      _controller
        ..removeListener(_onControllerChanged)
        ..dispose();
      _pendingPreferences
        ..removeListener(_onPendingPreferencesChanged)
        ..dispose();
    }
    super.dispose();
  }

  void _onControllerChanged() {
    setState(() {});
  }

  void _onPendingPreferencesChanged() {
    setState(() {});
  }

  String _getPageTitle(AppLocalizations appLocalizations) {
    if (_controller.isIntroductionPage) {
      return appLocalizations.food_preferences_page_title_introduction;
    }

    if (_controller.isSummaryPage) {
      return appLocalizations.food_preferences_page_title_summary;
    }

    final AttributeGroup? currentGroup = _controller.currentAttributeGroup;
    if (currentGroup != null) {
      return currentGroup.name ?? currentGroup.id ?? '';
    }

    return '';
  }

  List<Widget> _buildPageWidgets() {
    final List<Widget> pages = <Widget>[];

    if (_controller.showIntroduction) {
      pages.add(IntroductionPage(attributeGroups: _controller.attributeGroups));
    }

    for (final AttributeGroup group in _controller.attributeGroups) {
      pages.add(AttributeGroupPage(attributeGroup: group));
    }

    if (_controller.showSummary) {
      pages.add(
        SummaryPage(
          onEditGroup: (int groupIndex) {
            final int pageIndex = _controller.getPageIndexForGroupIndex(
              groupIndex,
            );
            _controller.goToPage(
              pageIndex,
              animate: false,
            );
          },
        ),
      );
    }

    return pages;
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);

    // Show loading state while fetching attribute groups
    if (_isLoading) {
      return SmoothScaffold(
        appBar: SmoothTopBar2(
          title: appLocalizations.food_preferences_page_title_introduction,
          productType: widget.project.productType,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    // Show error state if attribute groups failed to load
    if (!_isInitialized) {
      return SmoothScaffold(
        appBar: SmoothTopBar2(
          title: appLocalizations.food_preferences_page_title_introduction,
          productType: widget.project.productType,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                appLocalizations.food_preferences_error_loading,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: MEDIUM_SPACE),
              ElevatedButton(
                onPressed: _loadAttributeGroups,
                child: Text(appLocalizations.retry_button_label),
              ),
            ],
          ),
        ),
      );
    }

    return ChangeNotifierProvider<PendingPreferences>.value(
      value: _pendingPreferences,
      child: SmoothScaffold(
        appBar: SmoothTopBar2(
          title: _getPageTitle(appLocalizations),
          productType: widget.project.productType,
          forceMultiLines: true,
          elevationOnScroll: false,
          topWidget: PreferredSize(
            preferredSize: const Size(
              double.infinity,
              10.0 + SMALL_SPACE + VERY_SMALL_SPACE,
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.only(
                start: MEDIUM_SPACE,
                end: MEDIUM_SPACE,
                top: SMALL_SPACE,
                bottom: VERY_SMALL_SPACE,
              ),
              child: _controller.progress == 1
                  ? null
                  : FAProgressBar(
                      animatedDuration: SmoothAnimationsDuration.short,
                      currentValue: _controller.progress,
                      maxValue: 1,
                    ),
            ),
          ),
        ),
        body: SafeArea(
          bottom: false,
          child: Column(
            children: <Widget>[
              Expanded(
                child: PageView(
                  controller: _controller.pageController,
                  onPageChanged: _controller.onPageChanged,
                  children: _buildPageWidgets(),
                ),
              ),
              FoodPreferencesNavigationBar(
                isFirstPage: _controller.isFirstPage,
                isLastPage: _controller.isLastPage,
                isSummaryPage: _controller.isSummaryPage,
                isSaving: _isSaving,
                onPrevious: _controller.previousPage,
                onNext: _controller.nextPage,
                onFinish: _onFinish,
                onLater: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onFinish() async {
    if (_isSaving) {
      // there is already an active save
      return;
    }
    setState(() {
      _isSaving = true;
    });
    try {
      final UserPreferences userPreferences = context.read<UserPreferences>();
      if (!userPreferences.hasCompletedPreferencesWizard(widget.project)) {
        // Keep an interrupted first save from looking like a completed wizard
        await userPreferences.setPreferencesWizardCompleted(
          false,
          widget.project,
        );
      }
      await _pendingPreferences.saveAll();
      await userPreferences.setPreferencesWizardCompleted(true, widget.project);
      AnalyticsHelper.trackEvent(AnalyticsEvent.foodPreferenceSaved);
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).food_preferences_save_error,
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving =
              false; // make sure the user can retry saving his preferences
        });
      }
    }
  }
}

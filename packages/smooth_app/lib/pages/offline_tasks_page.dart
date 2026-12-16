import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/background/background_task_manager.dart';
import 'package:smooth_app/background/background_task_progressing.dart';
import 'package:smooth_app/background/background_task_queue.dart';
import 'package:smooth_app/background/operation_type.dart';
import 'package:smooth_app/background/work_type.dart';
import 'package:smooth_app/database/dao_instant_string.dart';
import 'package:smooth_app/database/dao_int.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/generic_lib/bottom_sheets/smooth_bottom_sheet.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/widgets/smooth_app_bar.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';

class OfflineTaskPage extends StatefulWidget {
  const OfflineTaskPage();

  @override
  State<OfflineTaskPage> createState() => _OfflineTaskState();
}

class _OfflineTaskState extends State<OfflineTaskPage> {
  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final LocalDatabase localDatabase = context.watch<LocalDatabase>();
    final DaoInstantString daoInstantString = DaoInstantString(localDatabase);
    final DaoInt daoInt = DaoInt(localDatabase);
    final Map<String, BackgroundTaskQueue> queues =
        <String, BackgroundTaskQueue>{};
    final List<String> taskIds = <String>[];
    for (final BackgroundTaskQueue queue in BackgroundTaskQueue.values) {
      final List<String> list = localDatabase.getAllTaskIds(queue.tagTaskQueue);
      taskIds.addAll(list);
      for (final String taskId in list) {
        queues[taskId] = queue;
      }
    }
    return SmoothScaffold(
      appBar: SmoothAppBar(
        title: Text(appLocalizations.background_task_title, maxLines: 2),
        actions: <Widget>[
          IconButton(
            onPressed: () => BackgroundTaskManager.runAgain(
              localDatabase,
              forceNowIfPossible: true,
            ),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: taskIds.isEmpty
          ? Center(child: Text(appLocalizations.background_task_list_empty))
          : ListView.builder(
              itemCount: taskIds.length,
              itemBuilder: (BuildContext context, int index) {
                final String taskId = taskIds[index];
                final String? status = daoInstantString.get(
                  BackgroundTaskManager.taskIdToErrorDaoInstantStringKey(
                    taskId,
                  ),
                );
                final String failureCountKey =
                    BackgroundTaskManager.taskIdToCountDaoIntKey(taskId);
                final String staleStatusKey =
                    BackgroundTaskManager.taskIdToStaleStatusDaoIntKey(taskId);
                final int? failureCount = daoInt.get(failureCountKey);
                final int? staleStatus = daoInt.get(staleStatusKey);
                final String barcode = OperationType.getBarcode(taskId);
                final int? totalSize = OperationType.getTotalSize(taskId);
                final int? soFarSize = OperationType.getSoFarSize(taskId);
                final String? workText = _getWorkText(taskId);
                final String info;
                if (barcode != BackgroundTaskProgressing.noBarcode) {
                  info = '$barcode ';
                } else if (totalSize != null && soFarSize != null) {
                  info =
                      '${(100 * soFarSize) ~/ totalSize}% ${workText == null ? '' : '- $workText '}';
                } else {
                  info = '';
                }
                final BackgroundTaskQueue queue = queues[taskId]!;
                final String? productType = OperationType.getProductType(
                  taskId,
                );
                final String taskLabel =
                    '$info'
                    '(${OperationType.getOperationType(taskId)?.getLabel(appLocalizations) ?? appLocalizations.background_task_operation_unknown})'
                    '${productType == null ? '' : ' ($productType)'}';
                return ListTile(
                  leading: Icon(queue.iconData),
                  onTap: () async {
                    final SmoothColorsThemeExtension extension = context
                        .extension<SmoothColorsThemeExtension>();
                    // true: stop, false: retry (un-stale), null: keep.
                    final bool? stopTask =
                        await showSmoothAlertModalSheet<bool?>(
                          context: context,
                          title: appLocalizations.background_task_question_stop,
                          // Full width, even when the label is short.
                          message: SizedBox(
                            width: double.infinity,
                            child: Text(taskLabel),
                          ),
                          type: SmoothModalSheetType.error,
                          actionLabels: <String>[
                            appLocalizations.background_task_keep_button,
                            if (staleStatus != null)
                              appLocalizations.background_task_retry_button,
                            appLocalizations.background_task_stop_button,
                          ],
                          actionIcons: <Widget>[
                            Icon(
                              Icons.check_circle_rounded,
                              color: extension.success,
                            ),
                            if (staleStatus != null)
                              Icon(
                                Icons.refresh_rounded,
                                color: extension.warning,
                              ),
                            Icon(Icons.cancel_rounded, color: extension.error),
                          ],
                          actionValues: <bool?>[
                            null,
                            if (staleStatus != null) false,
                            true,
                          ],
                        );
                    switch (stopTask) {
                      case null:
                        return;
                      case true:
                        await BackgroundTaskManager.getInstance(
                          localDatabase,
                          queue: queue,
                        ).removeTaskAsap(taskId);
                        return;
                      case false:
                        await daoInt.put(failureCountKey, null);
                        await daoInt.put(staleStatusKey, null);
                        return;
                    }
                  },
                  title: Badge(
                    backgroundColor: staleStatus == null
                        ? Colors.red
                        : Colors.grey,
                    textColor: Colors.white,
                    label: failureCount == null ? null : Text('$failureCount'),
                    child: Text(taskLabel),
                  ),
                  subtitle: Text(_getMessage(status, appLocalizations)),
                  trailing: const Icon(Icons.clear),
                );
              },
            ),
    );
  }

  String _getMessage(
    String? status,
    AppLocalizations appLocalizations,
  ) {
    switch (status) {
      case null:
        return appLocalizations.background_task_run_not_started;
      case BackgroundTaskManager.taskStatusStarted:
        return appLocalizations.background_task_run_started;
      case BackgroundTaskManager.taskStatusNoInternet:
        return appLocalizations.background_task_error_no_internet;
      case BackgroundTaskManager.taskStatusStopAsap:
        return appLocalizations.background_task_run_to_be_deleted;
    }
    // "startsWith" because there's some kind of "chr(13)" at the end.
    if (status.startsWith(
      'Exception: JSON expected, html found: <head><title>504 Gateway Time-out</title></head>',
    )) {
      return appLocalizations.background_task_error_server_time_out;
    }
    return status;
  }

  String? _getWorkText(String taskId) {
    final String? work = OperationType.getWork(taskId);
    if (work == null || work.isEmpty) {
      return null;
    }
    final (WorkType workType, ProductType productType)? item = WorkType.extract(
      work,
    );
    if (item != null) {
      return '${item.$1.englishLabel} (${item.$2.offTag})';
    }
    return 'Unknown work ($work)!';
  }
}

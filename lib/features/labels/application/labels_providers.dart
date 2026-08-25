import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/user_label.dart';
import '../../../core/network/dio_providers.dart';
import '../data/labels_repository.dart';

final labelsRepositoryProvider = Provider<LabelsRepository>((ref) {
  return LabelsRepository(ref.watch(apiDioProvider));
});

class LabelsController extends AsyncNotifier<List<UserLabel>> {
  @override
  Future<List<UserLabel>> build() {
    return ref.read(labelsRepositoryProvider).getAll();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(labelsRepositoryProvider).getAll());
  }

  Future<void> create({required String name, required String colorCode}) async {
    await ref.read(labelsRepositoryProvider).create(name: name, colorCode: colorCode);
    await refresh();
  }

  Future<void> updateLabel({required int id, required String name, required String colorCode}) async {
    await ref.read(labelsRepositoryProvider).update(id: id, name: name, colorCode: colorCode);
    await refresh();
  }

  Future<void> delete(int id) async {
    await ref.read(labelsRepositoryProvider).delete(id);
    await refresh();
  }
}

final labelsControllerProvider = AsyncNotifierProvider<LabelsController, List<UserLabel>>(LabelsController.new);

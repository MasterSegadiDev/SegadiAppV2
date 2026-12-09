import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/services_provider.dart';
import '../widgets/service_card.dart';
import '../widgets/services_empty.dart';
import '../widgets/services_error.dart';
import '../widgets/services_loading.dart';

class ServicesPageFinished extends ConsumerStatefulWidget {
  const ServicesPageFinished({
    super.key,
  });

  @override
  ConsumerState<ServicesPageFinished> createState() =>
      _ServicesPageFinishedState();
}

class _ServicesPageFinishedState extends ConsumerState<ServicesPageFinished> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();

    _searchController = TextEditingController();

    Future.microtask(() {
      ref.read(servicesFinishedProvider.notifier).loadServices();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(servicesFinishedProvider);

    return Material(
      child: RefreshIndicator(
        onRefresh: () async {
          await ref.read(servicesFinishedProvider.notifier).loadServices();
        },
        child: Builder(
          builder: (_) {
            if (state.isLoading && state.services.isEmpty) {
              return const ServicesLoading();
            }

            if (state.error != null && state.services.isEmpty) {
              return ServicesError(
                message: state.error!,
                onRetry: () {
                  ref.read(servicesFinishedProvider.notifier).loadServices();
                },
              );
            }

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    16,
                    16,
                    16,
                    8,
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      ref
                          .read(servicesFinishedProvider.notifier)
                          .searchServices(value);
                    },
                    decoration: InputDecoration(
                      hintText: 'Buscar remisión, origen o destino',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: state.searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                _searchController.clear();

                                ref
                                    .read(servicesFinishedProvider.notifier)
                                    .clearSearch();
                              },
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: state.filteredServices.isEmpty
                      ? ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: const [
                            SizedBox(
                              height: 300,
                              child: ServicesEmpty(),
                            ),
                          ],
                        )
                      : ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(16),
                          itemCount: state.filteredServices.length,
                          itemBuilder: (_, index) {
                            final service = state.filteredServices[index];

                            return Padding(
                              padding: const EdgeInsets.only(
                                bottom: 12,
                              ),
                              child: ServiceCard(
                                service: service,
                              ),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

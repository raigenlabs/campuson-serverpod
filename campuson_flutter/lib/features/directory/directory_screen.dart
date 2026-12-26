import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/providers/client_provider.dart';
import '../../shared/widgets/campus_avatar.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/responsive_layout.dart';

class DirectoryScreen extends ConsumerStatefulWidget {
  const DirectoryScreen({super.key});

  @override
  ConsumerState<DirectoryScreen> createState() => _DirectoryScreenState();
}

class _DirectoryScreenState extends ConsumerState<DirectoryScreen> {
  String _search = '';
  int? _yearFilter;
  bool _loading = true;
  List<PublicStudent> _students = [];
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final api = ref.read(serverpodClientProvider);
      final list = await api.profile.getCampusDirectory(
        searchQuery: _search.isEmpty ? null : _search,
        year: _yearFilter,
        limit: 50,
        offset: 0,
      );
      setState(() {
        _students = list;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final myId = ref.watch(onboardingProfileProvider).valueOrNull?.id;

    return Scaffold(
      appBar: AppBar(title: const Text('Campus Directory')),
      body: ResponsivePageContainer(
        maxWidth: 1200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppBreakpoints.isDesktop(context) ? 0 : 16,
                8,
                AppBreakpoints.isDesktop(context) ? 0 : 16,
                8,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: AppBreakpoints.isDesktop(context)
                      ? 460
                      : double.infinity,
                ),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search verified students or departments...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                  onChanged: (v) {
                    _search = v.trim();
                    _load();
                  },
                ),
              ),
            ),
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(
                  horizontal: AppBreakpoints.isDesktop(context) ? 0 : 16,
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: const Text('All Years'),
                      selected: _yearFilter == null,
                      onSelected: (_) {
                        setState(() => _yearFilter = null);
                        _load();
                      },
                    ),
                  ),
                  ...[1, 2, 3, 4].map(
                    (y) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text('Year $y'),
                        selected: _yearFilter == y,
                        onSelected: (_) {
                          setState(
                            () => _yearFilter = _yearFilter == y ? null : y,
                          );
                          _load();
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _error != null
                      ? EmptyStateView(
                          icon: Icons.error_outline,
                          title: 'Error',
                          subtitle: _error!,
                          actionLabel: 'Retry',
                          onAction: _load,
                        )
                      : _students.isEmpty
                          ? const EmptyStateView(
                              icon: Icons.people_outline_rounded,
                              title: 'No students found',
                              subtitle:
                                  'Try adjusting your search or year filter.',
                            )
                          : LayoutBuilder(
                              builder: (context, constraints) {
                                final cols = responsiveColumnCount(
                                  constraints.maxWidth,
                                  mobile: 1,
                                  tablet: 2,
                                  smallDesktop: 2,
                                  standardDesktop: 3,
                                  largeDesktop: 3,
                                );
                                if (cols == 1) {
                                  return ListView.separated(
                                    padding: const EdgeInsets.all(16),
                                    itemCount: _students.length,
                                    separatorBuilder: (_, __) =>
                                        const SizedBox(height: 8),
                                    itemBuilder: (context, index) =>
                                        _buildStudentCard(
                                      context,
                                      _students[index],
                                      myId,
                                    ),
                                  );
                                }
                                return GridView.builder(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: cols,
                                    mainAxisSpacing: 12,
                                    crossAxisSpacing: 12,
                                    mainAxisExtent: 82,
                                  ),
                                  itemCount: _students.length,
                                  itemBuilder: (context, index) =>
                                      _buildStudentCard(
                                    context,
                                    _students[index],
                                    myId,
                                  ),
                                );
                              },
                            ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentCard(BuildContext context, PublicStudent s, int? myId) {
    return Card(
      child: Center(
        child: ListTile(
          leading: CampusAvatar(
            name: s.name,
            imageUrl: s.avatarUrl,
            isVerified: s.isVerified,
          ),
          title: Text(
            s.name,
            style: const TextStyle(fontWeight: FontWeight.w600),
            overflow: TextOverflow.ellipsis,
          ),
          subtitle: Text(
            '${s.department} • Year ${s.year}',
            overflow: TextOverflow.ellipsis,
          ),
          trailing: s.id == myId
              ? const Chip(label: Text('You'))
              : IconButton(
                  icon: const Icon(Icons.chat_bubble_outline_rounded),
                  onPressed: () async {
                    final api = ref.read(serverpodClientProvider);
                    final conv = await api.messaging.openConversation(
                      otherStudentId: s.id,
                      contextType: 'direct',
                    );
                    if (mounted) {
                      context.push('/messages/${conv.conversation.id}');
                    }
                  },
                ),
        ),
      ),
    );
  }
}

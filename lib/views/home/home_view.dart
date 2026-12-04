import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../controllers/home/home_bloc.dart';
import '../../controllers/home/home_event.dart';
import '../../controllers/home/home_state.dart';
import '../../core/theme/app_theme.dart';
import '../account/account_view.dart';
import 'widgets/ayah_of_day_card.dart';
import 'widgets/continue_reading_card.dart';
import 'widgets/prayer_summary_card.dart';
import 'widgets/quick_actions_row.dart';

/// Main Home dashboard UI screen.
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        final home = state.home;
        return Scaffold(
          backgroundColor: AppTheme.creamBackground,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Assalamu alaikum',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Monday, 16\nNovember',
                              style: TextStyle(
                                fontFamily: 'serif',
                                fontSize: 24,
                                height: 1.15,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '6 Jumada II 1448',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3EAD3),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.local_fire_department_outlined,
                              size: 16,
                              color: Color(0xFF9C7A2B),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${home.streakCount}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF7D601C),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Material(
                        color: Colors.white,
                        shape: const CircleBorder(
                          side: BorderSide(color: AppTheme.cardBorder),
                        ),
                        child: InkWell(
                          onTap: () {},
                          customBorder: const CircleBorder(),
                          child: const SizedBox(
                            width: 38,
                            height: 38,
                            child: Icon(
                              Icons.notifications_none,
                              size: 20,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  PrayerSummaryCard(home: home),
                  const SizedBox(height: 14),
                  AyahOfDayCard(
                    isPlaying: home.isAyahPlaying,
                    isBookmarked: home.isAyahBookmarked,
                    onPlayTap: () => context
                        .read<HomeBloc>()
                        .add(const HomeAyahPlayToggled()),
                    onBookmarkTap: () => context
                        .read<HomeBloc>()
                        .add(const HomeAyahBookmarkToggled()),
                  ),
                  const SizedBox(height: 14),
                  const QuickActionsRow(),
                  const SizedBox(height: 14),
                  const ContinueReadingCard(),
                ],
              ),
            ),
          ),
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: AppTheme.cardBorder)),
            ),
            child: BottomNavigationBar(
              currentIndex: home.selectedTabIndex,
              onTap: (index) {
                if (index == 4) {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const AccountView(),
                    ),
                  );
                  return;
                }
                context.read<HomeBloc>().add(HomeTabSelected(index));
              },
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
              elevation: 0,
              selectedItemColor: AppTheme.primaryGreen,
              unselectedItemColor: AppTheme.textSecondary,
              selectedFontSize: 11.5,
              unselectedFontSize: 11.5,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.menu_book_outlined),
                  label: 'Quran',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.access_time),
                  label: 'Prayer',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.grid_view),
                  label: 'Discover',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  label: 'Me',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

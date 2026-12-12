import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/features/notesList/cubit/notes_cubit.dart';
import 'package:notes/features/notesList/cubit/notes_state.dart';
import 'package:notes/core/constants/app_assests.dart';
import 'package:notes/features/addNote/screen/add_note_screen.dart';
import 'package:notes/features/notesList/widgets/navigation_drawer.dart';
import 'package:notes/features/notesList/widgets/disabled_search_widget.dart';
import 'package:notes/features/notesList/widgets/enable_search_widget.dart';
import 'package:notes/features/notesList/widgets/left_drawer_widget.dart';
import 'package:notes/features/notesList/widgets/notes_list_builder.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.changeTheme});
  final Function(ThemeMode) changeTheme;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesCubit, NotesState>(
      builder: (context, state) => Scaffold(
        floatingActionButton: FloatingActionButton(
          child: Image.asset(AppAssets.addStickyNote),
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (context) => const AddNote(),
            );
          },
        ),
        drawer: Navigation(changeTheme: changeTheme),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            children: [
              const SizedBox(height: 50),
              LeftDrawerWidget(),
              const SizedBox(height: 5),

              NotesCubit.instance.isLoading
                  ? EnableSearchWidget()
                  : DisabledSearchWidget(),

              const SizedBox(height: 30),
              Expanded(child: NotesListBuilder(changeTheme: changeTheme)),
            ],
          ),
        ),
      ),
    );
  }
}

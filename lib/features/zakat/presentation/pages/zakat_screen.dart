import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/di/injector.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_event.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_view.dart';
import 'package:material_ui/material_ui.dart';

class ZakatScreen extends StatelessWidget {
  const ZakatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ZakatBloc>(
      create: (_) => injector<ZakatBloc>()..add(const ZakatInitializedEvent()),
      child: const ZakatView(),
    );
  }
}

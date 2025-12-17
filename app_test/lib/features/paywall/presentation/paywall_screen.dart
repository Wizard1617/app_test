import 'package:flutter/material.dart';
import 'paywall_viewmodel.dart';
import '../../../core/navigation/app_router.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  final vm = PaywallViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Подписка')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: AnimatedBuilder(
          animation: vm,
          builder: (_, __) {
            return Column(
              children: [
                const SizedBox(height: 16),
                ...vm.subscriptions.map(
                  (s) => Card(
                    elevation: vm.selected == s ? 6 : 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      title: Text(s.title),
                      subtitle: Text(s.description),
                      trailing: Text(
                        s.price,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onTap: () => vm.select(s),
                    ),
                  ),
                ),
                const Spacer(),
                vm.isLoading
                    ? const CircularProgressIndicator()
                    : FilledButton(
                        onPressed: vm.selected == null
                            ? null
                            : () async {
                                await vm.purchase();
                                if (mounted) {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    AppRouter.home,
                                  );
                                }
                              },
                        child: const Text('Продолжить'),
                      ),
              ],
            );
          },
        ),
      ),
    );
  }
}

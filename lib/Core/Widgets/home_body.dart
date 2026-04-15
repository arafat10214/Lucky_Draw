import 'package:flutter/material.dart';
import 'package:lucky_draw_app/Core/Widgets/Select_Ball.dart';
import 'package:lucky_draw_app/Core/Widgets/number_box.dart';
import 'package:lucky_draw_app/Presentation/Add_money_screen.dart';
import 'package:lucky_draw_app/Presentation/Buy_Ticket.dart';
import 'package:lucky_draw_app/Presentation/logiin_screen.dart';
import 'package:lucky_draw_app/Provider/auth_provider.dart';
import 'package:lucky_draw_app/Provider/game_provider.dart';
import 'package:provider/provider.dart';

class HomeBodyWidget extends StatelessWidget {
  final VoidCallback onResultClick;

  const HomeBodyWidget({super.key, required this.onResultClick});

  @override
  Widget build(BuildContext context) {
    final game = context.watch<GameProvider>();
    final auth = context.watch<AuthProvider>();

    return SafeArea(
      child: Column(
        children: [
          /// ================= HEADER =================
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xff2F6BFF), Color(0xff1E4ED8)],
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Hello ${auth.username} 👋",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    IconButton(
                      icon: const Icon(Icons.logout, color: Colors.white),
                      onPressed: () {
                        auth.logout();

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoginScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                /// WALLET
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.account_balance_wallet,
                        color: Colors.white,
                      ),

                      const SizedBox(width: 10),

                      const Text(
                        "Wallet Balance:",
                        style: TextStyle(color: Colors.white),
                      ),

                      const Spacer(),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "\$${auth.wallet.toStringAsFixed(2)}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const AddMoneyScreen(),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                "Add Money",
                                style: TextStyle(
                                  color: Color(0xff2F6BFF),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// ================= BODY =================
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  /// PICK NUMBER
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 15),
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 32,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 8,
                            crossAxisSpacing: 6,
                            mainAxisSpacing: 6,
                          ),
                      itemBuilder: (_, i) {
                        int n = i < 31 ? i + 1 : 50;

                        return NumberBox(
                          num: n,
                          selected: game.selected.contains(n),
                          onTap: () => game.toggle(n),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 40),

                  //YOUR NUMBERS
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 15),
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text(
                              "Your Numbers",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(width: 2),
                            Divider(
                              color: Colors.grey,
                              thickness: 1,
                              endIndent: 100,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          children: game.selected
                              .map((e) => SelectedBall(number: e))
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 60),

                  const SizedBox(height: 40),

                  /// BUTTONS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(
                                255,
                                240,
                                186,
                                7,
                              ),
                            ),
                            onPressed: () {
                              if (game.selected.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Select numbers first"),
                                  ),
                                );
                                return;
                              }

                              bool success = auth.buyTicket(
                                game.selected.length,
                              );

                              if (!success) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Not enough wallet balance"),
                                  ),
                                );
                                return;
                              }

                              game.generate();

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const BuyTicketScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              "Buy Ticket",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color.fromARGB(255, 14, 54, 130),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color.fromARGB(255, 14, 54, 130),
                            ),
                            onPressed: onResultClick,
                            child: const Text(
                              "View Results",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color.fromARGB(255, 255, 255, 255),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

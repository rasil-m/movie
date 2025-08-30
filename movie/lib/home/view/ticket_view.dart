import 'package:flutter/material.dart';
import 'package:movie/home/view/home_view.dart';
import 'package:movie/home/vm/home_vm.dart';
import 'package:provider/provider.dart';

class TicketView extends StatelessWidget {
  const TicketView({super.key});

  @override
  Widget build(BuildContext context) {
    HomeVm vm = context.watch<HomeVm>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),
    
            // Success Icon
            CircleAvatar(
              radius: 35,
              backgroundColor: Colors.green.shade100,
              child: const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 50,
              ),
            ),
    
            const SizedBox(height: 16),
    
            // Title
            const Text(
              "Booking Successful",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
    
            const SizedBox(height: 6),
    
            const Text(
              "For Avengers",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
    
            const SizedBox(height: 24),
    
            // Ticket Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Banner Image
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                    child: Image.network(
                      vm.movieDetail!.poster,
                      width: double.infinity,
                      height: 280,
                      fit: BoxFit.cover,
                    ),
                  ),
    
                  // Ticket Details
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          vm.movieDetail!.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Date: April 23"),
                            Text("Time: 6 p.m."),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Row: 2"),
                            Text("Seats: 9, 10"),
                          ],
                        ),
                        const SizedBox(height: 16),
    
                        // Barcode (fake)
                        Container(
                          height: 60,
                          width: double.infinity,
                          color: Colors.black,
                          child: const Center(
                            child: Text(
                              "|||| ||| || |||| || ||| ||||",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                letterSpacing: 2,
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
          ],
        ),
      ),
    );
  }
}

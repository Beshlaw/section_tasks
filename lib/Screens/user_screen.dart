import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learning/controller/cubit/user_cubit.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});
  static const String routeName = '/user_screen';

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  @override
  void initState() {
    context.read<UserCubit>().getUserData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserCubit, UserState>(
      builder: (context, state) {
        if (state is UserDataModel) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.blue,
                      radius: 70,
                      child: state.user.image != null
                          ? Image.network(state.user.image!, fit: BoxFit.cover)
                          : Text(
                              state.user.firstName![0],
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 40,
                              ),
                            ),
                    ),
                    SizedBox(width: 16),
                    SizedBox(
                      height: 140,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Hi ${state.user.firstName},',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text('Data Of Birth: ${state.user.birthDate}'),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Text(
                  'All information:',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text('''
${state.user.email}
${state.user.address!.country}
${state.user.address!.state}
${state.user.address!.city}
${state.user.gender}
${state.user.age}
${state.user.bank!.currency}
${state.user.company!.name}
${state.user.company!.title}
${state.user.crypto!.coin}
${state.user.bloodGroup}
      ''', style: TextStyle(fontSize: 18)),
              ],
            ),
          );
          // sc
        } else {
          return Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}

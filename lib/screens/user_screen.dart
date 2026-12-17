import 'package:dio_a_json/bloc/api_bloc.dart';
import 'package:dio_a_json/bloc/api_event.dart';
import 'package:dio_a_json/bloc/api_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ApiBloc>().add(FetchUSer());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Users")),
      body: BlocBuilder<ApiBloc, ApiState>(
        builder: (context, state) {
          if (state is ApiLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is ApiSuccess) {
            return ListView.builder(
              itemCount: state.users.length,
              itemBuilder: (context, index) {
                final user = state.users[index];
                return ListTile(
                  title: Text(user.id.toString()),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Age: ${user.age}"),
                      Text("Gender: ${user.gender}"),
                      Text("Email: ${user.email}"),
                      Text("Phone: ${user.phone}"),
                      Text("Address: ${user.address.address}"),
                      Text("City: ${user.address.city}"),
                      Text("Company: ${user.company.name}"),
                      Text("Department: ${user.company.department}"),
                      Text("Card Type: ${user.bank.cardType}"),
                      Text("Hair Color: ${user.hair.color}"),
                    ],
                  ),
                );
              },
            );
          }
          if (state is ApiError) {
            return Center(child: Text(state.message));
          }
          return Center(child: Text("No User List"));
        },
      ),
    );
  }
}

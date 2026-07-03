import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopy_mws/Home/bloc/bloc/home_bloc.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late HomeBloc homebloc;
  // List<Map<String, dynamic>> storedData=[];
  final Set<int> expandedIndices = {};
  // bool  isExpanded=false;

  @override
  void initState() {
    homebloc = BlocProvider.of<HomeBloc>(context);
    homebloc.add(GetHome());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(56),
        child: SafeArea(
          child: Container(
            decoration: BoxDecoration(color: Colors.black),
            child: Row(
              crossAxisAlignment:
                  CrossAxisAlignment.center, 
              children: [
                Icon(Icons.menu, color: Colors.white),
                const SizedBox(width: 12),
                Text('WNS', style: TextStyle(color: Colors.white)),
                const Spacer(),
                Icon(Icons.search, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is HomeSuccess) {
            print(homebloc.responsedata[0]['title']);
            return SingleChildScrollView(
              child: Column(
                children: [
                  ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final isExpanded = expandedIndices.contains(index);
                      return Padding(
                        padding: const EdgeInsets.all(18.0),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey),
                            color: Colors.white,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height:
                                      MediaQuery.of(context).size.height * 0.5,
                                  child: Image.network(
                                    homebloc.responsedata[index]['image'],
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Text(homebloc.responsedata[index]['title']),
                                Text(
                                  homebloc.responsedata[index]['price'].toString(),style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),
                                ),
                                GestureDetector(onTap: () {
                                  setState(() {
                                    if (expandedIndices.contains(index)) {
                                      expandedIndices.remove(index);
                                    } else {
                                      expandedIndices.add(index);
                                    }
                                  });
                                },
                                  child: Text(
                                    homebloc.responsedata[index]['description'],style: TextStyle(color: Colors.grey,fontSize: 8),
                                    maxLines: isExpanded ? null : 1, 
                                    overflow: isExpanded
                                        ? TextOverflow.visible
                                        : TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    itemCount: homebloc.responsedata.length,
                    shrinkWrap: true,
                  ),
                  // Container(
                  //   child: Image.asset(
                  //     'assets/images/images.jpeg',
                  //     fit: BoxFit.cover,
                  //   ),
                  // ),
                  // Text(homebloc.responsedata[0]['title']),
                ],
              ),
            );
          } else if (state is Homefailiure) {
            return Center(child: Text('No Data Found'));
          } else {
            return Center(child: Text('Initial'));
          }
        },
      ),
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../provider/message_provider.dart';

class ScriptBottomSheet extends StatefulWidget {
  final int id;
  const ScriptBottomSheet({super.key, required this.id});

  @override
  State<ScriptBottomSheet> createState() => _ScriptBottomSheetState();
}

class _ScriptBottomSheetState extends State<ScriptBottomSheet> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {

        final messageProvider = context.read<MessageProvider>();
        messageProvider.clearScriptures();
     },);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final messageProvider= context.watch<MessageProvider>();
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.6,
      child: Column(
        children: [
          Padding(
            padding:  EdgeInsets.symmetric(vertical: 24.0.h),
            child: Center(
              child: const Text(
                "Scripture Quotes",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.normal,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 20.0.h),
            child: TextFormField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search Scripture Quotes',
                hintStyle: TextStyle(color: Colors.black),
                prefixIcon: Icon(Icons.search, color: Colors.black),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              style: TextStyle(color: Colors.black),
              onChanged: (value) {
                if (_debounce?.isActive ?? false) _debounce!.cancel();
                _debounce = Timer(const Duration(milliseconds: 500), () {
                 if(value.isNotEmpty){
                   messageProvider.getScripture(value);
                 }
                });
              },
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            child: messageProvider.scriptureLoading?
                Center(child: CircularProgressIndicator(),):
            messageProvider.scriptureError.isNotEmpty?
            Center(child: Text(messageProvider.scriptureError),):
            messageProvider.scriptures.isEmpty?
            Center(child: Text('No Scriptures Quotes Found'),):
            ListView.builder(
              itemCount: messageProvider.scriptures.length,
              itemBuilder: (context, index) {
                final scripture = messageProvider.scriptures[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 20),
                  child: InkWell(
                    onTap: (){
                      context.read<MessageProvider>().sendMessage(
                        scripture.text,
                        widget.id,
                        "Quote",
                      );
                      context.pop();
                    },
                    child: Container(
                      padding:  EdgeInsets.all(10),
                      decoration: BoxDecoration(
                       border:  Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(scripture.text,),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

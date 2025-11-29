import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:ween/controller/chat_screen_controller.dart';
import 'package:ween/controller/chats_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_input_chat.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  
  @override
  Widget build(BuildContext context) {
    Get.put(ChatScreenControllerImp());
    return GetBuilder<ChatScreenControllerImp>(builder: (controller)=>
    Scaffold(
       backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        leading: IconButton(onPressed: (){
          controller.goToBack();
        }, icon: Icon(Icons.arrow_back,size: 20,color: AppColors.blackColors12,)),
        title:  Row(
          children: [
             CircleAvatar(
                                radius: 22,
                                backgroundImage: AssetImage(controller.image),
                              ),
                              SizedBox(width: 8,),
            Text(controller.name,style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                color: AppColors.blackColors2,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                
                                
                              ),),
                              
                             
          ],
        ),

      
                          
      ),
      floatingActionButton: ChatInputField(
            onMessageSent: (message) {
              // معالجة إرسال الرسالة النصية
              print('تم إرسال الرسالة: $message');
            },
            onAudioSent: (audioPath) {
              // معالجة إرسال الرسالة الصوتية
              print('تم إرسال التسجيل الصوتي: $audioPath');
            },
          ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 8),
        child: 
        ListView(
          children: [
            
            Row(
              children: [
                Expanded(child: Container()),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(25),bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25)
                    )
                  ),
                  child: Center(
                    child:
                     Text(controller.des,style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                color: AppColors.whiteColor,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                
                                
                              ),),
                  ),
                )
              ],
            ),
            CustomZisedBoxHeight(heightCustom: 20),
             Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.gry17,
                    borderRadius: BorderRadius.only(topRight: Radius.circular(25),topLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25)
                    )
                  ),
                  child: Center(
                    child:
                     Text("Hello,i’m fine,how can i help you?",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                color: AppColors.blackColors15,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                
                                
                              ),),
                  ),
                ),
                Expanded(child: Container()),

              ],
            )
          ],
        ),
      ),
    )
    );
  }
}
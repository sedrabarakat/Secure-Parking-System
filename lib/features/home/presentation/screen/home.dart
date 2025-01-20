import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:information_security/core/locator/locator.dart';
import 'package:information_security/core/theme/colors.dart';
import 'package:information_security/core/utils/style_manager.dart';
import 'package:information_security/core/widgets/custom_container.dart';
import 'package:information_security/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:information_security/features/home/domain/usecase/usecase.dart';
import 'package:information_security/features/home/presentation/bloc/event.dart';
import '../bloc/bloc.dart';
import '../bloc/states.dart';
import '../widget/dialoug.dart';
import '../widget/park_cell.dart';
import '../widget/title_home.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => HomeBloc(getIt<HomeUseCase>())
      ..add(GetAvailableParkEvent())
      .. add(SendCertificateEvent(AuthBloc.get(context).userModel!.firstName)),

      child: BlocConsumer<HomeBloc, HomeStates>(
          listener: (context, state) {},
          builder: (context, state) {
            return Scaffold(
                appBar: AppBar(
                    toolbarHeight: 130.h,
                    backgroundColor: ColorsManager.primary,
                    title: homeTitle(context)
                ),
                backgroundColor: ColorsManager.primary,
                body: Column(
                  children: [
                    Expanded(
                      child: CustomContainer(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Find Your Parking Space",
                                  style: StyleManager.boldPoppinsStyle(color: ColorsManager.primary),),
                                Expanded(child: SizedBox()),
                                if(AuthBloc.get(context).userModel!=null && AuthBloc.get(context).userModel!.typeUser=="employee")
                                  IconButton(onPressed: (){
                                    showAddDialog(context);
                                  }, icon: Icon(CupertinoIcons.add_circled,color: ColorsManager.primary,))
                              ],
                            ),
                            SizedBox(height: 20.h,),
                            Expanded(
                                child: ListView.separated(
                                    itemBuilder: (context,index)=>parkCell(
                                        context: context,
                                        park: HomeBloc.get(context).parkList[index]
                                    ),
                                    separatorBuilder: (context,index)=> SizedBox(
                                      height: 20.h,
                                    ),
                                    itemCount: HomeBloc.get(context).parkList.length
                                )
                            )

                          ],
                        ),
                      ),
                    ),
                  ],
                ));
          }),
    );
  }
}

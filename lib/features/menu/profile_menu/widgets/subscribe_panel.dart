import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mobile_app3/features/menu/profile_menu/bloc/profile_menu_bloc.dart';

class SubscribePanel extends StatelessWidget {
  const SubscribePanel({super.key, required this.onTap, required this.state});

  final VoidCallback onTap;
  final ProfileMenuState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(
          height: 1,
          color: Color.fromRGBO(228, 228, 228, 1),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Column(
                    children: [
                      Text(
                        '321K',
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'подписчиков',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(139, 137, 137, 1),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 30),
                  Column(
                    children: [
                      Text(
                        '298',
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'публикаций',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(139, 137, 137, 1),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              GestureDetector(
                  onTap: onTap,
                  child: state.isSubscribed
                      ? Padding(
                          padding: const EdgeInsets.only(right: 30, left: 50),
                          child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                    width: 1,
                                    color: Color.fromRGBO(0, 196, 140, 1)),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  'lib/assets/icons/check.svg',
                                  width: 16,
                                  height: 11,
                                ),
                              )),
                        )
                      : Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            color: Color.fromRGBO(105, 121, 248, 1),
                            borderRadius: BorderRadius.circular(5),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                offset: Offset(0, 4),
                                blurRadius: 4,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Text(
                            'подписаться',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                        ))
            ],
          ),
        ),
        const Divider(
          height: 1,
          color: Color.fromRGBO(228, 228, 228, 1),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

class InputBottomDemoPage extends StatefulWidget {
  const InputBottomDemoPage({super.key});

  @override
  _InputBottomDemoPageState createState() => _InputBottomDemoPageState();
}

class _InputBottomDemoPageState extends State<InputBottomDemoPage>
    with SingleTickerProviderStateMixin {
  bool isKeyboardShowing = false;

  TextEditingController textEditingController = TextEditingController();

  AnimationController? _controller;
  Animation<Offset>? _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        duration: const Duration(microseconds: 500), vsync: this);
    _animation = Tween<Offset>(begin: Offset(0.0, 0.0), end: Offset(0.0, 1.0))
        .animate(_controller!);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    ///必须嵌套在外层
    return KeyboardDetector(
      keyboardShowCallback: (show) {
        setState(() {
          isKeyboardShowing = show;
        });
      },
      content: Scaffold(
        appBar: AppBar(
          title: const Text("KeyBoardDemoPage"),
        ),
        body: GestureDetector(
          ///透明可以触摸
          behavior: HitTestBehavior.translucent,
          onTap: () {
            /// 触摸收起键盘
            FocusScope.of(context).requestFocus(FocusNode());
          },

          child: SafeArea(
              child: Stack(
            fit: StackFit.expand,
            children: <Widget>[
              AnimatedBuilder(
                animation: _animation!,
                builder: (BuildContext context, Widget? child) {
                  return Transform.translate(
                    offset: Offset(0.0, _animation!.value.dy * -140),
                    child: Column(
                      children: [
                        Spacer(),
                        Text("测试，测试，测试，测试，测试，测试，测试，测试，测试，测试，测试，测试，测试，测试，测试"),
                        SizedBox(
                          height: 60,
                        )
                      ],
                    ),
                  );
                },
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: SizedBox(
                  width: MediaQuery.sizeOf(context).width,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Container(
                        width: MediaQuery.sizeOf(context).width,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.blueAccent)),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                decoration: const InputDecoration(
                                    hintText: "请输入",
                                    enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(width: 0)),
                                    focusedBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(width: 0)),
                                    disabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(width: 0)),
                                    border: UnderlineInputBorder(
                                        borderSide: BorderSide(width: 0))),
                                controller: textEditingController,
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                setState(() {
                                  isKeyboardShowing = !isKeyboardShowing;
                                  _controller!.toggle();
                                });
                              },
                              child: Container(
                                width: 20,
                                height: 20,
                                color: Colors.red,
                              ),
                            )
                          ],
                        ),
                      ),

                      ///使用 Visibility
                      Visibility(
                        visible: isKeyboardShowing,
                        child: Container(
                          alignment: Alignment.center,
                          color: Colors.grey,
                          height: 140,
                          width: MediaQuery.sizeOf(context).width,
                          child: const Text("bottom bar"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )),
        ),
      ),
    );
  }
}

typedef KeyboardShowCallback = void Function(bool isKeyboardShowing);

///监听键盘弹出收起
class KeyboardDetector extends StatefulWidget {
  final KeyboardShowCallback? keyboardShowCallback;

  final Widget content;

  const KeyboardDetector(
      {super.key, this.keyboardShowCallback, required this.content});

  @override
  _KeyboardDetectorState createState() => _KeyboardDetectorState();
}

class _KeyboardDetectorState extends State<KeyboardDetector>
    with WidgetsBindingObserver {
  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    super.initState();
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        widget.keyboardShowCallback
            ?.call(MediaQuery.viewInsetsOf(context).bottom > 0);
      });
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.content;
  }
}

import 'package:weather_app/imports_bindings.dart';

class AllowLocationPage extends StatefulWidget {
  const AllowLocationPage({super.key});

  @override
  State<AllowLocationPage> createState() => _AllowLocationPageState();
}

class _AllowLocationPageState extends State<AllowLocationPage>
    with WidgetsBindingObserver {
  bool _hasCheckedOnResume = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed && !_hasCheckedOnResume) {
      _hasCheckedOnResume = true;

      LocationService().handlePermission().then((granted) {
        if (granted) {
          Feggy.context?.read<AllowLocationCubit>().handleLocationAccess();
        }
      }).catchError((e) {
        _hasCheckedOnResume = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocListener<AllowLocationCubit, AllowLocationState>(
        listenWhen: (p, c) => p.handleLocationAccess != c.handleLocationAccess,
        listener: (context, state) {
          if (state.handleLocationAccess == true) {
            _hasCheckedOnResume = false;
            context.pushAndRemoveUntil(const HomePage());
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.primaryColor,
          body: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.asset('assets/images/png/thunderstorm.png'),
              Text(
                'Allow your location to use this app. Location access is mandatory to show weather updates in your area.',
                textAlign: TextAlign.center,
                style: AppStyles.text14Px.w400.light,
              ).pOnly(bottom: 40.r),
              BlocBuilder<AllowLocationCubit, AllowLocationState>(
                buildWhen: (p, c) => p.isLoading != c.isLoading,
                builder: (context, state) {
                  return Button.filled(
                    isLoading: state.isLoading,
                    title: 'Allow Location Access',
                    ontap: () {
                      _hasCheckedOnResume = false;
                      context.read<AllowLocationCubit>().handleLocationAccess();
                    },
                  );
                },
              ).pOnly(bottom: 60.r),
            ],
          ).pxy(x: 16.r),
        ),
      ),
    );
  }
}

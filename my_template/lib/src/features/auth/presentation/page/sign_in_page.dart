import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:my_template/src/core/constants/app_spacings.dart';
import 'package:my_template/src/core/extentions/email_extension.dart';
import 'package:my_template/src/core/extentions/view_state.dart';
import 'package:my_template/src/core/theme/app_colors.dart';
import 'package:my_template/src/core/util/app_text_style.dart';
import 'package:my_template/src/core/util/app_toast.dart';
import 'package:my_template/src/di/locator.dart';
import 'package:my_template/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:my_template/src/l10n/l10n.dart';
import 'package:my_template/src/router/app_router.dart';
import 'package:my_template/src/services/user_storage_service.dart';
import 'package:my_template/src/shared/widgets/app_button.dart';
import 'package:my_template/src/shared/widgets/app_loader.dart';
import 'package:my_template/src/shared/widgets/app_text_field.dart';
import 'package:my_template/src/shared/wrapper/sign_up.dart';

@RoutePage()
class SignInPage extends HookWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appString = context.l10n;
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final formKey = useMemoized(GlobalKey<FormState>.new);
    final autoValidateModeState = useState(AutovalidateMode.disabled);
    final hasError = useState(false);
    final errorText = useState(false);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.viewState.isError && state.loginResponse == null) {
          AppToast.error(context, state.errorMessage ?? "");
        }

        if (state.viewState.isSuccess && state.loginResponse != null) {

              var alreadyBiometrics =
                  locator<UserStorageService>().getEnableBiometric();

        }


      },
      builder: (context, state) {
        return AppLoader(
          isLoading: state.viewState.isProcessing,
          child: SignUpWrapper(
            step: '',
            stepWidget:  GestureDetector(
              onTap: (){
                // context.pushRoute(SignUpRoute());
              },
              child: Text(
                'Sign up',
                style: AppTextStyles.body.body1(context).copyWith(
                    color: AppColors.surfaceLight.surfaceBrand
                ),
              ) ,
            ),
            title: appString.logInToYourAccount,
            subTitle: appString.kindlyFillInYourCredentialsToProceed,
            body: Form(
              key: formKey,
              autovalidateMode: autoValidateModeState.value,
              child: Column(
                children: [
                  Expanded(
                      child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTextField(
                          inlineLabel: appString.emailAddress,
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (context.validateEmailAddress(value ?? '') != null) {
                              return appString.emailProvidedIsNotValid;
                            }
                            return null;
                          },
                        ),
                        AppSpacing.setVerticalSpace(16),
                        AppTextField(
                          inlineLabel: appString.password,
                          obscureText: true,
                          maxLines: 1,
                          controller: passwordController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.go,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return appString.passwordProvidedIsIncorrect;
                            }
                            return null;
                          },
                        ),

                        AppSpacing.setVerticalSpace(24),
                        GestureDetector(
                            onTap: () {
                              // context.router.push(ResetPasswordEmailRoute());
                            },
                            child: Text(
                              appString.forgotPassword,
                              style: AppTextStyles.button.button1(context),
                            )),
                        AppSpacing.setVerticalSpace(44),
                      ],
                    ),
                  )),


                  AppSpacing.setVerticalSpace(24),
                  AppButton(
                    text: appString.logIn,
                    onPressed: () async {
                       // context.router.push(BaseViewRoute());
                    },
                  ),
                  AppSpacing.setVerticalSpace(20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

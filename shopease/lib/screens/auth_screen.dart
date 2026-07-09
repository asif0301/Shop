part of '../main.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({
    super.key,
    required this.firebaseStatus,
    required this.authService,
    required this.childBuilder,
  });

  final FirebaseStatus firebaseStatus;
  final AuthService authService;
  final Widget Function() childBuilder;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final emailController = TextEditingController(text: 'customer@shopease.com');
  final passwordController = TextEditingController(text: 'password123');
  bool isSignUp = false;
  bool isLoading = false;
  bool demoAccess = false;
  bool obscure = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (demoAccess) return widget.childBuilder();
    if (widget.firebaseStatus.isConnected) {
      return StreamBuilder<User?>(
        stream: widget.authService.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.data != null) return widget.childBuilder();
          return _authForm();
        },
      );
    }
    return _authForm();
  }

  Widget _authForm() {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Icons.shopping_bag,
                    size: 64,
                    color: Color(0xFF1565C0),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Shopease',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            isSignUp ? 'Create account' : 'Welcome back',
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w900),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: emailController,
                            decoration: const InputDecoration(
                              labelText: 'Email',
                              prefixIcon: Icon(Icons.email_outlined),
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: passwordController,
                            obscureText: obscure,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: const Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                tooltip: 'Toggle password',
                                onPressed: () =>
                                    setState(() => obscure = !obscure),
                                icon: Icon(
                                  obscure
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          FilledButton.icon(
                            onPressed: isLoading ? null : _submit,
                            icon: Icon(
                              isSignUp ? Icons.person_add_alt_1 : Icons.login,
                            ),
                            label: Text(isSignUp ? 'Sign up' : 'Sign in'),
                          ),
                          TextButton(
                            onPressed: () =>
                                setState(() => isSignUp = !isSignUp),
                            child: Text(
                              isSignUp
                                  ? 'Already have an account? Sign in'
                                  : 'New to Shopease? Create account',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => setState(() => demoAccess = true),
                    icon: const Icon(Icons.storefront_outlined),
                    label: const Text('Continue in demo mode'),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: ListTile(
                      leading: Icon(
                        widget.firebaseStatus.isConnected
                            ? Icons.cloud_done
                            : Icons.cloud_off,
                      ),
                      title: const Text('Firebase status'),
                      subtitle: Text(widget.firebaseStatus.message),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!widget.firebaseStatus.isConnected) {
      _message('Firebase is not configured. Use demo mode for now.');
      return;
    }
    setState(() => isLoading = true);
    try {
      if (isSignUp) {
        await widget.authService.signUp(
          emailController.text,
          passwordController.text,
        );
      } else {
        await widget.authService.signIn(
          emailController.text,
          passwordController.text,
        );
      }
    } on FirebaseAuthException catch (error) {
      _message(error.message ?? 'Authentication failed');
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _message(String value) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';

import '../../data/providers.dart';
import '../../app.dart';
import '../../data/auth_service.dart';
import '../home/home_shell.dart';

enum _Step { form, code }

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  static const _resendSeconds = 60;
  static final _emailRegex = RegExp(
    r'^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );
  static final _specialRegex = RegExp(r'[!@#$%^&*()_+\-=\[\]{}]');

  final _formKey = GlobalKey<FormState>();
  final _codeKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _code = TextEditingController();

  _Step _step = _Step.form;
  bool _obscure = true;
  bool _loading = false;
  int _cooldown = 0;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    _confirm.dispose();
    _code.dispose();
    super.dispose();
  }

  bool get _hasLength => _password.text.length >= 8;
  bool get _hasNumber => RegExp(r'\d').hasMatch(_password.text);
  bool get _hasUpper => RegExp(r'[A-Z]').hasMatch(_password.text);
  bool get _hasLower => RegExp(r'[a-z]').hasMatch(_password.text);
  bool get _hasSpecial => _specialRegex.hasMatch(_password.text);
  bool get _passwordOk =>
      _hasLength && _hasNumber && _hasUpper && _hasLower && _hasSpecial;

  String get _phoneDigits => _phone.text.replaceAll(RegExp(r'\D'), '');

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _startCooldown() {
    _timer?.cancel();
    setState(() => _cooldown = _resendSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return t.cancel();
      setState(() => _cooldown--);
      if (_cooldown <= 0) t.cancel();
    });
  }

  Future<void> _sendCode({bool resend = false}) async {
    if (_loading) return;
    if (!resend && !_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      await ref
          .read(authServiceProvider)
          .startRegistration(
            name: _name.text,
            email: _email.text,
            password: _password.text,
            phone: _phoneDigits.isEmpty ? null : _phoneDigits,
          );
      if (!mounted) return;
      _code.clear();
      setState(() => _step = _Step.code);
      _startCooldown();
      if (resend) _showMessage('Enviamos um novo código para o seu e-mail.');
    } on AuthException catch (e) {
      _showMessage(e.message);
    } catch (e) {
      _showMessage('Não foi possível enviar o código: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _verify() async {
    if (_loading || !_codeKey.currentState!.validate()) return;
    setState(() => _loading = true);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      await ref
          .read(authServiceProvider)
          .verifyRegistration(email: _email.text, code: _code.text);
    } on AuthException catch (e) {
      _showMessage(e.message);
      if (mounted) setState(() => _loading = false);
      return;
    } catch (e) {
      _showMessage('Não foi possível confirmar o código: $e');
      if (mounted) setState(() => _loading = false);
      return;
    }

    try {
      await ref
          .read(authServiceProvider)
          .login(email: _email.text, password: _password.text);
      ref.read(syncServiceProvider).start();
      ref.read(catalogSyncServiceProvider).start();
      navigator.pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => const HomeShell()),
        (_) => false,
      );
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Conta criada! Entre com seu e-mail e senha.'),
        ),
      );
      navigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final inCodeStep = _step == _Step.code;
    return PopScope(
      canPop: !inCodeStep,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_loading) setState(() => _step = _Step.form);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(inCodeStep ? 'Confirmar e-mail' : 'Criar conta'),
          leading: BackButton(
            onPressed: _loading
                ? null
                : () {
                    if (inCodeStep) {
                      setState(() => _step = _Step.form);
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
          ),
        ),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: inCodeStep ? _buildCodeStep() : _buildFormStep(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
  );

  Widget _buildFormStep() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Crie sua conta de agente',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: EloDengueApp.navy,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Enviaremos um código de confirmação para o seu e-mail.',
            style: TextStyle(color: Color(0xFF667984), fontSize: 15),
          ),
          const SizedBox(height: 26),
          _label('Nome completo'),
          TextFormField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            autofillHints: const [AutofillHints.name],
            decoration: const InputDecoration(
              hintText: 'Seu nome',
              prefixIcon: Icon(Icons.person_outline),
            ),
            validator: (value) {
              final v = value?.trim() ?? '';
              if (v.isEmpty) return 'Informe seu nome.';
              if (v.length < 2) return 'O nome deve ter ao menos 2 caracteres.';
              if (v.length > 150) {
                return 'O nome deve ter no máximo 150 caracteres.';
              }
              return null;
            },
          ),
          const SizedBox(height: 18),
          _label('E-mail'),
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            decoration: const InputDecoration(
              hintText: 'seu.email@exemplo.com',
              prefixIcon: Icon(Icons.mail_outline),
            ),
            validator: (value) {
              final v = value?.trim() ?? '';
              if (v.isEmpty) return 'Informe seu e-mail.';
              if (!_emailRegex.hasMatch(v)) return 'Informe um e-mail válido.';
              return null;
            },
          ),
          const SizedBox(height: 18),
          _label('Telefone (opcional)'),
          TextFormField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            autofillHints: const [AutofillHints.telephoneNumber],
            inputFormatters: [_PhoneFormatter()],
            decoration: const InputDecoration(
              hintText: '(79) 99999-9999',
              prefixIcon: Icon(Icons.phone_outlined),
            ),
            validator: (_) {
              final digits = _phoneDigits;
              if (digits.isEmpty) return null;
              return digits.length == 11
                  ? null
                  : 'Informe DDD + número com 11 dígitos.';
            },
          ),
          const SizedBox(height: 18),
          _label('Senha'),
          TextFormField(
            controller: _password,
            obscureText: _obscure,
            autofillHints: const [AutofillHints.newPassword],
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Crie uma senha',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: Icon(
                  _obscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
            validator: (value) =>
                _passwordOk ? null : 'A senha não atende aos requisitos.',
          ),
          const SizedBox(height: 10),
          _rule('Mínimo de 8 caracteres', _hasLength),
          _rule('Um número', _hasNumber),
          _rule('Uma letra maiúscula', _hasUpper),
          _rule('Uma letra minúscula', _hasLower),
          _rule(
            'Um caractere especial (! @ # \$ % ^ & * ( ) _ + - = [ ] { })',
            _hasSpecial,
          ),
          const SizedBox(height: 18),
          _label('Confirmar senha'),
          TextFormField(
            controller: _confirm,
            obscureText: _obscure,
            decoration: const InputDecoration(
              hintText: 'Repita a senha',
              prefixIcon: Icon(Icons.lock_outline),
            ),
            validator: (value) =>
                value == _password.text ? null : 'As senhas não coincidem.',
          ),
          const SizedBox(height: 26),
          FilledButton(
            onPressed: _loading ? null : () => _sendCode(),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: _loading ? _spinner() : const Text('Continuar'),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: _loading ? null : () => Navigator.of(context).pop(),
            child: const Text('Já tenho conta? Entrar'),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeStep() {
    return Form(
      key: _codeKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 64,
            width: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: EloDengueApp.teal.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.mark_email_read_outlined,
              color: EloDengueApp.teal,
              size: 34,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Digite o código',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: EloDengueApp.navy,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Enviamos um código de 6 dígitos para '
            '${_email.text.trim().toLowerCase()}. Ele vale por 5 minutos.',
            style: const TextStyle(color: Color(0xFF667984), fontSize: 15),
          ),
          const SizedBox(height: 26),
          TextFormField(
            controller: _code,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            autofocus: true,
            maxLength: 6,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              letterSpacing: 10,
            ),
            decoration: const InputDecoration(
              hintText: '------',
              counterText: '',
            ),
            onFieldSubmitted: (_) => _verify(),
            validator: (value) => (value?.length ?? 0) == 6
                ? null
                : 'Informe os 6 dígitos do código.',
          ),
          const SizedBox(height: 22),
          FilledButton(
            onPressed: _loading ? null : _verify,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: _loading
                ? _spinner()
                : const Text('Confirmar e criar conta'),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: (_loading || _cooldown > 0)
                ? null
                : () => _sendCode(resend: true),
            child: Text(
              _cooldown > 0
                  ? 'Reenviar código em ${_cooldown}s'
                  : 'Reenviar código',
            ),
          ),
          TextButton(
            onPressed: _loading
                ? null
                : () => setState(() => _step = _Step.form),
            child: const Text('Corrigir meus dados'),
          ),
        ],
      ),
    );
  }

  Widget _spinner() => const SizedBox(
    width: 22,
    height: 22,
    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
  );

  Widget _rule(String text, bool ok) {
    final color = ok ? EloDengueApp.teal : const Color(0xFF8998A0);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            ok ? Icons.check_circle : Icons.radio_button_unchecked,
            size: 16,
            color: color,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: TextStyle(fontSize: 13, color: color)),
          ),
        ],
      ),
    );
  }
}

class _PhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (digits.length > 11) digits = digits.substring(0, 11);
    final b = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i == 0) b.write('(');
      if (i == 2) b.write(') ');
      if (i == 7) b.write('-');
      b.write(digits[i]);
    }
    final text = b.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

import 'package:flutter/material.dart';

// Gerenciador de Tema Global
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.dark);

void main() {
  runApp(const DamSafetyApp());
}

/* ================= PALETA DE CORES ================= */

class AppColors {
  static const action = Color(0xFF3B82F6);
  static const statusStable = Color(0xFF10B981);
  static const statusAlert = Color(0xFFF59E0B);

  // Dark Mode
  static const darkBg = Color(0xFF111827);
  static const darkCard = Color(0xFF1F2937);
  static const darkDivider = Color(0xFF374151);
  static const darkTextPrimary = Color(0xFFF9FAFB);
  static const darkTextSecondary = Color(0xFF9CA3AF);

  // Light Mode
  static const lightBg = Color(0xFFF3F4F6);
  static const lightCard = Color(0xFFFFFFFF);
  static const lightDivider = Color(0xFFD1D5DB);
  static const lightTextPrimary = Color(0xFF111827);
  static const lightTextSecondary = Color(0xFF6B7280);

  static const stableBgLight = Color(0xFFD1FAE5);
  static const stableTextLight = Color(0xFF065F46);
  static const alertBgLight = Color(0xFFFEF3C7);
  static const alertTextLight = Color(0xFF92400E);
}

/* ================= THEME DATA ================= */

class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBg,
    cardColor: AppColors.lightCard,
    dividerColor: AppColors.lightDivider,
    primaryColor: AppColors.action,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: AppColors.lightTextPrimary,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: AppColors.lightTextPrimary),
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBg,
    cardColor: AppColors.darkCard,
    dividerColor: AppColors.darkDivider,
    primaryColor: AppColors.action,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: AppColors.darkTextPrimary,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: AppColors.darkTextPrimary),
    ),
  );
}

/* ================= APP ROOT ================= */

class DamSafetyApp extends StatelessWidget {
  const DamSafetyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, currentMode, __) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: currentMode,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          home: const LoginPage(),
        );
      },
    );
  }
}

/* ================= COMPONENTE: BOTÃO DE TEMA ================= */

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IconButton(
      tooltip: "Alternar Tema",
      icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
      onPressed: () => themeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark,
    );
  }
}

/* ================= TELA DE LOGIN ================= */

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(actions: const [ThemeToggleButton()]),
      body: Center(
        child: Container(
          width: 360,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: theme.dividerColor),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.waves, size: 48, color: AppColors.action),
              const SizedBox(height: 16),
              const Text("Acesso ao Módulo", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 32),
              _textField("Usuário", Icons.person_outline, false),
              const SizedBox(height: 16),
              _textField("Senha", Icons.lock_outline, true),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.action, foregroundColor: Colors.white),
                  onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const BarragemScreen())),
                  child: const Text("Entrar"),
                ),
              ),
              TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpPage())), child: const Text("Criar conta"))
            ],
          ),
        ),
      ),
    );
  }

  Widget _textField(String label, IconData icon, bool isPass) => TextField(
    obscureText: isPass ? _isObscured : false,
    decoration: InputDecoration(
      labelText: label, prefixIcon: Icon(icon),
      suffixIcon: isPass ? IconButton(icon: Icon(_isObscured ? Icons.visibility_off : Icons.visibility), onPressed: () => setState(() => _isObscured = !_isObscured)) : null,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}

/* ================= TELA DE REGISTRO ================= */

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cadastro Técnico"), actions: const [ThemeToggleButton()]),
      body: Center(
        child: Container(
          width: 400,
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Nova Conta", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.action)),
              const SizedBox(height: 24),
              _field("Nome Completo", Icons.person),
              const SizedBox(height: 12),
              _field("E-mail", Icons.email),
              const SizedBox(height: 12),
              _field("CREA", Icons.assignment_ind),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity, height: 48,
                child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppColors.action, foregroundColor: Colors.white), onPressed: () => Navigator.pop(context), child: const Text("Registrar")),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(String label, IconData icon) => TextField(
    decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon), filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)),
  );
}

/* ================= TELA PRINCIPAL (BARRAGEM) ATUALIZADA ================= */

class BarragemScreen extends StatefulWidget {
  const BarragemScreen({super.key});

  @override
  State<BarragemScreen> createState() => _BarragemScreenState();
}

class _BarragemScreenState extends State<BarragemScreen> {
  // Estado interno dos parâmetros
  String altura = "42.0";
  String angulo = "27.0";
  String coesao = "18.0";
  String atrito = "31.0";

  // Lista para armazenar o histórico de cálculos
  final List<Map<String, String>> _historico = [];

  // Controladores para edição
  late TextEditingController _alturaCtrl;
  late TextEditingController _anguloCtrl;
  late TextEditingController _coesaoCtrl;
  late TextEditingController _atritoCtrl;

  @override
  void initState() {
    super.initState();
    _alturaCtrl = TextEditingController(text: altura);
    _anguloCtrl = TextEditingController(text: angulo);
    _coesaoCtrl = TextEditingController(text: coesao);
    _atritoCtrl = TextEditingController(text: atrito);
  }

  @override
  void dispose() {
    _alturaCtrl.dispose();
    _anguloCtrl.dispose();
    _coesaoCtrl.dispose();
    _atritoCtrl.dispose();
    super.dispose();
  }

  void _recalcular() {
    setState(() {
      _historico.insert(0, {
        "data": DateTime.now().toString().substring(0, 16),
        "fsMontante": "1.62",
        "fsJusante": "1.31",
        "resumo": "A: $altura m | Â: $angulo ° | C: $coesao kPa",
      });
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Cálculo realizado e salvo no histórico!"),
        backgroundColor: AppColors.statusStable,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _abrirEditorParametros() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: theme.cardColor,
        title: const Text("Editar Parâmetros"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _campoEdicao("Altura (m)", _alturaCtrl),
              const SizedBox(height: 12),
              _campoEdicao("Ângulo (°)", _anguloCtrl),
              const SizedBox(height: 12),
              _campoEdicao("Coesão (kPa)", _coesaoCtrl),
              const SizedBox(height: 12),
              _campoEdicao("Atrito (°)", _atritoCtrl),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancelar", style: TextStyle(color: theme.textTheme.bodyMedium?.color)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.action, foregroundColor: Colors.white),
            onPressed: () {
              setState(() {
                altura = _alturaCtrl.text;
                angulo = _anguloCtrl.text;
                coesao = _coesaoCtrl.text;
                atrito = _atritoCtrl.text;
              });
              Navigator.pop(context);
            },
            child: const Text("Salvar"),
          ),
        ],
      ),
    );
  }

  void _mostrarHistorico() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Histórico de Simulações", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Expanded(
              child: _historico.isEmpty
                  ? const Center(child: Text("Nenhum cálculo realizado ainda."))
                  : ListView.builder(
                itemCount: _historico.length,
                itemBuilder: (context, index) {
                  final item = _historico[index];
                  return Card(
                    color: isDark ? AppColors.darkBg : AppColors.lightBg,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: const Icon(Icons.history, color: AppColors.action),
                      title: Text(item["data"]!),
                      subtitle: Text(item["resumo"]!),
                      trailing: Text("FS M: ${item["fsMontante"]} | J: ${item["fsJusante"]}", style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _campoEdicao(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Estabilidade de Barragens"),
        leading: IconButton(
          icon: const Icon(Icons.logout, color: Colors.redAccent),
          onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage())),
          tooltip: "Sair do Sistema",
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: _mostrarHistorico,
            tooltip: "Ver Histórico",
          ),
          const ThemeToggleButton(),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Wrap(
            spacing: 24, runSpacing: 24, alignment: WrapAlignment.center,
            children: [
              Container(
                width: 500,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Theme.of(context).dividerColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Parâmetros do Modelo", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        IconButton(
                          icon: const Icon(Icons.edit, color: AppColors.action),
                          onPressed: _abrirEditorParametros,
                          tooltip: "Editar Parâmetros",
                        )
                      ],
                    ),
                    const SizedBox(height: 16),
                    _paramRow("Altura da Barragem", altura, "m"),
                    _paramRow("Ângulo do Talude", angulo, "°"),
                    _paramRow("Coesão (c')", coesao, "kPa"),
                    _paramRow("Ângulo de Atrito (φ')", atrito, "°"),
                    _paramRow("Nível d'água", "+3.5", "m"),
                    const SizedBox(height: 24),

                    const Text("Visualização de Tensões", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.action)),
                    const SizedBox(height: 8),
                    Container(
                      height: 160,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.black.withOpacity(0.26) : Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Theme.of(context).dividerColor),
                      ),
                      child: CustomPaint(painter: GridPainter(isDark)),
                    ),
                  ],
                ),
              ),

              SizedBox(
                width: 450,
                child: Column(
                  children: [
                    _resCard("Talude Montante", "1.62", "ESTÁVEL", isDark ? AppColors.statusStable.withOpacity(0.15) : AppColors.stableBgLight, isDark ? AppColors.statusStable : AppColors.stableTextLight),
                    const SizedBox(height: 16),
                    _resCard("Talude Jusante", "1.31", "ALERTA", isDark ? AppColors.statusAlert.withOpacity(0.15) : AppColors.alertBgLight, isDark ? AppColors.statusAlert : AppColors.alertTextLight),
                    const SizedBox(height: 16),
                    _buildMinorArea(context, "Superfícies Críticas de Deslizamento"),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _recalcular,
        label: const Text("Recalcular"),
        icon: const Icon(Icons.analytics),
        backgroundColor: AppColors.action,
      ),
    );
  }

  Widget _paramRow(String label, String val, String unit) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label), Text("$val $unit", style: const TextStyle(fontWeight: FontWeight.bold))]),
  );

  Widget _resCard(String title, String fs, String status, Color bg, Color txt) => Container(
    padding: const EdgeInsets.all(24), width: double.infinity,
    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16), border: Border.all(color: txt.withOpacity(0.3))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: TextStyle(color: txt, fontWeight: FontWeight.bold)),
      Text("FS: $fs", style: TextStyle(color: txt, fontSize: 32, fontWeight: FontWeight.w900)),
      Text(status, style: TextStyle(color: txt, letterSpacing: 1.2, fontWeight: FontWeight.bold, fontSize: 11)),
    ]),
  );

  Widget _buildMinorArea(BuildContext context, String title) => Container(
    width: double.infinity, padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: Theme.of(context).dividerColor)),
    child: Column(children: [
      Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
      const SizedBox(height: 8),
      Icon(Icons.sledding, size: 30, color: Theme.of(context).iconTheme.color?.withOpacity(0.3)),
    ]),
  );
}

class GridPainter extends CustomPainter {
  final bool isDark;
  GridPainter(this.isDark);
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = isDark ? Colors.white10 : Colors.black12..strokeWidth = 1;
    for (double i = 0; i <= size.width; i += 20) { canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint); }
    for (double i = 0; i <= size.height; i += 20) { canvas.drawLine(Offset(0, i), Offset(size.width, i), paint); }
    final linePaint = Paint()..color = AppColors.action.withOpacity(0.5)..strokeWidth = 2..style = PaintingStyle.stroke;
    var path = Path();
    path.moveTo(0, size.height * 0.8);
    path.quadraticBezierTo(size.width * 0.4, size.height * 0.7, size.width, size.height * 0.2);
    canvas.drawPath(path, linePaint);
  }
  @override bool shouldRepaint(CustomPainter oldDelegate) => false;
}
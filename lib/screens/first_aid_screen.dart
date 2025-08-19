import 'package:flutter/material.dart';

class FirstAidScreen extends StatefulWidget {
  const FirstAidScreen({super.key});

  @override
  State<FirstAidScreen> createState() => _FirstAidScreenState();
}

class _FirstAidScreenState extends State<FirstAidScreen> {
  String _selectedLanguage = 'English';
  bool _isOfflineMode = false;
  bool _isVoiceEnabled = false;
  Set<int> _expandedCategories = {};

  final List<String> _supportedLanguages = [
    'English',
    'Spanish',
    'French',
    'German',
    'Hindi',
    'Chinese',
    'Arabic',
  ];

  @override
  void initState() {
    super.initState();
    _checkOfflineMode();
  }

  void _checkOfflineMode() {
    setState(() {
      _isOfflineMode = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getLocalizedText('First Aid Guide')),
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.language),
            onSelected: (String language) {
              setState(() {
                _selectedLanguage = language;
              });
            },
            itemBuilder: (BuildContext context) {
              return _supportedLanguages.map((String language) {
                return PopupMenuItem<String>(
                  value: language,
                  child: Row(
                    children: [
                      Text(language),
                      if (_selectedLanguage == language)
                        const Icon(Icons.check, color: Colors.green),
                    ],
                  ),
                );
              }).toList();
            },
          ),
          IconButton(
            icon: Icon(
              _isOfflineMode ? Icons.cloud_off : Icons.cloud,
              color: _isOfflineMode ? Colors.orange : Colors.white,
            ),
            onPressed: _toggleOfflineMode,
            tooltip: _getLocalizedText('Toggle Offline Mode'),
          ),
          IconButton(
            icon: Icon(
              _isVoiceEnabled ? Icons.mic : Icons.mic_off,
              color: _isVoiceEnabled ? Colors.green : Colors.white,
            ),
            onPressed: _toggleVoiceCommands,
            tooltip: _getLocalizedText('Toggle Voice Commands'),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2196F3),
              Color(0xFF1976D2),
              Color(0xFF0D47A1),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Offline Mode Banner
              if (_isOfflineMode) _buildOfflineBanner(),
              
              // Header
              _buildHeader(),
              
              // Voice Commands Section
              if (_isVoiceEnabled) _buildVoiceCommandsSection(),
              
              // First Aid Categories
              Expanded(
                child: _buildCategoriesList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOfflineBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.orange.shade100,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.orange.shade300),
      ),
      child: Row(
        children: [
          Icon(
            Icons.cloud_off,
            color: Colors.orange.shade700,
            size: 24,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _getLocalizedText('Offline Mode: All first aid data is available offline'),
              style: TextStyle(
                fontSize: 16,
                color: Colors.orange.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.medical_services,
              size: 40,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            _getLocalizedText('Emergency First Aid'),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2196F3),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _getLocalizedText('Tap on any category for detailed instructions'),
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildVoiceCommandsSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.mic,
                color: Colors.green,
                size: 24,
              ),
              const SizedBox(width: 10),
              Text(
                _getLocalizedText('Voice Commands'),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            _getLocalizedText('Say "Help me" or "Emergency" to activate SOS'),
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _startVoiceRecognition,
                  icon: const Icon(Icons.mic),
                  label: Text(_getLocalizedText('Start Listening')),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesList() {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _getFirstAidCategories().length,
      itemBuilder: (context, index) {
        final category = _getFirstAidCategories()[index];
        final isExpanded = _expandedCategories.contains(index);
        
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _buildCategoryCard(category, index, isExpanded),
        );
      },
    );
  }

  Widget _buildCategoryCard(FirstAidCategory category, int index, bool isExpanded) {
    final categoryInfo = _getCategoryInfo(category);
    
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: Column(
          children: [
            // Header - Always visible
            InkWell(
              onTap: () => _toggleCategory(index),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      categoryInfo.color.withOpacity(0.1),
                      categoryInfo.color.withOpacity(0.05),
                    ],
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: categoryInfo.color.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        categoryInfo.icon,
                        size: 32,
                        color: categoryInfo.color,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _getLocalizedText(categoryInfo.title),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _getLocalizedText(categoryInfo.description),
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      isExpanded ? Icons.expand_less : Icons.expand_more,
                      size: 28,
                      color: categoryInfo.color,
                    ),
                  ],
                ),
              ),
            ),
            
            // Expandable content
            AnimatedCrossFade(
              duration: const Duration(milliseconds: 300),
              crossFadeState: isExpanded 
                ? CrossFadeState.showSecond 
                : CrossFadeState.showFirst,
              firstChild: const SizedBox(height: 0),
              secondChild: _buildExpandedContent(category),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandedContent(FirstAidCategory category) {
    final categoryInfo = _getCategoryInfo(category);
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon placeholder (replacing image)
          Center(
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: categoryInfo.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: categoryInfo.color.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Icon(
                categoryInfo.icon,
                size: 60,
                color: categoryInfo.color,
              ),
            ),
          ),
          const SizedBox(height: 20),
          
          // Step-by-step instructions
                     _buildSection(
             title: _getLocalizedText('Step-by-Step Instructions'),
             icon: Icons.format_list_numbered,
             color: categoryInfo.color,
             content: _buildStepsList(categoryInfo.steps, categoryInfo.color),
           ),
          
          const SizedBox(height: 20),
          
          // Do's
          _buildSection(
            title: _getLocalizedText('Do\'s'),
            icon: Icons.check_circle,
            color: Colors.green,
            content: _buildDosList(categoryInfo.dos, Colors.green),
          ),
          
          const SizedBox(height: 20),
          
          // Don'ts
          _buildSection(
            title: _getLocalizedText('Don\'ts'),
            icon: Icons.cancel,
            color: Colors.red,
            content: _buildDontsList(categoryInfo.donts, Colors.red),
          ),
          
          const SizedBox(height: 20),
          
          // Important Notes
          if (categoryInfo.importantNotes.isNotEmpty)
            _buildSection(
              title: _getLocalizedText('Important Notes'),
              icon: Icons.warning_amber,
              color: Colors.amber,
              content: _buildImportantNotes(categoryInfo.importantNotes, Colors.amber),
            ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Color color,
    required Widget content,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              color: color,
              size: 24,
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        content,
      ],
    );
  }

  Widget _buildStepsList(List<String> steps, Color color) {
    return Column(
      children: steps.asMap().entries.map((entry) {
        final index = entry.key;
        final step = entry.value;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  step,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDosList(List<String> dos, MaterialColor color) {
    return Column(
      children: dos.map((item) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.check_circle,
              color: color,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                item,
                style: TextStyle(
                  fontSize: 16,
                  color: color.shade700,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildDontsList(List<String> donts, MaterialColor color) {
    return Column(
      children: donts.map((item) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.cancel,
              color: color,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                item,
                style: TextStyle(
                  fontSize: 16,
                  color: color.shade700,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildImportantNotes(List<String> notes, MaterialColor color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: notes.map((note) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.info_outline,
                color: color,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  note,
                  style: TextStyle(
                    fontSize: 16,
                    color: color.shade700,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        )).toList(),
      ),
    );
  }

  void _toggleCategory(int index) {
    setState(() {
      if (_expandedCategories.contains(index)) {
        _expandedCategories.remove(index);
      } else {
        _expandedCategories.add(index);
      }
    });
  }

  void _toggleOfflineMode() {
    setState(() {
      _isOfflineMode = !_isOfflineMode;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isOfflineMode 
          ? _getLocalizedText('Offline mode enabled')
          : _getLocalizedText('Online mode enabled')),
        backgroundColor: _isOfflineMode ? Colors.orange : Colors.green,
      ),
    );
  }

  void _toggleVoiceCommands() {
    setState(() {
      _isVoiceEnabled = !_isVoiceEnabled;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isVoiceEnabled 
          ? _getLocalizedText('Voice commands enabled')
          : _getLocalizedText('Voice commands disabled')),
        backgroundColor: _isVoiceEnabled ? Colors.green : Colors.grey,
      ),
    );
  }

  void _startVoiceRecognition() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_getLocalizedText('Listening for voice commands...')),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
    
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _showVoiceCommandDialog();
      }
    });
  }

  void _showVoiceCommandDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.mic, color: Colors.green),
              const SizedBox(width: 10),
              Text(_getLocalizedText('Voice Command Detected')),
            ],
          ),
          content: Text(_getLocalizedText('SOS activated via voice command!')),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(_getLocalizedText('OK')),
            ),
          ],
        );
      },
    );
  }

  List<FirstAidCategory> _getFirstAidCategories() {
    return FirstAidCategory.values;
  }

  String _getLocalizedText(String key) {
    final Map<String, Map<String, String>> translations = {
      'English': {
        'First Aid Guide': 'First Aid Guide',
        'Emergency First Aid': 'Emergency First Aid',
        'Tap on any category for detailed instructions': 'Tap on any category for detailed instructions',
        'Offline Mode: All first aid data is available offline': 'Offline Mode: All first aid data is available offline',
        'Toggle Offline Mode': 'Toggle Offline Mode',
        'Toggle Voice Commands': 'Toggle Voice Commands',
        'Offline mode enabled': 'Offline mode enabled',
        'Online mode enabled': 'Online mode enabled',
        'Voice commands enabled': 'Voice commands enabled',
        'Voice commands disabled': 'Voice commands disabled',
        'Listening for voice commands...': 'Listening for voice commands...',
        'Voice Command Detected': 'Voice Command Detected',
        'SOS activated via voice command!': 'SOS activated via voice command!',
        'OK': 'OK',
        'Voice Commands': 'Voice Commands',
        'Say "Help me" or "Emergency" to activate SOS': 'Say "Help me" or "Emergency" to activate SOS',
        'Start Listening': 'Start Listening',
        'Step-by-Step Instructions': 'Step-by-Step Instructions',
        'Do\'s': 'Do\'s',
        'Don\'ts': 'Don\'ts',
        'Important Notes': 'Important Notes',
        // Category titles
        'CPR': 'CPR',
        'Burns': 'Burns',
        'Bleeding': 'Bleeding',
        'Fractures': 'Fractures',
        'Choking': 'Choking',
        'Heat Stroke': 'Heat Stroke',
        'Hypothermia': 'Hypothermia',
        'Electric Shock': 'Electric Shock',
        'Poisoning': 'Poisoning',
        'Drowning': 'Drowning',
        'Seizures': 'Seizures',
        'Allergic Reactions': 'Allergic Reactions',
        // Category descriptions
        'Cardiopulmonary resuscitation for cardiac arrest': 'Cardiopulmonary resuscitation for cardiac arrest',
        'Treatment for thermal and chemical burns': 'Treatment for thermal and chemical burns',
        'Control bleeding and wound care': 'Control bleeding and wound care',
        'Immobilization and first aid for broken bones': 'Immobilization and first aid for broken bones',
        'Heimlich maneuver and airway obstruction': 'Heimlich maneuver and airway obstruction',
        'Emergency cooling and heat illness treatment': 'Emergency cooling and heat illness treatment',
        'Warming techniques for cold exposure': 'Warming techniques for cold exposure',
        'Safety and treatment for electrical injuries': 'Safety and treatment for electrical injuries',
        'Emergency response to toxic substances': 'Emergency response to toxic substances',
        'Water rescue and resuscitation': 'Water rescue and resuscitation',
        'Emergency care for seizure episodes': 'Emergency care for seizure episodes',
        'Treatment for severe allergic reactions': 'Treatment for severe allergic reactions',
      },
      'Spanish': {
        'First Aid Guide': 'Guía de Primeros Auxilios',
        'Emergency First Aid': 'Primeros Auxilios de Emergencia',
        'Tap on any category for detailed instructions': 'Toca cualquier categoría para instrucciones detalladas',
        'Offline Mode: All first aid data is available offline': 'Modo Sin Conexión: Todos los datos de primeros auxilios están disponibles sin conexión',
        'Toggle Offline Mode': 'Alternar Modo Sin Conexión',
        'Toggle Voice Commands': 'Alternar Comandos de Voz',
        'Offline mode enabled': 'Modo sin conexión habilitado',
        'Online mode enabled': 'Modo en línea habilitado',
        'Voice commands enabled': 'Comandos de voz habilitados',
        'Voice commands disabled': 'Comandos de voz deshabilitados',
        'Listening for voice commands...': 'Escuchando comandos de voz...',
        'Voice Command Detected': 'Comando de Voz Detectado',
        'SOS activated via voice command!': '¡SOS activado por comando de voz!',
        'OK': 'OK',
        'Voice Commands': 'Comandos de Voz',
        'Say "Help me" or "Emergency" to activate SOS': 'Di "Ayúdame" o "Emergencia" para activar SOS',
        'Start Listening': 'Comenzar a Escuchar',
        'Step-by-Step Instructions': 'Instrucciones Paso a Paso',
        'Do\'s': 'Qué Hacer',
        'Don\'ts': 'Qué No Hacer',
        'Important Notes': 'Notas Importantes',
        // Category titles
        'CPR': 'RCP',
        'Burns': 'Quemaduras',
        'Bleeding': 'Sangrado',
        'Fractures': 'Fracturas',
        'Choking': 'Asfixia',
        'Heat Stroke': 'Golpe de Calor',
        'Hypothermia': 'Hipotermia',
        'Electric Shock': 'Descarga Eléctrica',
        'Poisoning': 'Envenenamiento',
        'Drowning': 'Ahogamiento',
        'Seizures': 'Convulsiones',
        'Allergic Reactions': 'Reacciones Alérgicas',
        // Category descriptions
        'Cardiopulmonary resuscitation for cardiac arrest': 'Reanimación cardiopulmonar para paro cardíaco',
        'Treatment for thermal and chemical burns': 'Tratamiento para quemaduras térmicas y químicas',
        'Control bleeding and wound care': 'Control del sangrado y cuidado de heridas',
        'Immobilization and first aid for broken bones': 'Inmovilización y primeros auxilios para huesos rotos',
        'Heimlich maneuver and airway obstruction': 'Maniobra de Heimlich y obstrucción de las vías respiratorias',
        'Emergency cooling and heat illness treatment': 'Enfriamiento de emergencia y tratamiento de enfermedades por calor',
        'Warming techniques for cold exposure': 'Técnicas de calentamiento para exposición al frío',
        'Safety and treatment for electrical injuries': 'Seguridad y tratamiento para lesiones eléctricas',
        'Emergency response to toxic substances': 'Respuesta de emergencia a sustancias tóxicas',
        'Water rescue and resuscitation': 'Rescate acuático y reanimación',
        'Emergency care for seizure episodes': 'Atención de emergencia para episodios convulsivos',
        'Treatment for severe allergic reactions': 'Tratamiento para reacciones alérgicas graves',
      },
    };

    return translations[_selectedLanguage]?[key] ?? key;
  }

  CategoryInfo _getCategoryInfo(FirstAidCategory category) {
    switch (category) {
      case FirstAidCategory.cpr:
        return CategoryInfo(
          title: 'CPR',
          description: 'Cardiopulmonary resuscitation for cardiac arrest',
          icon: Icons.air,
          color: Colors.red,
          steps: [
            'Check if the person is responsive and breathing normally',
            'Call emergency services (911) immediately',
            'Position the person on their back on a firm surface',
            'Place the heel of one hand on the center of the chest',
            'Place the other hand on top and interlock fingers',
            'Position your shoulders directly above your hands',
            'Push hard and fast at a rate of 100-120 compressions per minute',
            'Allow the chest to recoil completely between compressions',
            'After 30 compressions, give 2 rescue breaths',
            'Continue cycles of 30 compressions and 2 breaths until help arrives',
          ],
          dos: [
            'Call emergency services immediately',
            'Perform compressions at the correct rate and depth',
            'Allow full chest recoil between compressions',
            'Continue until emergency personnel arrive',
          ],
          donts: [
            'Do not perform CPR on someone who is breathing normally',
            'Do not stop unless the person starts breathing',
            'Do not perform rescue breaths if you are not trained',
            'Do not move the person unless absolutely necessary',
          ],
          importantNotes: [
            'CPR should only be performed on unresponsive, non-breathing adults',
            'The chest should be compressed at least 2 inches deep',
            'Do not stop CPR unless the person starts breathing or emergency personnel arrive',
          ],
        );

      case FirstAidCategory.burns:
        return CategoryInfo(
          title: 'Burns',
          description: 'Treatment for thermal and chemical burns',
          icon: Icons.local_fire_department,
          color: Colors.orange,
          steps: [
            'Remove the person from the source of the burn',
            'Cool the burn with cool (not cold) running water for 10-20 minutes',
            'Remove any jewelry or tight items from the burned area',
            'Cover the burn with a sterile, non-stick bandage',
            'Do not break blisters or apply creams, ointments, or ice',
            'Elevate the burned area if possible',
            'Seek medical attention for severe burns',
          ],
          dos: [
            'Cool the burn immediately with cool water',
            'Remove jewelry and tight items',
            'Cover with sterile bandage',
            'Elevate the burned area if possible',
          ],
          donts: [
            'Never use ice on burns',
            'Do not apply butter, oil, or home remedies',
            'Do not break blisters',
            'Do not remove clothing stuck to the burn',
          ],
          importantNotes: [
            'Never use ice on burns as it can cause further tissue damage',
            'Do not apply butter, oil, or home remedies to burns',
            'Seek immediate medical care for burns larger than 3 inches or on face, hands, feet, or genitals',
          ],
        );

      case FirstAidCategory.bleeding:
        return CategoryInfo(
          title: 'Bleeding',
          description: 'Control bleeding and wound care',
          icon: Icons.healing,
                      color: Colors.red,
          steps: [
            'Apply direct pressure to the wound with a clean cloth or sterile gauze',
            'Elevate the injured area above the heart if possible',
            'Maintain pressure for at least 10-15 minutes',
            'If bleeding continues, apply additional layers of cloth',
            'Use a pressure bandage to secure the dressing',
            'Apply pressure to pressure points if direct pressure fails',
            'Keep the person calm and lying down',
          ],
          dos: [
            'Apply direct pressure immediately',
            'Use clean, sterile materials',
            'Elevate the injured area if possible',
            'Keep the person calm and still',
          ],
          donts: [
            'Never remove a blood-soaked bandage',
            'Do not apply a tourniquet unless absolutely necessary',
            'Do not probe or clean the wound deeply',
            'Do not remove embedded objects',
          ],
          importantNotes: [
            'Never remove a blood-soaked bandage - add more layers on top',
            'Seek immediate medical care for severe bleeding or if blood is bright red and spurting',
            'Apply a tourniquet only as a last resort for life-threatening bleeding',
          ],
        );

      case FirstAidCategory.fractures:
        return CategoryInfo(
          title: 'Fractures',
          description: 'Immobilize and care for broken bones',
          icon: Icons.accessibility_new,
          color: Colors.purple,
          steps: [
            'Stop any bleeding and treat wounds first',
            'Immobilize the injured area to prevent further damage',
            'Apply ice packs wrapped in cloth to reduce swelling',
            'Elevate the injured area if possible',
            'Create a splint using rigid materials (boards, magazines, etc.)',
            'Secure the splint above and below the injury',
            'Seek immediate medical attention',
          ],
          dos: [
            'Immobilize the injured area',
            'Apply ice to reduce swelling',
            'Elevate the injured area if possible',
            'Seek medical attention immediately',
          ],
          donts: [
            'Never try to straighten or realign a broken bone',
            'Do not move the person if there is a suspected neck or back injury',
            'Do not apply ice directly to the skin',
            'Do not give pain medication without medical advice',
          ],
          importantNotes: [
            'Never try to straighten or realign a broken bone',
            'Do not move the person if there is a suspected neck or back injury',
            'Apply ice for 15-20 minutes at a time with breaks',
          ],
        );

      case FirstAidCategory.choking:
        return CategoryInfo(
          title: 'Choking',
          description: 'Heimlich maneuver and airway obstruction',
          icon: Icons.breakfast_dining,
          color: Colors.indigo,
          steps: [
            'Ask "Are you choking?" and look for signs of distress',
            'Stand behind the person and wrap your arms around their waist',
            'Make a fist with one hand and place it above the navel',
            'Grasp your fist with your other hand',
            'Give quick, upward thrusts into the abdomen',
            'Continue until the object is expelled or the person becomes unconscious',
            'If the person becomes unconscious, begin CPR',
          ],
          dos: [
            'Act quickly when someone is choking',
            'Use the Heimlich maneuver for conscious adults',
            'Call emergency services if the person becomes unconscious',
            'Be prepared to start CPR if needed',
          ],
          donts: [
            'Do not perform the Heimlich maneuver on infants',
            'Do not slap the person on the back',
            'Do not give the person anything to drink',
            'Do not perform if the person can speak or cough',
          ],
          importantNotes: [
            'The Heimlich maneuver should only be used on conscious adults',
            'For pregnant women, place hands higher on the chest',
            'For infants, use back blows and chest thrusts instead',
          ],
        );

      case FirstAidCategory.heatStroke:
        return CategoryInfo(
          title: 'Heat Stroke',
          description: 'Emergency cooling and heat illness treatment',
          icon: Icons.thermostat,
          color: Colors.red,
          steps: [
            'Move the person to a cool, shaded area',
            'Remove excess clothing and loosen tight clothing',
            'Apply cool, wet cloths to the skin',
            'Fan the person to increase air circulation',
            'Apply ice packs to armpits, groin, and neck',
            'Immerse in cool water if possible',
            'Monitor breathing and consciousness',
            'Seek immediate medical attention',
          ],
          dos: [
            'Move to a cool area immediately',
            'Remove excess clothing',
            'Apply cool compresses',
            'Seek medical attention',
          ],
          donts: [
            'Do not give the person anything to drink if unconscious',
            'Do not use very cold water',
            'Do not give alcohol or caffeine',
            'Do not leave the person alone',
          ],
          importantNotes: [
            'Do not give the person anything to drink if they are unconscious',
            'Avoid using very cold water as it can cause shock',
            'Heat stroke is a medical emergency - call 911 immediately',
          ],
        );

      case FirstAidCategory.hypothermia:
        return CategoryInfo(
          title: 'Hypothermia',
          description: 'Warming techniques for cold exposure',
          icon: Icons.ac_unit,
          color: Colors.blue,
          steps: [
            'Move the person to a warm, dry location',
            'Remove wet clothing and replace with dry, warm clothing',
            'Wrap the person in blankets or sleeping bags',
            'Apply warm, dry compresses to the chest, neck, and groin',
            'Give warm, non-alcoholic beverages if the person is conscious',
            'Avoid direct heat sources like heating pads or hot water',
            'Monitor breathing and consciousness',
          ],
          dos: [
            'Move to a warm location',
            'Remove wet clothing',
            'Use warm blankets',
            'Give warm beverages if conscious',
          ],
          donts: [
            'Do not rub the person\'s arms and legs',
            'Do not use direct heat sources',
            'Do not give alcohol',
            'Do not immerse in hot water',
          ],
          importantNotes: [
            'Do not rub the person\'s arms and legs',
            'Avoid giving alcohol as it can worsen hypothermia',
            'Seek medical attention for severe hypothermia',
          ],
        );

      case FirstAidCategory.electricShock:
        return CategoryInfo(
          title: 'Electric Shock',
          description: 'Safety and treatment for electrical injuries',
          icon: Icons.bolt,
          color: Colors.yellow,
          steps: [
            'Do not touch the person if they are still in contact with electricity',
            'Turn off the power source if possible',
            'Use a non-conductive object to move the person away from the source',
            'Check for breathing and pulse',
            'Begin CPR if the person is not breathing',
            'Cover any burns with sterile dressings',
            'Seek immediate medical attention',
          ],
          dos: [
            'Turn off the power source if safe to do so',
            'Use non-conductive materials',
            'Check breathing and pulse',
            'Seek medical attention',
          ],
          donts: [
            'Never touch someone in contact with electricity',
            'Do not use wet materials',
            'Do not move the person while still in contact',
            'Do not ignore electrical burns',
          ],
          importantNotes: [
            'Never touch someone who is in contact with electricity',
            'Electrical burns may have entry and exit wounds',
            'Internal injuries may not be visible - always seek medical care',
          ],
        );

      case FirstAidCategory.poisoning:
        return CategoryInfo(
          title: 'Poisoning',
          description: 'Emergency response to toxic substances',
          icon: Icons.warning,
          color: Colors.deepPurple,
          steps: [
            'Remove the person from the source of poison if safe',
            'Call poison control center immediately',
            'Do not induce vomiting unless directed by professionals',
            'Remove contaminated clothing',
            'Rinse skin or eyes with water if exposed',
            'Collect the poison container or sample if possible',
            'Monitor breathing and consciousness',
          ],
          dos: [
            'Call poison control immediately',
            'Remove contaminated clothing',
            'Rinse exposed areas with water',
            'Save the poison container',
          ],
          donts: [
            'Do not induce vomiting',
            'Do not give anything by mouth',
            'Do not use home remedies',
            'Do not wait for symptoms to appear',
          ],
          importantNotes: [
            'Do not induce vomiting unless directed by poison control',
            'Keep the poison container for identification',
            'Call poison control even if no symptoms are present',
          ],
        );

      case FirstAidCategory.drowning:
        return CategoryInfo(
          title: 'Drowning',
          description: 'Water rescue and resuscitation',
          icon: Icons.pool,
          color: Colors.cyan,
          steps: [
            'Ensure your own safety before attempting rescue',
            'Remove the person from the water safely',
            'Check for breathing and pulse',
            'Begin CPR if the person is not breathing',
            'Place the person in recovery position if breathing',
            'Keep the person warm and dry',
            'Seek immediate medical attention',
          ],
          dos: [
            'Ensure your own safety first',
            'Remove from water safely',
            'Begin CPR if needed',
            'Keep the person warm',
          ],
          donts: [
            'Do not put yourself in danger',
            'Do not attempt rescue if not trained',
            'Do not delay calling emergency services',
            'Do not assume the person is dead',
          ],
          importantNotes: [
            'Always ensure your own safety before attempting rescue',
            'Begin CPR immediately for non-breathing victims',
            'Even small amounts of water can cause drowning',
          ],
        );

      case FirstAidCategory.seizures:
        return CategoryInfo(
          title: 'Seizures',
          description: 'Emergency care for seizure episodes',
          icon: Icons.psychology,
          color: Colors.teal,
          steps: [
            'Stay calm and clear the area of dangerous objects',
            'Do not restrain the person',
            'Place something soft under their head',
            'Turn them on their side to prevent choking',
            'Do not put anything in their mouth',
            'Time the seizure duration',
            'Stay with them until the seizure ends',
          ],
          dos: [
            'Clear the area of dangerous objects',
            'Place soft padding under the head',
            'Turn the person on their side',
            'Time the seizure duration',
          ],
          donts: [
            'Do not restrain the person',
            'Do not put anything in their mouth',
            'Do not try to stop the seizure',
            'Do not give water or food immediately',
          ],
          importantNotes: [
            'Do not put anything in the person\'s mouth during a seizure',
            'Most seizures last 1-3 minutes',
            'Call emergency services if the seizure lasts more than 5 minutes',
          ],
        );

      case FirstAidCategory.allergicReactions:
        return CategoryInfo(
          title: 'Allergic Reactions',
          description: 'Treatment for severe allergic reactions',
          icon: Icons.warning,
          color: Colors.pink,
          steps: [
            'Recognize the signs of severe allergic reaction',
            'Call emergency services immediately',
            'Use epinephrine auto-injector if available',
            'Help the person use their auto-injector',
            'Lie them flat with legs elevated',
            'Monitor breathing and consciousness',
            'Stay with them until help arrives',
          ],
          dos: [
            'Call emergency services immediately',
            'Use epinephrine if prescribed',
            'Lie flat with legs elevated',
            'Stay with the person',
          ],
          donts: [
            'Do not wait to see if symptoms improve',
            'Do not give antihistamines for severe reactions',
            'Do not let the person stand or walk',
            'Do not delay seeking medical help',
          ],
          importantNotes: [
            'Severe allergic reactions can be life-threatening',
            'Epinephrine should be used immediately for severe reactions',
            'Always call emergency services for severe allergic reactions',
          ],
        );
    }
  }
}

enum FirstAidCategory {
  cpr,
  burns,
  bleeding,
  fractures,
  choking,
  heatStroke,
  hypothermia,
  electricShock,
  poisoning,
  drowning,
  seizures,
  allergicReactions,
}

class CategoryInfo {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final List<String> steps;
  final List<String> dos;
  final List<String> donts;
  final List<String> importantNotes;

  CategoryInfo({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.steps,
    required this.dos,
    required this.donts,
    required this.importantNotes,
  });
}

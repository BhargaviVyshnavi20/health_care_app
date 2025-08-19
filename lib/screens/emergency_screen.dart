import 'package:flutter/material.dart';

class EmergencyScreen extends StatefulWidget {
  const EmergencyScreen({super.key});

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  bool _isSOSActive = false;
  bool _isVoiceEnabled = false;
  String _selectedLanguage = 'English';
  String _localHospitalNumber = '';
  final List<_Contact> _contacts = [
    _Contact(name: '', phone: ''),
    _Contact(name: '', phone: ''),
    _Contact(name: '', phone: ''),
  ];

  final List<String> _supportedLanguages = [
    'English',
    'Hindi',
    'Telugu',
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
    _pulseController.repeat(reverse: true);
  }

  void _showEditEmergencyInfo() {
    final TextEditingController hospitalController =
        TextEditingController(text: _localHospitalNumber);
    final List<TextEditingController> nameControllers = List.generate(
      3,
      (i) => TextEditingController(text: _contacts[i].name),
    );
    final List<TextEditingController> phoneControllers = List.generate(
      3,
      (i) => TextEditingController(text: _contacts[i].phone),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Emergency Info'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Local Hospital Number'),
              const SizedBox(height: 6),
              TextField(
                controller: hospitalController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  hintText: 'Enter hospital number',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text('Emergency Contacts (3)'),
              const SizedBox(height: 6),
              for (int i = 0; i < 3; i++) ...[
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: nameControllers[i],
                        decoration: InputDecoration(
                          labelText: 'Name ${i + 1}',
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: phoneControllers[i],
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          labelText: 'Phone ${i + 1}',
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _localHospitalNumber = hospitalController.text.trim();
                for (int i = 0; i < 3; i++) {
                  _contacts[i] = _Contact(
                    name: nameControllers[i].text.trim(),
                    phone: phoneControllers[i].text.trim(),
                  );
                }
              });
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getLocalizedText('Emergency SOS')),
        backgroundColor: Colors.red,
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
              _isVoiceEnabled ? Icons.mic : Icons.mic_off,
              color: _isVoiceEnabled ? Colors.green : Colors.white,
            ),
            onPressed: _toggleVoiceCommands,
            tooltip: _getLocalizedText('Toggle Voice Commands'),
          ),
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: _showEditEmergencyInfo,
            tooltip: 'Edit',
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.red,
              Color(0xFFD32F2F),
              Color(0xFFB71C1C),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildSOSSection(),
                const SizedBox(height: 30),
                if (_isVoiceEnabled) _buildVoiceCommandsSection(),
                if (_isVoiceEnabled) const SizedBox(height: 25),
                _buildEmergencyServicesSection(),
                const SizedBox(height: 25),
                _buildSMSAlertSection(),
                const SizedBox(height: 25),
                _buildMapPreviewSection(),
                const SizedBox(height: 25),
                _buildEmergencyContactsSection(),
                const SizedBox(height: 20),
                _buildDisclaimer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSOSSection() {
    return Column(
      children: [
        Text(
          _getLocalizedText('EMERGENCY SOS'),
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 2.0,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          _getLocalizedText('Tap the button below to activate emergency mode'),
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white70,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 30),
        GestureDetector(
          onTap: _activateSOS,
          child: AnimatedBuilder(
            animation: _pulseAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _isSOSActive ? _pulseAnimation.value : 1.0,
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    color: _isSOSActive ? Colors.white : Colors.red.shade700,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _isSOSActive ? Icons.emergency : Icons.warning,
                          size: _isSOSActive ? 80 : 80,
                          color: _isSOSActive ? Colors.red : Colors.white,
                        ),
                        if (!_isSOSActive) ...[
                          const SizedBox(height: 10),
                          Text(
                            _getLocalizedText('SOS'),
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildVoiceCommandsSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
              const Icon(
                Icons.mic,
                color: Colors.green,
                size: 24,
              ),
              const SizedBox(width: 10),
              Text(
                _getLocalizedText('Voice Command'),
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
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 20),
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

  Widget _buildEmergencyServicesSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
              const Icon(
                Icons.phone,
                color: Colors.red,
                size: 24,
              ),
              const SizedBox(width: 10),
              Text(
                _getLocalizedText('Emergency Services'),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildEmergencyServiceCard(
                  icon: Icons.phone,
                  title: _getLocalizedText('Call 108'),
                  subtitle: _getLocalizedText('Emergency Services'),
                  color: Colors.red,
                  onTap: () => _callEmergencyService('108'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: _buildEmergencyServiceCard(
                  icon: Icons.local_hospital,
                  title: _getLocalizedText('Local Hospital'),
                  subtitle: _localHospitalNumber.isEmpty ? _getLocalizedText('Not set') : _localHospitalNumber,
                  color: Colors.green,
                  onTap: () => _callEmergencyService(_localHospitalNumber),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: _buildEmergencyServiceCard(
                  icon: Icons.local_police,
                  title: _getLocalizedText('Police'),
                  subtitle: '100',
                  color: Colors.indigo,
                  onTap: () => _callEmergencyService('100'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyServiceCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 30,
              color: color,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: color.withOpacity(0.8),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSMSAlertSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
              const Icon(
                Icons.sms,
                color: Colors.orange,
                size: 24,
              ),
              const SizedBox(width: 10),
              Text(
                _getLocalizedText('SMS Alert with Location'),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            _getLocalizedText('Send your current location to emergency contacts'),
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _sendSMSAlert,
                  icon: const Icon(Icons.location_on),
                  label: Text(_getLocalizedText('Send Location Alert')),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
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

  Widget _buildMapPreviewSection() {
    return Container(
      width: double.infinity,
      height: 200,
      padding: const EdgeInsets.all(20),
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
              const Icon(
                Icons.map,
                color: Colors.green,
                size: 24,
              ),
              const SizedBox(width: 10),
              Text(
                _getLocalizedText('Current Location'),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.map_outlined,
                    size: 50,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _getLocalizedText('Map Preview'),
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    _getLocalizedText('Location: 40.7128° N, 74.0060° W'),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyContactsSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
              const Icon(
                Icons.contacts,
                color: Colors.purple,
                size: 24,
              ),
              const SizedBox(width: 10),
              Text(
                _getLocalizedText('Emergency Contacts'),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          for (int i = 0; i < 3; i++) ...[
            if (i > 0) const SizedBox(height: 15),
            _buildEmergencyContactCard(
              name: _contacts[i].name.isEmpty ? _getLocalizedText('Not set') : _contacts[i].name,
              relation: _getLocalizedText('Contact ${i + 1}'),
              phone: _contacts[i].phone,
              color: [Colors.purple, Colors.indigo, Colors.teal][i],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEmergencyContactCard({
    required String name,
    required String relation,
    required String phone,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.person,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  relation,
                  style: TextStyle(
                    fontSize: 14,
                    color: color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  phone.isEmpty ? _getLocalizedText('Not set') : phone,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.call),
            onPressed: phone.isEmpty ? null : () => _callEmergencyContact(name, phone),
            color: color,
            style: IconButton.styleFrom(
              backgroundColor: color.withOpacity(0.1),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDisclaimer() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.warning_amber,
            color: Colors.amber,
            size: 30,
          ),
          const SizedBox(height: 10),
          Text(
            _getLocalizedText('Important Notice'),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.amber,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _getLocalizedText('This emergency system is for genuine emergencies only. Misuse may result in legal consequences. Always verify the emergency before activating SOS.'),
            style: const TextStyle(
              fontSize: 14,
              color: Colors.amber,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _activateSOS() {
    setState(() {
      _isSOSActive = !_isSOSActive;
    });

    if (_isSOSActive) {
      _showEmergencyDialog();
      _pulseController.repeat(reverse: true);
    } else {
      _pulseController.stop();
      _pulseController.reset();
    }
  }

  void _showEmergencyDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.red.shade50,
          title: Row(
            children: [
              const Icon(Icons.emergency, color: Colors.red, size: 30),
              const SizedBox(width: 10),
              Text('Emergency', style: const TextStyle(color: Colors.red)),
            ],
          ),
          content: Text(
            _getLocalizedText('Emergency mode has been activated. Emergency services will be contacted and your location will be shared with emergency contacts.'),
            style: const TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _callEmergencyService('108');
              },
              child: Text(_getLocalizedText('Call Emergency Services')),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _sendSMSAlert();
              },
              child: Text(_getLocalizedText('Send Location Alert')),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  _isSOSActive = false;
                });
                _pulseController.stop();
                _pulseController.reset();
              },
              child: Text(_getLocalizedText('Cancel')),
            ),
          ],
        );
      },
    );
  }

  void _callEmergencyService(String number) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${_getLocalizedText('Calling emergency service')}: ${number.isEmpty ? _getLocalizedText('Not set') : number}'),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _callEmergencyContact(String name, String phone) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${_getLocalizedText('Calling')} $name: $phone'),
        backgroundColor: Colors.purple,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _sendSMSAlert() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_getLocalizedText('SMS alert sent to emergency contacts with your location')),
        backgroundColor: Colors.orange,
        duration: const Duration(seconds: 3),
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
              Text(_getLocalizedText('Voice Command')),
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

  String _getLocalizedText(String key) {
    final Map<String, Map<String, String>> translations = {
      'English': {
        'Emergency SOS': 'Emergency SOS',
        'EMERGENCY SOS': 'EMERGENCY SOS',
        'Tap the button below to activate emergency mode': 'Tap the button below to activate emergency mode',
        'ACTIVATED': 'ACTIVATED',
        'SOS': 'SOS',
        'Voice Command': 'Voice Command',
        'Say "Help me" or "Emergency" to activate SOS': 'Say "Help me" or "Emergency" to activate SOS',
        'Start Listening': 'Start Listening',
        'Emergency Services': 'Emergency Services',
        'Call 108': 'Call 108',
        'Local Hospital': 'Local Hospital',
        'Police': 'Police',
        'SMS Alert with Location': 'SMS Alert with Location',
        'Send your current location to emergency contacts': 'Send your current location to emergency contacts',
        'Send Location Alert': 'Send Location Alert',
        'Current Location': 'Current Location',
        'Map Preview': 'Map Preview',
        'Location: 40.7128° N, 74.0060° W': 'Location: 40.7128° N, 74.0060° W',
        'Emergency Contacts': 'Emergency Contacts',
        'Data Status': 'Data Status',
        'Download Offline Data': 'Download Offline Data',
        'Download size: ~1.8 MB': 'Download size: ~1.8 MB',
        'Important Notice': 'Important Notice',
        'This emergency system is for genuine emergencies only. Misuse may result in legal consequences. Always verify the emergency before activating SOS.': 'This emergency system is for genuine emergencies only. Misuse may result in legal consequences. Always verify the emergency before activating SOS.',
        'EMERGENCY ACTIVATED': 'EMERGENCY ACTIVATED',
        'Emergency mode has been activated. Emergency services will be contacted and your location will be shared with emergency contacts.': 'Emergency mode has been activated. Emergency services will be contacted and your location will be shared with emergency contacts.',
        'Call Emergency Services': 'Call Emergency Services',
        'Cancel': 'Cancel',
        'Calling emergency service': 'Calling emergency service',
        'Calling': 'Calling',
        'SMS alert sent to emergency contacts with your location': 'SMS alert sent to emergency contacts with your location',
        'Toggle Voice Commands': 'Toggle Voice Commands',
        'Voice commands enabled': 'Voice commands enabled',
        'Voice commands disabled': 'Voice commands disabled',
        'Listening for voice commands...': 'Listening for voice commands...',
        'SOS activated via voice command!': 'SOS activated via voice command!',
        'OK': 'OK',
        'Emergency Settings': 'Emergency Settings',
        'Configure emergency contacts, location sharing preferences, and emergency service numbers.': 'Configure emergency contacts, location sharing preferences, and emergency service numbers.',
        'Not set': 'Not set',
        'Contact 1': 'Contact 1',
        'Contact 2': 'Contact 2',
        'Contact 3': 'Contact 3',
        'Calling': 'Calling',
      },
    };

    return translations[_selectedLanguage]?[key] ?? key;
  }
}

class _Contact {
  final String name;
  final String phone;
  _Contact({required this.name, required this.phone});
}

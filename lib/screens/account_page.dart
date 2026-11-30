import 'package:flutter/material.dart';

import '../theme/harbor_theme.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  final _nameCtrl = TextEditingController(text: 'Harbor Guest');
  final _emailCtrl = TextEditingController(text: 'guest@harborstay.com');
  final _phoneCtrl = TextEditingController(text: '');

  bool _emailOffers = true;
  bool _smsAlerts = false;
  bool _savePrefs = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  void _save() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Save profile?'),
        content: Text(
          'Name: ${_nameCtrl.text.trim()}\n'
          'Email: ${_emailCtrl.text.trim()}\n'
          'Phone: ${_phoneCtrl.text.trim().isEmpty ? '—' : _phoneCtrl.text.trim()}\n'
          'Email offers: ${_emailOffers ? 'On' : 'Off'}\n'
          'SMS alerts: ${_smsAlerts ? 'On' : 'Off'}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Account preferences saved')),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _signOut() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Sign out?'),
        content: const Text('Return to the Harbor Stay login screen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Stay'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.of(context)
                  .pushNamedAndRemoveUntil('/', (route) => false);
            },
            child: const Text('Sign out'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Your account', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 6),
        const Text(
          'Manage guest details and stay preferences.',
          style: TextStyle(color: HarborColors.muted),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 36,
                  backgroundColor: HarborColors.foam,
                  child: Icon(
                    Icons.sailing,
                    size: 36,
                    color: HarborColors.oceanDeep,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  _nameCtrl.text.trim().isEmpty
                      ? 'Harbor Guest'
                      : _nameCtrl.text.trim(),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Text(
                  'Member · Coastal stays',
                  style: TextStyle(color: HarborColors.muted),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Full name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.mail_outline),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _phoneCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone (optional)',
                    prefixIcon: Icon(Icons.phone_outlined),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Email offers'),
                subtitle: const Text('Seasonal rates and coastal packages'),
                value: _emailOffers,
                activeThumbColor: HarborColors.sea,
                onChanged: (v) => setState(() => _emailOffers = v),
              ),
              SwitchListTile(
                title: const Text('SMS stay alerts'),
                subtitle: const Text('Check-in reminders by text'),
                value: _smsAlerts,
                activeThumbColor: HarborColors.sea,
                onChanged: (v) => setState(() => _smsAlerts = v),
              ),
              CheckboxListTile(
                title: const Text('Remember preferences on this device'),
                value: _savePrefs,
                activeColor: HarborColors.sea,
                controlAffinity: ListTileControlAffinity.leading,
                onChanged: (v) => setState(() => _savePrefs = v ?? false),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: _save,
          icon: const Icon(Icons.save_outlined),
          label: const Text('Save account'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: _signOut,
          icon: const Icon(Icons.logout),
          label: const Text('Sign out'),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

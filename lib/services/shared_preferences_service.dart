import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/studio_project.dart';
import '../mock/mock_data.dart';

class SharedPreferencesService extends ChangeNotifier {
  SharedPreferences? _prefs;

  String _appearanceMode = 'dark_studio';
  String _animationMode = 'balanced';
  bool _hapticFeedback = true;
  StudioProject? _lastProject;
  List<StudioProject> _history = [];

  String get appearanceMode => _appearanceMode;
  String get animationMode => _animationMode;
  bool get hapticFeedback => _hapticFeedback;
  StudioProject? get lastProject => _lastProject;
  List<StudioProject> get history => _history;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();

    _appearanceMode = _prefs?.getString('appearance_mode') ?? 'dark_studio';
    _animationMode = _prefs?.getString('animation_mode') ?? 'balanced';
    _hapticFeedback = _prefs?.getBool('haptic_feedback') ?? true;

    // Load Last Project
    final lastProjectStr = _prefs?.getString('studio_last_project');
    if (lastProjectStr != null) {
      try {
        _lastProject = StudioProject.fromJson(jsonDecode(lastProjectStr));
      } catch (e) {
        _lastProject = MockData.defaultLastProject;
      }
    } else {
      _lastProject = MockData.defaultLastProject;
    }

    // Load History
    final historyStr = _prefs?.getString('studio_history');
    if (historyStr != null) {
      try {
        final List<dynamic> decoded = jsonDecode(historyStr);
        _history = decoded.map((e) => StudioProject.fromJson(e)).toList();
      } catch (e) {
        _history = List.from(MockData.defaultHistory);
      }
    } else {
      _history = List.from(MockData.defaultHistory);
    }

    notifyListeners();
  }

  Future<void> setAppearanceMode(String mode) async {
    _appearanceMode = mode;
    await _prefs?.setString('appearance_mode', mode);
    notifyListeners();
  }

  Future<void> setAnimationMode(String mode) async {
    _animationMode = mode;
    await _prefs?.setString('animation_mode', mode);
    notifyListeners();
  }

  Future<void> setHapticFeedback(bool enabled) async {
    _hapticFeedback = enabled;
    await _prefs?.setBool('haptic_feedback', enabled);
    notifyListeners();
  }

  Future<void> deleteProjectFromHistory(int index) async {
    if (index >= 0 && index < _history.length) {
      _history.removeAt(index);
      await _saveHistory();
      notifyListeners();
    }
  }

  Future<void> addProjectToHistory(StudioProject project) async {
    _history.insert(0, project);
    _lastProject = project;
    await _saveLastProject();
    await _saveHistory();
    notifyListeners();
  }

  Future<void> _saveLastProject() async {
    if (_lastProject != null) {
      await _prefs?.setString('studio_last_project', jsonEncode(_lastProject!.toJson()));
    }
  }

  Future<void> _saveHistory() async {
    final List<Map<String, dynamic>> jsonList = _history.map((e) => e.toJson()).toList();
    await _prefs?.setString('studio_history', jsonEncode(jsonList));
  }

  Future<void> clearAllData() async {
    await _prefs?.clear();
    await init(); // Reset to defaults
  }
}

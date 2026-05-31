import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FindMyCarApp extends StatelessWidget {
  const FindMyCarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Find My Car',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const FindMyCarHome(),
    );
  }
}

class FindMyCarHome extends StatefulWidget {
  const FindMyCarHome({super.key});

  @override
  State<FindMyCarHome> createState() => _FindMyCarHomeState();
}

class _FindMyCarHomeState extends State<FindMyCarHome> {
  double? _savedLatitude;
  double? _savedLongitude;
  bool _isLoading = false;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _loadSavedLocation();
  }

  Future<void> _loadSavedLocation() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedLatitude = prefs.getDouble('car_latitude');
      _savedLongitude = prefs.getDouble('car_longitude');
    });
  }

  Future<void> _saveCurrentLocation() async {
    setState(() {
      _isLoading = true;
      _statusMessage = null;
    });

    try {
      // Check permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() {
            _statusMessage = 'Location permissions are denied';
            _isLoading = false;
          });
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() {
          _statusMessage = 'Location permissions are permanently denied';
          _isLoading = false;
        });
        return;
      }

      // Get current position
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Save to local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble('car_latitude', position.latitude);
      await prefs.setDouble('car_longitude', position.longitude);

      setState(() {
        _savedLatitude = position.latitude;
        _savedLongitude = position.longitude;
        _statusMessage = 'Location saved! (${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)})';
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _statusMessage = 'Error getting location: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _openMapToLocation() async {
    if (_savedLatitude == null || _savedLongitude == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No location saved yet')),
      );
      return;
    }

    final googleMapsUrl = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${_savedLatitude},${_savedLongitude}',
    );

    try {
      if (await canLaunchUrl(googleMapsUrl)) {
        await launchUrl(
          googleMapsUrl,
          mode: LaunchMode.externalApplication,
        );
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not open Google Maps')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error opening map: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find My Car'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.location_on, size: 80, color: Colors.blue),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _saveCurrentLocation,
                icon: const Icon(Icons.location_searching),
                label: const Text('Save Current Location'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _savedLatitude == null ? null : _openMapToLocation,
                icon: const Icon(Icons.map),
                label: const Text('Open Google Maps'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              if (_statusMessage != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(_statusMessage!),
                ),
              if (_savedLatitude != null && _savedLongitude != null) ...[
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Saved Car Location:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Latitude: ${_savedLatitude?.toStringAsFixed(6)}',
                      ),
                      Text(
                        'Longitude: ${_savedLongitude?.toStringAsFixed(6)}',
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

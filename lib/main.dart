import 'dart:async';

import 'package:flutter/material.dart';
import 'package:wemap_sdk_flutter/wemap_sdk_flutter.dart';

void main() {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: HomePage()));
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.greenAccent,
      child: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const MapContainer(title: "Wemap Sample")));
          },
          child: const Text("Go Map"),
        ),
      ),
    );
  }
}

class MapContainer extends StatefulWidget {
  final String title;

  const MapContainer({super.key, required this.title});

  @override
  State<MapContainer> createState() => _MapContainerState();
}

class _MapContainerState extends State<MapContainer> {
  StreamSubscription<Coordinate>? _locationSubscription;
  StreamSubscription<Attitude>? _attitudeSubscription;

  void _onMapReady(MapData mapData, MapManager mapManager) {
    // The map is ready: from here on, mapManager drives it.
    _locationSubscription = mapManager.getUserLocationStream().listen((coordinate) {
      debugPrint("user location coordinate ==> $coordinate");
    });
    _attitudeSubscription = mapManager.getUserAttitudeStream().listen((attitude) {
      debugPrint("user orientation ==> ${attitude.headingDegrees}");
    });
  }

  void _onBuildingFocusChanged(Building? building) {
    // debugPrint("on building focus changed");
  }

  void _onActiveLevelChanged(Building building, Level level) {
    // debugPrint("on active level changed");
  }

  @override
  void dispose() {
    _locationSubscription?.cancel();
    _attitudeSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // WemapMap's built-in panels open bottom sheets, which need a Scaffold above the map.
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), centerTitle: true),
      body: SizedBox.expand(
        child: WemapMap(
          options: MapOptions(
            mapID: 30763,
            token: "",
            environment: Environment.prod,
            locationSource: LocationSource.vps,
          ),
          onMapReady: _onMapReady,
          onActiveLevelChanged: _onActiveLevelChanged,
          onBuildingFocusChanged: _onBuildingFocusChanged,
          searchBarEnabled: true,
          userLocationButtonEnabled: true,
          levelsTabEnabled: true,
          filtersTabEnabled: true,
          detailedViewEnabled: true,
          poisListSheetEnabled: true,
          augmentedRealityButtonEnabled: true,
          vpsInProcessScreen: true,
          itineraryWidgetEnabled: true,
          navigationWidgetEnabled: true,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:arcgis_maps/arcgis_maps.dart';
import 'package:permission_handler/permission_handler.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  late ArcGISMapViewController _mapController;

  bool _isChangingScale = false;

  // Zoom Limits
  static const double minScale = 1500; // Maximum Zoom In
  static const double maxScale = 100000; // Maximum Zoom Out

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ArcGIS Map"),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          ArcGISMapView(
            controllerProvider: () {
              _mapController = ArcGISMapView.createController();

              _mapController.arcGISMap = ArcGISMap.withBasemapStyle(
                BasemapStyle.arcGISImageryStandard,
              );


// Zoom limit listener
              _mapController.onViewpointChanged.listen((_) async {

                if (_isChangingScale) return;

                final viewpoint = _mapController.getCurrentViewpoint(
                  ViewpointType.centerAndScale,
                );

                if (viewpoint == null) return;

                final currentScale = viewpoint.targetScale;


                if (currentScale < minScale) {

                  _isChangingScale = true;

                  await _mapController.setViewpointScale(minScale);

                  _isChangingScale = false;

                }
                else if (currentScale > maxScale) {

                  _isChangingScale = true;

                  await _mapController.setViewpointScale(maxScale);

                  _isChangingScale = false;
                }

              });


              _enableLocation();

              return _mapController;

            },
          ),

          // Zoom Buttons
          Positioned(
            right: 15,
            bottom: 80,
            child: Column(
              children: [
                // Zoom In
                FloatingActionButton(
                  heroTag: "zoom_in",
                  mini: true,
                  onPressed: () {
                    final viewpoint = _mapController.getCurrentViewpoint(
                      ViewpointType.centerAndScale,
                    );

                    if (viewpoint != null) {
                      double newScale = viewpoint.targetScale / 2;

                      if (newScale < minScale) {
                        newScale = minScale;
                      }

                      _mapController.setViewpointScale(newScale);
                    }
                  },
                  child: const Icon(Icons.add),
                ),

                const SizedBox(height: 10),

                // Zoom Out
                FloatingActionButton(
                  heroTag: "zoom_out",
                  mini: true,
                  onPressed: () {
                    final viewpoint = _mapController.getCurrentViewpoint(
                      ViewpointType.centerAndScale,
                    );

                    if (viewpoint != null) {
                      double newScale = viewpoint.targetScale * 2;

                      if (newScale > maxScale) {
                        newScale = maxScale;
                      }

                      _mapController.setViewpointScale(newScale);
                    }
                  },
                  child: const Icon(Icons.remove),
                ),
              ],
            ),
          ),

          // Current Location Button
          // Current Location Button
          Positioned(
            right: 15,
            bottom: 20,
            child: FloatingActionButton(
              heroTag: "location",
              child: const Icon(Icons.my_location),
              onPressed: () {

                final location = _mapController.locationDisplay.mapLocation;

                if (location == null) return;

                _mapController.setViewpoint(
                  Viewpoint.fromCenter(
                    location,
                    scale: _mapController
                        .getCurrentViewpoint(ViewpointType.centerAndScale)!
                        .targetScale,// zoom level when going to location
                  ),
                );

              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _enableLocation() async {
    var permission = await Permission.location.request();

    debugPrint("Permission: $permission");

    if (!permission.isGranted) {
      debugPrint("Permission denied");
      return;
    }

    final dataSource = SystemLocationDataSource();

    _mapController.locationDisplay.dataSource = dataSource;

    debugPrint("Starting data source...");
    dataSource.start();

    debugPrint("Starting location display...");
    _mapController.locationDisplay.showLocation = true;
    _mapController.locationDisplay.autoPanMode =
        LocationDisplayAutoPanMode.recenter;

    _mapController.locationDisplay.start();

    debugPrint("Done");
  }
}




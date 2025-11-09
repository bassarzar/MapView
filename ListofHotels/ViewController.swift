import UIKit
import MapKit
import CoreLocation

class ViewController: UIViewController {
    @IBOutlet weak var map: MKMapView!

    let locationManager = CLLocationManager()
    var userLocation: CLLocation?
    var hotel: Hotels!

    override func viewDidLoad() {
        super.viewDidLoad()
        title = hotel.name

        map.delegate = self
        map.showsUserLocation = true
        map.userTrackingMode = .follow

        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        locationManager.requestWhenInUseAuthorization()
        locationManager.startUpdatingLocation()

        let annotation = MKPointAnnotation()
        annotation.coordinate = hotel.coordinate
        annotation.title = hotel.name
        annotation.subtitle = hotel.address
        map.addAnnotation(annotation)
    }

    
    func buildRoute(from userCoordinate: CLLocationCoordinate2D, to destinationCoordinate: CLLocationCoordinate2D) {
        let sourcePlacemark = MKPlacemark(coordinate: userCoordinate)
        let destinationPlacemark = MKPlacemark(coordinate: destinationCoordinate)
        let sourceMapItem = MKMapItem(placemark: sourcePlacemark)
        let destinationMapItem = MKMapItem(placemark: destinationPlacemark)

        let directionRequest = MKDirections.Request()
        directionRequest.source = sourceMapItem
        directionRequest.destination = destinationMapItem
        directionRequest.transportType = .automobile

        let directions = MKDirections(request: directionRequest)
        directions.calculate { response, error in
            guard let response = response else {
                print("Ошибка маршрута: \(error?.localizedDescription ?? "нет данных")")
                return
            }
            let route = response.routes[0]
            self.map.removeOverlays(self.map.overlays)
            self.map.addOverlay(route.polyline, level: .aboveRoads)

            let rect = route.polyline.boundingMapRect
            self.map.setRegion(MKCoordinateRegion(rect), animated: true)
        }
    }
}


extension ViewController: CLLocationManagerDelegate {
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let currentLocation = locations.last else { return }
        userLocation = currentLocation
        locationManager.stopUpdatingLocation()
        buildRoute(from: currentLocation.coordinate, to: hotel.coordinate)
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Ошибка определения местоположения: \(error.localizedDescription)")
    }
}


extension ViewController: MKMapViewDelegate {
    func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
        let renderer = MKPolylineRenderer(overlay: overlay)
        renderer.strokeColor = .systemBlue
        renderer.lineWidth = 4
        return renderer
    }
}

import CoreLocation
import Foundation

final class LocationViewModel: NSObject, ObservableObject {
    @Published var authorizationText: String = "Not Determined"
    @Published var locationText: String = "No location fetched yet."
    @Published var errorText: String?

    private let manager = CLLocationManager()

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
        updateAuthorizationText(manager.authorizationStatus)
    }

    func requestAuthorization() {
        manager.requestWhenInUseAuthorization()
    }

    func requestCurrentLocation() {
        guard CLLocationManager.locationServicesEnabled() else {
            errorText = "Location Services are disabled on this device."
            return
        }

        errorText = nil
        manager.requestLocation()
    }

    private func updateAuthorizationText(_ status: CLAuthorizationStatus) {
        switch status {
        case .notDetermined:
            authorizationText = "Not Determined"
        case .restricted:
            authorizationText = "Restricted"
        case .denied:
            authorizationText = "Denied"
        case .authorizedAlways:
            authorizationText = "Authorized Always"
        case .authorizedWhenInUse:
            authorizationText = "Authorized When In Use"
        @unknown default:
            authorizationText = "Unknown"
        }
    }
}

extension LocationViewModel: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        updateAuthorizationText(manager.authorizationStatus)
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let latest = locations.last else { return }
        locationText = String(
            format: "Latitude: %.5f\nLongitude: %.5f",
            latest.coordinate.latitude,
            latest.coordinate.longitude
        )
        errorText = nil
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        errorText = error.localizedDescription
    }
}

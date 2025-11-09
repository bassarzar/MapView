import UIKit
import MapKit

class DetailViewController: UIViewController {
    @IBOutlet weak var hotelImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var addressLabel: UILabel!
    @IBOutlet weak var goto: MKMapView!

    var hotel: Hotels!

    override func viewDidLoad() {
        super.viewDidLoad()
        title = hotel.name

        hotelImageView.image = UIImage(named: hotel.imageName)
        nameLabel.text = hotel.name
        addressLabel.text = hotel.address
        hotelImageView.layer.cornerRadius = 11
        hotelImageView.clipsToBounds = true
        hotelImageView.contentMode = .scaleAspectFill

        let region = MKCoordinateRegion(center: hotel.coordinate, latitudinalMeters: 1000, longitudinalMeters: 1000)
        goto.setRegion(region, animated: false)

        let annotation = MKPointAnnotation()
        annotation.coordinate = hotel.coordinate
        annotation.title = hotel.name
        goto.addAnnotation(annotation)
    }

    @IBAction func showOnMap(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let mapVC = storyboard.instantiateViewController(withIdentifier: "MapViewController") as? ViewController {
            mapVC.hotel = hotel
            navigationController?.pushViewController(mapVC, animated: true)
        }
    }
}

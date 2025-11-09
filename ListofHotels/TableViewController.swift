import UIKit
import CoreLocation

class TableViewController: UITableViewController {

    var hotels: [Hotels] = [
        Hotels(
            name: "Nobu Hotel Palo Alto",
            address: "180 Hamilton Ave, Palo Alto, CA 94301",
            rating: 4.7,
            imageName: "nobu",
            coordinate: CLLocationCoordinate2D(latitude: 37.4445, longitude: -122.1616)
        ),
        Hotels(
            name: "Treehouse Hotel Silicon Valley",
            address: "4261 El Camino Real, Palo Alto, CA 94306",
            rating: 4.6,
            imageName: "treehouse",
            coordinate: CLLocationCoordinate2D(latitude: 37.4195, longitude: -122.1385)
        ),
        Hotels(
            name: "The Ritz-Carlton, Half Moon Bay",
            address: "1 Miramontes Point Rd, Half Moon Bay, CA 94019",
            rating: 4.8,
            imageName: "ritzcarlton",
            coordinate: CLLocationCoordinate2D(latitude: 37.4369, longitude: -122.4430)
        ),
        Hotels(
            name: "The Ameswell",
            address: "800 Moffett Blvd, Mountain View, CA 94043",
            rating: 4.7,
            imageName: "ameswell",
            coordinate: CLLocationCoordinate2D(latitude: 37.4006, longitude: -122.0679)
        ),
        Hotels(
            name: "Enchante Boutique Hotel",
            address: "1 Main St, Los Altos, CA 94022",
            rating: 4.6,
            imageName: "enchante",
            coordinate: CLLocationCoordinate2D(latitude: 37.3795, longitude: -122.1160)
        )
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Hotels"
    }

    override func numberOfSections(in tableView: UITableView) -> Int { 1 }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        hotels.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "HotelCell", for: indexPath) as? HotelTableViewCell else {
            fatalError("Could not dequeue HotelCell")
        }
        let hotel = hotels[indexPath.row]
        cell.hotelNameLabel.text = hotel.name
        cell.hotelRatingLabel.text = "\(hotel.rating) ★"
        cell.hotelImageView.image = UIImage(named: hotel.imageName)
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedHotel = hotels[indexPath.row]
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let detailVC = storyboard.instantiateViewController(withIdentifier: "DetailViewController") as? DetailViewController {
            detailVC.hotel = selectedHotel
            navigationController?.pushViewController(detailVC, animated: true)
        }
    }

    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat { 155 }
}

import UIKit

class HotelTableViewCell: UITableViewCell {
    @IBOutlet weak var hotelImageView: UIImageView!
    @IBOutlet weak var hotelNameLabel: UILabel!
    @IBOutlet weak var hotelRatingLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        hotelImageView.layer.cornerRadius = 11
        hotelImageView.clipsToBounds = true
        hotelImageView.contentMode = .scaleAspectFill
    }
}

class UpdateMbooniWards < ActiveRecord::Migration[7.0]
  def change
    constituency_id = Constituency.find_by(name: "Mbooni")&.id
    county_id = County.find_by(name: "Makueni")&.id
    
    
    
    # Create new wards
    wards_to_create = [
      { name: "Kiteta/kisau", constituency_id: constituency_id, county_id: county_id },
      { name: "Waia/kako", constituency_id: constituency_id, county_id: county_id },
      { name: "Kalawa", constituency_id: constituency_id, county_id: county_id },
      { name: "Magumu", constituency_id: constituency_id, county_id: county_id }
    ]
    
    Ward.create(wards_to_create)

    ward_name_updates = {
      "Kasikeu" => "Tulimani",
      "Kiima kiu/kalanzoni" => "Mbooni",
      "Mukaa" => "Kithungu/kitundu",
      # Add more mappings as needed
    }
        
    # Iterate over the hash and update each ward's name
    ward_name_updates.each do |old_name, new_name|
    Ward.where(name: old_name, constituency_id: constituency_id, county_id: county_id).update_all(name: new_name)
    end
  end
end

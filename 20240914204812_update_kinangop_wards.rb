class UpdateKinangopWards < ActiveRecord::Migration[7.0]
  def change
    constituency_id = Constituency.find_by(name: "Kinangop")&.id
    county_id = County.find_by(name: "Nyandarua")&.id
    
    
    # Create new wards
    wards_to_create = [
      { name: "Njabini/Kiniru", constituency_id: constituency_id, county_id: county_id },
      { name: "Nyakio", constituency_id: constituency_id, county_id: county_id },
      { name: "Githabai", constituency_id: constituency_id, county_id: county_id },
      { name: "Magumu", constituency_id: constituency_id, county_id: county_id }
    ]
    
    Ward.create(wards_to_create)

    ward_name_updates = {
      "Geta" => "Engineer",
      "Githioro" => "Gathara",
      "Kipipiri" => "North kinangop",
      "Wanjohi" => "Murungaru",
      # Add more mappings as needed
    }
        
    # Iterate over the hash and update each ward's name
    ward_name_updates.each do |old_name, new_name|
    Ward.where(name: old_name, constituency_id: constituency_id, county_id: county_id).update_all(name: new_name)
    end
  end
end

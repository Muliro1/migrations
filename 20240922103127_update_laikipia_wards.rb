class UpdateLaikipiaWards < ActiveRecord::Migration[7.0]
  def change
    county_id = County.find_by(name: "Laikipia")&.id
    constituency_id_1 = Constituency.find_by(name: "Laikipia west")&.id
    constituency_id_2 = Constituency.find_by(name: "Laikipia east")&.id
    constituency_id_3 = Constituency.find_by(name: "Laikipia north")&.id
    
    # A hash mapping of old ward names to new ward names
    ward_name_updates_1 = {
      "Nanyuki" => "Ol-moran",
      "Ngobit" => "Rumuruti township",
      "Thingithu" => "Githiga",
      "Tigithi" => "Marmanet",
      "Umande" => "Igwamiti",    # Add more mappings as needed
    }   

    ward_name_updates_2 = {
      "Mugogodo east" => "Ngobit",
      "Mugogodo west" => "Tigithi",
      "Sosian" => "Nanyuki",
      "Segera" => "Thingithu",   # Add more mappings as needed
    } 

    ward_name_updates_3 = {
      "Elburgon" => "Sosian",
      "Mariashoni" => "Segera",
      "Molo" => "Mugogodo east",
      "Turi" => "Mugogodo west"     # Add more mappings as needed
    } 

    # Iterate over the hash and update each ward's name
    ward_name_updates_1.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_1, county_id: county_id).update_all(name: new_name)
    end

    ward_name_updates_2.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_2, county_id: county_id).update_all(name: new_name)
    end

    ward_name_updates_3.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_3, county_id: county_id).update_all(name: new_name)
    end


    Ward.create(name: "Salama", constituency_id: constituency_id_1, county_id: county_id)
    Ward.create(name: "Umande", constituency_id: constituency_id_1, county_id: county_id)
  end
end

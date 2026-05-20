class UpdateElgeyoMarakwetWards < ActiveRecord::Migration[7.0]
  def change
    county_id = County.find_by(name: "Elgeyo marakwet")&.id
    constituency_id_1 = Constituency.find_by(name: "Marakwet east")&.id
    constituency_id_2 = Constituency.find_by(name: "Marakwet west")&.id
    constituency_id_3 = Constituency.find_by(name: "Keiyo north")&.id
    constituency_id_4 = Constituency.find_by(name: "Keiyo south")&.id
    
    # A hash mapping of old ward names to new ward names
    ward_name_updates_1 = {
      "Arror" => "Kapyego",
      "Cherang'any/chebororwa" => "sambirir",
      "Kapsowar" => "Endo",
      "Lelan" => "Embobut/embulot",     # Add more mappings as needed
    }   

    ward_name_updates_2 = {
      "Emsoo" => "Lelan",
      "Kamariny" => "Sengwer",
      "Kapchemutwa" => "Cherang'any/chebororwa",
      "Tambach" => "Moiben/kuserwo",     # Add more mappings as needed
    } 

    ward_name_updates_3 = {
      "Chepkorio" => "Emsoo",
      "Kabiemit" => "Kamariny",
      "Kaptarakwa" => "Kapchemutwa",
      "Metkei" => "Tambach",     # Add more mappings as needed
    } 

    ward_name_updates_4 = {
      "Chemilil/chemase" => "Kaptarakwa",
      "Kapsimotwo" => "Chepkorio",
      "Songhor/soba" => "soy north",
      "Tindiret" => "Soy south",     # Add more mappings as needed
    } 

    # Iterate over the hash and update each ward's name
    ward_name_updates_1.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_1, county_id: county_id)&.update_all(name: new_name)
    end

    ward_name_updates_2.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_2, county_id: county_id)&.update_all(name: new_name)
    end

    ward_name_updates_3.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_3, county_id: county_id)&.update_all(name: new_name)
    end

    ward_name_updates_4.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_4, county_id: county_id)&.update_all(name: new_name)
    end

    Ward.create(name: "Kapsowar", constituency_id: constituency_id_2, county_id: county_id)
    Ward.create(name: "Arror", constituency_id: constituency_id_2, county_id: county_id)
  end
end

class UpdateBaringoWards < ActiveRecord::Migration[7.0]
  def change
    county_id = County.find_by(name: "Baringo")&.id
    constituency_id_1 = Constituency.find_by(name: "Tiaty")&.id
    constituency_id_2 = Constituency.find_by(name: "Baringo  north")&.id
    constituency_id_3 = Constituency.find_by(name: "Baringo central")&.id
    constituency_id_4 = Constituency.find_by(name: "Baringo south")&.id
    constituency_id_5 = Constituency.find_by(name: "Mogotio")&.id
    constituency_id_6 = Constituency.find_by(name: "Eldama ravine")&.id
    
    # A hash mapping of old ward names to new ward names
    ward_name_updates_1 = {
      "Bartabwa" => "Tirioko",
      "Barwesa" => "Kolowa",
      "Kabartonjo" => "Ribkwo",
      "Saimo/kipsaraman" => "Silale",
      "saimo/soi" => "Loiyamorock",    # Add more mappings as needed
    }   

    ward_name_updates_2 = {
      "Ewalele/chapchap" => "Barwessa",
      "Kabarnet" => "Kabartonjo",
      "Kapropita" => "Saimo/kipsaraman",
      "Sacho" => "Saimo/soi",
      "Tenges" => "Bartabwa"   # Add more mappings as needed
    } 

    ward_name_updates_3 = {
      "Ilchamus" => "Kabarnet",
      "Makutani" => "sacho",
      "Marigat" => "Tenges",
      "Mochongoi" => "Ewalel/chapchap"     # Add more mappings as needed
    } 

    ward_name_updates_4 = {
      "Emining" => "Marigat",
      "Kisanana" => "Ilchamus",
      "Magotio" => "Mochongoi",      # Add more mappings as needed
    } 

    ward_name_updates_5 = {
      "Koibatek" => "Mogotio",
      "Lembus" => "Emining",
      "Lembus kwen" => "Kasanana",      # Add more mappings as needed
    } 

    ward_name_updates_6 = {
      "Githiga" => "Lembus",
      "Igwamiti" => "Lembus kwen",
      "Marmanet" => "Ravine",
      "Ol-moran" => "Mumberes/maji mazuri",
      "Rumuruti township" => "Lembus/perkerra",
      "Salama" => "Koibatek"      # Add more mappings as needed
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

    ward_name_updates_4.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_4, county_id: county_id).update_all(name: new_name)
    end

    ward_name_updates_5.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_5, county_id: county_id).update_all(name: new_name)
    end

    ward_name_updates_6.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_6, county_id: county_id).update_all(name: new_name)
    end

    Ward.create(name: "Tangulbei/Korossi", constituency_id: constituency_id_1, county_id: county_id)
    Ward.create(name: "Churo/amaya", constituency_id: constituency_id_1, county_id: county_id)
    Ward.create(name: "Kapropita", constituency_id: constituency_id_3, county_id: county_id)
    Ward.create(name: "Mukutani", constituency_id: constituency_id_4, county_id: county_id)

  end
end

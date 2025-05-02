def get_puzzle_image_address(puzzle_name, puzzle_image_name)
    return "/images/#{puzzle_name}/#{puzzle_image_name}"
end

def add_characters(puzzle, puzzle_image)
    require 'fastimage'
    require 'json'

    data = nil
    characters = Dir.entries(".").filter { |file| File.file?("./#{file}")}

    puzzle_id = Puzzle.find_by(image: "/images/#{puzzle}/#{puzzle_image}").id

    if (characters.include?("data.json"))
        data = JSON.parse(File.read("./data.json"))
    end

    characters.each do |character|
        if (FastImage.type(character) != nil)
            character_name = File.basename(character, File.extname(character))
            location = data.dig(character_name, "position")
            p Character.create(name: character_name, puzzle_id: puzzle_id, image: "/images/#{puzzle}/characters/#{character}")
            p Location.create(x: location["x"], y: location["y"], character_id: Character.find_by(name: character_name).id)
        end
    end
end

namespace "db" do 
    task populate_with_images: :environment do
        PREFIX = "/public/images"
        folders = Dir.entries ".#{PREFIX}"
        puzzles = folders.filter { |dir| !dir.start_with?(".")}
        puzzles.each do |puzzle|
            FileUtils.cd(".#{PREFIX}/#{puzzle}")
            folders = Dir.entries "."
            files = folders.filter { |dir| !dir.start_with?(".") }
            puzzle_images = files.filter { |dir| File.file?("./#{dir}")}
            puzzle_image = puzzle_images[0]
            character_dirs =  files.filter { |file| file == "characters" }
            characters_dir = character_dirs[0]

            if (puzzle_image)
                p Puzzle.create!(image: get_puzzle_image_address(puzzle, puzzle_image))
            end

            if (characters_dir)
                FileUtils.cd(characters_dir)
                add_characters(puzzle, puzzle_image)
                FileUtils.cd("..")
            end

            FileUtils.cd("../../..")
        end
        
    end
end
--- STEAMODDED HEADER
--- MOD_NAME: Of The Devil Cards
--- MOD_ID: otdCards
--- MOD_AUTHOR: [aNyoomie]
--- MOD_DESCRIPTION: --- Of The Devil Card Skins for the Heart suit --- Of The Devil by Nth Circle
--- PREFIX: otdCard
--- BADGE_COLOUR: DC4742
--- VERSION: 1.0

----------------------------------------------
------------MOD CODE -------------------------

SMODS.Atlas { -- modicon
  key = 'modicon',
  path = 'otdicon.png',
  px = 32,
  py = 32
}

-- Deck Skin
local atlas_key = 'otdCard' -- Format: PREFIX_KEY
local atlas_path = 'CustomCards.png' -- Filename for the image in the asset folder
local atlas_path_hc = 'CustomCardsHC.png' -- Filename for the high-contrast version of the texture, if existing

local suits = {'hearts'} -- Which suits to replace
local description = "Of The Devil"

SMODS.Atlas{  
  key = atlas_key..'_lc',
  px = 71,
  py = 95,
  path = atlas_path,
  prefix_config = {key = false}
}

SMODS.Atlas{  
    key = atlas_key..'_hc',
    px = 71,
    py = 95,
    path = atlas_path_hc,
    prefix_config = {key = false}
}

for _, suit in ipairs(suits) do
  SMODS.DeckSkin{
    key = suit.."_skin",
    suit = suit:gsub("^%l", string.upper),
    ranks = {'Ace', 'King', 'Queen', 'Jack', '10', '9', '8', '7', '6', '5', '4', '3', '2'},
    display_ranks = {"10", "Jack", "Queen", "King", "Ace"},
    lc_atlas = atlas_key..'_lc',
    hc_atlas = (atlas_path_hc and atlas_key..'_hc') or atlas_key..'_lc',
    loc_txt = {
      ['en-us'] = description
    },
    posStyle = 'deck',
  }
end
----------------------------------------------
------------MOD CODE END----------------------
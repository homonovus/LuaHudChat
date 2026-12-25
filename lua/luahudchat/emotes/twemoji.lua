--do return end

local TWEMOJI_VERSION = "17.0.3"
local FORMAT_URL = "https://cdn.jsdelivr.net/gh/jdecked/twemoji@" .. TWEMOJI_VERSION .. "/assets/72x72/%s.png"

local EMOJIS = {}

local function processEmojis()
	for name, data in next, EMOJIS do
		local path = table.Copy(data.codepoints)
		for i, c in ipairs(path) do
			path[i] = string.format("%x", c)
		end
		path = table.concat(path, "-")

		local char = utf8.char(unpack(data.codepoints))

		local emote = {
			texture = string.format(FORMAT_URL, path),
			category = "Emoji",
			char = char,
		}
		if #data.names > 0 then
			emote.aliases = data.names
		end

		LuaHudChat.Emotes.AddEmote(name, emote)
	end
end

-- this sucks and will become irrelevant when discord finally releases phoenix
--[[
(()=>{
    function toCodePoint(unicodeSurrogates, sep) {
        var
          r = [],
          c = 0,
          p = 0,
          i = 0;
        while (i < unicodeSurrogates.length) {
          c = unicodeSurrogates.charCodeAt(i++);
          if (p) {
            r.push((0x10000 + ((p - 0xD800) << 10) + (c - 0xDC00)).toString(16));
            p = 0;
          } else if (0xD800 <= c && c <= 0xDBFF) {
            p = c;
          } else {
            r.push(c.toString(16));
          }
        }
        return r.join(sep || '-');
      }

    const {emojis} = spacepack.findByCode("face_holding_back_tears", "surrogates")[0].exports;

    let out = "local EMOJIS = {\n"

    for (const e of emojis) {
        let parts = toCodePoint(e.surrogates).split("-");
        if (parts.length === 0) continue;

        if (parts.includes("fe0f") && !parts.includes("200d")) {
            parts = parts.filter(part => part != "fe0f");
        }

        const numberedParts = parts.map(p => parseInt(p, 16));

        out += `  ["${e.names[0]}"] = {\n    names = {${e.names.slice(1).map(x=>`"${x}"`).join(", ")}},\n    codepoints={${numberedParts.join(", ")}},\n  },\n`;
    }
    out += "}";
    copy(out);
})();
--]]
EMOJIS = {
	["grinning"] = {
		names = {"grinning_face"},
		codepoints = {128512},
	},
	["smiley"] = {
		names = {},
		codepoints = {128515},
	},
	["smile"] = {
		names = {},
		codepoints = {128516},
	},
	["grin"] = {
		names = {},
		codepoints = {128513},
	},
	["laughing"] = {
		names = {"satisfied"},
		codepoints = {128518},
	},
	["face_holding_back_tears"] = {
		names = {},
		codepoints = {129401},
	},
	["sweat_smile"] = {
		names = {},
		codepoints = {128517},
	},
	["joy"] = {
		names = {},
		codepoints = {128514},
	},
	["rofl"] = {
		names = {"rolling_on_the_floor_laughing"},
		codepoints = {129315},
	},
	["smiling_face_with_tear"] = {
		names = {},
		codepoints = {129394},
	},
	["relaxed"] = {
		names = {"smiling_face"},
		codepoints = {9786},
	},
	["blush"] = {
		names = {},
		codepoints = {128522},
	},
	["innocent"] = {
		names = {},
		codepoints = {128519},
	},
	["slight_smile"] = {
		names = {"slightly_smiling_face"},
		codepoints = {128578},
	},
	["upside_down"] = {
		names = {"upside_down_face"},
		codepoints = {128579},
	},
	["wink"] = {
		names = {"winking_face"},
		codepoints = {128521},
	},
	["relieved"] = {
		names = {"relieved_face"},
		codepoints = {128524},
	},
	["heart_eyes"] = {
		names = {},
		codepoints = {128525},
	},
	["smiling_face_with_3_hearts"] = {
		names = {},
		codepoints = {129392},
	},
	["kissing_heart"] = {
		names = {},
		codepoints = {128536},
	},
	["kissing"] = {
		names = {"kissing_face"},
		codepoints = {128535},
	},
	["kissing_smiling_eyes"] = {
		names = {},
		codepoints = {128537},
	},
	["kissing_closed_eyes"] = {
		names = {},
		codepoints = {128538},
	},
	["yum"] = {
		names = {},
		codepoints = {128523},
	},
	["stuck_out_tongue"] = {
		names = {},
		codepoints = {128539},
	},
	["stuck_out_tongue_closed_eyes"] = {
		names = {},
		codepoints = {128541},
	},
	["stuck_out_tongue_winking_eye"] = {
		names = {},
		codepoints = {128540},
	},
	["zany_face"] = {
		names = {},
		codepoints = {129322},
	},
	["face_with_raised_eyebrow"] = {
		names = {},
		codepoints = {129320},
	},
	["face_with_monocle"] = {
		names = {},
		codepoints = {129488},
	},
	["nerd"] = {
		names = {"nerd_face"},
		codepoints = {129299},
	},
	["sunglasses"] = {
		names = {},
		codepoints = {128526},
	},
	["disguised_face"] = {
		names = {},
		codepoints = {129400},
	},
	["star_struck"] = {
		names = {},
		codepoints = {129321},
	},
	["partying_face"] = {
		names = {},
		codepoints = {129395},
	},
	["head_shaking_vertically"] = {
		names = {},
		codepoints = {128578, 8205, 8597, 65039},
	},
	["smirk"] = {
		names = {"smirking_face"},
		codepoints = {128527},
	},
	["unamused"] = {
		names = {"unamused_face"},
		codepoints = {128530},
	},
	["head_shaking_horizontally"] = {
		names = {},
		codepoints = {128578, 8205, 8596, 65039},
	},
	["disappointed"] = {
		names = {},
		codepoints = {128542},
	},
	["pensive"] = {
		names = {"pensive_face"},
		codepoints = {128532},
	},
	["worried"] = {
		names = {"worried_face"},
		codepoints = {128543},
	},
	["confused"] = {
		names = {"confused_face"},
		codepoints = {128533},
	},
	["slight_frown"] = {
		names = {"slightly_frowning_face"},
		codepoints = {128577},
	},
	["frowning2"] = {
		names = {"white_frowning_face", "frowning_face"},
		codepoints = {9785},
	},
	["persevere"] = {
		names = {},
		codepoints = {128547},
	},
	["confounded"] = {
		names = {},
		codepoints = {128534},
	},
	["tired_face"] = {
		names = {},
		codepoints = {128555},
	},
	["weary"] = {
		names = {"weary_face"},
		codepoints = {128553},
	},
	["pleading_face"] = {
		names = {},
		codepoints = {129402},
	},
	["cry"] = {
		names = {"crying_face"},
		codepoints = {128546},
	},
	["sob"] = {
		names = {},
		codepoints = {128557},
	},
	["triumph"] = {
		names = {},
		codepoints = {128548},
	},
	["angry"] = {
		names = {"angry_face"},
		codepoints = {128544},
	},
	["rage"] = {
		names = {"pouting_face"},
		codepoints = {128545},
	},
	["face_with_symbols_over_mouth"] = {
		names = {},
		codepoints = {129324},
	},
	["exploding_head"] = {
		names = {},
		codepoints = {129327},
	},
	["flushed"] = {
		names = {"flushed_face"},
		codepoints = {128563},
	},
	["hot_face"] = {
		names = {},
		codepoints = {129397},
	},
	["cold_face"] = {
		names = {},
		codepoints = {129398},
	},
	["face_in_clouds"] = {
		names = {},
		codepoints = {128566, 8205, 127787, 65039},
	},
	["scream"] = {
		names = {},
		codepoints = {128561},
	},
	["fearful"] = {
		names = {"fearful_face"},
		codepoints = {128552},
	},
	["cold_sweat"] = {
		names = {},
		codepoints = {128560},
	},
	["disappointed_relieved"] = {
		names = {},
		codepoints = {128549},
	},
	["sweat"] = {
		names = {},
		codepoints = {128531},
	},
	["hugging"] = {
		names = {"hugging_face"},
		codepoints = {129303},
	},
	["thinking"] = {
		names = {"thinking_face"},
		codepoints = {129300},
	},
	["face_with_peeking_eye"] = {
		names = {},
		codepoints = {129763},
	},
	["face_with_hand_over_mouth"] = {
		names = {},
		codepoints = {129325},
	},
	["face_with_open_eyes_and_hand_over_mouth"] = {
		names = {},
		codepoints = {129762},
	},
	["saluting_face"] = {
		names = {},
		codepoints = {129761},
	},
	["shushing_face"] = {
		names = {},
		codepoints = {129323},
	},
	["melting_face"] = {
		names = {},
		codepoints = {129760},
	},
	["lying_face"] = {
		names = {"liar"},
		codepoints = {129317},
	},
	["no_mouth"] = {
		names = {},
		codepoints = {128566},
	},
	["dotted_line_face"] = {
		names = {},
		codepoints = {129765},
	},
	["neutral_face"] = {
		names = {},
		codepoints = {128528},
	},
	["face_with_diagonal_mouth"] = {
		names = {},
		codepoints = {129764},
	},
	["expressionless"] = {
		names = {},
		codepoints = {128529},
	},
	["shaking_face"] = {
		names = {},
		codepoints = {129768},
	},
	["grimacing"] = {
		names = {},
		codepoints = {128556},
	},
	["rolling_eyes"] = {
		names = {"face_with_rolling_eyes"},
		codepoints = {128580},
	},
	["hushed"] = {
		names = {"hushed_face"},
		codepoints = {128559},
	},
	["frowning"] = {
		names = {},
		codepoints = {128550},
	},
	["anguished"] = {
		names = {},
		codepoints = {128551},
	},
	["open_mouth"] = {
		names = {},
		codepoints = {128558},
	},
	["astonished"] = {
		names = {},
		codepoints = {128562},
	},
	["yawning_face"] = {
		names = {},
		codepoints = {129393},
	},
	["face_with_bags_under_eyes"] = {
		names = {},
		codepoints = {129769},
	},
	["distorted_face"] = {
		names = {},
		codepoints = {129770},
	},
	["sleeping"] = {
		names = {"sleeping_face"},
		codepoints = {128564},
	},
	["drooling_face"] = {
		names = {"drool"},
		codepoints = {129316},
	},
	["sleepy"] = {
		names = {"sleepy_face"},
		codepoints = {128554},
	},
	["face_exhaling"] = {
		names = {},
		codepoints = {128558, 8205, 128168},
	},
	["dizzy_face"] = {
		names = {},
		codepoints = {128565},
	},
	["face_with_spiral_eyes"] = {
		names = {},
		codepoints = {128565, 8205, 128171},
	},
	["zipper_mouth"] = {
		names = {"zipper_mouth_face"},
		codepoints = {129296},
	},
	["woozy_face"] = {
		names = {},
		codepoints = {129396},
	},
	["nauseated_face"] = {
		names = {"sick"},
		codepoints = {129314},
	},
	["face_vomiting"] = {
		names = {},
		codepoints = {129326},
	},
	["sneezing_face"] = {
		names = {"sneeze"},
		codepoints = {129319},
	},
	["mask"] = {
		names = {},
		codepoints = {128567},
	},
	["thermometer_face"] = {
		names = {"face_with_thermometer"},
		codepoints = {129298},
	},
	["head_bandage"] = {
		names = {"face_with_head_bandage"},
		codepoints = {129301},
	},
	["money_mouth"] = {
		names = {"money_mouth_face"},
		codepoints = {129297},
	},
	["cowboy"] = {
		names = {"face_with_cowboy_hat"},
		codepoints = {129312},
	},
	["smiling_imp"] = {
		names = {},
		codepoints = {128520},
	},
	["imp"] = {
		names = {},
		codepoints = {128127},
	},
	["japanese_ogre"] = {
		names = {"ogre"},
		codepoints = {128121},
	},
	["japanese_goblin"] = {
		names = {"goblin"},
		codepoints = {128122},
	},
	["clown"] = {
		names = {"clown_face"},
		codepoints = {129313},
	},
	["poop"] = {
		names = {"shit", "hankey", "poo", "pile_of_poo"},
		codepoints = {128169},
	},
	["ghost"] = {
		names = {},
		codepoints = {128123},
	},
	["skull"] = {
		names = {"skeleton"},
		codepoints = {128128},
	},
	["skull_crossbones"] = {
		names = {"skull_and_crossbones"},
		codepoints = {9760},
	},
	["alien"] = {
		names = {},
		codepoints = {128125},
	},
	["space_invader"] = {
		names = {"alien_monster"},
		codepoints = {128126},
	},
	["robot"] = {
		names = {"robot_face"},
		codepoints = {129302},
	},
	["jack_o_lantern"] = {
		names = {},
		codepoints = {127875},
	},
	["smiley_cat"] = {
		names = {"grinning_cat"},
		codepoints = {128570},
	},
	["smile_cat"] = {
		names = {},
		codepoints = {128568},
	},
	["joy_cat"] = {
		names = {},
		codepoints = {128569},
	},
	["heart_eyes_cat"] = {
		names = {},
		codepoints = {128571},
	},
	["smirk_cat"] = {
		names = {},
		codepoints = {128572},
	},
	["kissing_cat"] = {
		names = {},
		codepoints = {128573},
	},
	["scream_cat"] = {
		names = {"weary_cat"},
		codepoints = {128576},
	},
	["crying_cat_face"] = {
		names = {"crying_cat"},
		codepoints = {128575},
	},
	["pouting_cat"] = {
		names = {},
		codepoints = {128574},
	},
	["handshake"] = {
		names = {"shaking_hands"},
		codepoints = {129309},
	},
	["heart_hands"] = {
		names = {},
		codepoints = {129782},
	},
	["palms_up_together"] = {
		names = {},
		codepoints = {129330},
	},
	["open_hands"] = {
		names = {},
		codepoints = {128080},
	},
	["raised_hands"] = {
		names = {"raising_hands"},
		codepoints = {128588},
	},
	["clap"] = {
		names = {},
		codepoints = {128079},
	},
	["thumbsup"] = {
		names = {"+1", "thumbup", "thumbs_up"},
		codepoints = {128077},
	},
	["thumbsdown"] = {
		names = {"-1", "thumbdown", "thumbs_down"},
		codepoints = {128078},
	},
	["punch"] = {
		names = {"oncoming_fist"},
		codepoints = {128074},
	},
	["fist"] = {
		names = {"raised_fist"},
		codepoints = {9994},
	},
	["left_facing_fist"] = {
		names = {"left_fist"},
		codepoints = {129307},
	},
	["right_facing_fist"] = {
		names = {"right_fist"},
		codepoints = {129308},
	},
	["leftwards_pushing_hand"] = {
		names = {},
		codepoints = {129783},
	},
	["rightwards_pushing_hand"] = {
		names = {},
		codepoints = {129784},
	},
	["fingers_crossed"] = {
		names = {"hand_with_index_and_middle_finger_crossed"},
		codepoints = {129310},
	},
	["v"] = {
		names = {"victory_hand"},
		codepoints = {9996},
	},
	["hand_with_index_finger_and_thumb_crossed"] = {
		names = {},
		codepoints = {129776},
	},
	["love_you_gesture"] = {
		names = {},
		codepoints = {129311},
	},
	["metal"] = {
		names = {"sign_of_the_horns"},
		codepoints = {129304},
	},
	["ok_hand"] = {
		names = {},
		codepoints = {128076},
	},
	["pinched_fingers"] = {
		names = {},
		codepoints = {129292},
	},
	["pinching_hand"] = {
		names = {},
		codepoints = {129295},
	},
	["palm_down_hand"] = {
		names = {},
		codepoints = {129779},
	},
	["palm_up_hand"] = {
		names = {},
		codepoints = {129780},
	},
	["point_left"] = {
		names = {},
		codepoints = {128072},
	},
	["point_right"] = {
		names = {},
		codepoints = {128073},
	},
	["point_up_2"] = {
		names = {},
		codepoints = {128070},
	},
	["point_down"] = {
		names = {},
		codepoints = {128071},
	},
	["point_up"] = {
		names = {},
		codepoints = {9757},
	},
	["raised_hand"] = {
		names = {},
		codepoints = {9995},
	},
	["raised_back_of_hand"] = {
		names = {"back_of_hand"},
		codepoints = {129306},
	},
	["hand_splayed"] = {
		names = {"raised_hand_with_fingers_splayed"},
		codepoints = {128400},
	},
	["vulcan"] = {
		names = {"raised_hand_with_part_between_middle_and_ring_fingers", "vulcan_salute"},
		codepoints = {128406},
	},
	["wave"] = {
		names = {"waving_hand"},
		codepoints = {128075},
	},
	["call_me"] = {
		names = {"call_me_hand"},
		codepoints = {129305},
	},
	["leftwards_hand"] = {
		names = {},
		codepoints = {129778},
	},
	["rightwards_hand"] = {
		names = {},
		codepoints = {129777},
	},
	["muscle"] = {
		names = {"flexed_biceps"},
		codepoints = {128170},
	},
	["mechanical_arm"] = {
		names = {},
		codepoints = {129470},
	},
	["middle_finger"] = {
		names = {"reversed_hand_with_middle_finger_extended"},
		codepoints = {128405},
	},
	["writing_hand"] = {
		names = {},
		codepoints = {9997},
	},
	["pray"] = {
		names = {"folded_hands"},
		codepoints = {128591},
	},
	["index_pointing_at_the_viewer"] = {
		names = {},
		codepoints = {129781},
	},
	["foot"] = {
		names = {},
		codepoints = {129462},
	},
	["leg"] = {
		names = {},
		codepoints = {129461},
	},
	["mechanical_leg"] = {
		names = {},
		codepoints = {129471},
	},
	["lipstick"] = {
		names = {},
		codepoints = {128132},
	},
	["kiss"] = {
		names = {"kiss_mark"},
		codepoints = {128139},
	},
	["lips"] = {
		names = {"mouth"},
		codepoints = {128068},
	},
	["biting_lip"] = {
		names = {},
		codepoints = {129766},
	},
	["tooth"] = {
		names = {},
		codepoints = {129463},
	},
	["tongue"] = {
		names = {},
		codepoints = {128069},
	},
	["ear"] = {
		names = {},
		codepoints = {128066},
	},
	["ear_with_hearing_aid"] = {
		names = {},
		codepoints = {129467},
	},
	["nose"] = {
		names = {},
		codepoints = {128067},
	},
	["fingerprint"] = {
		names = {},
		codepoints = {129734},
	},
	["footprints"] = {
		names = {},
		codepoints = {128099},
	},
	["eye"] = {
		names = {},
		codepoints = {128065},
	},
	["eyes"] = {
		names = {},
		codepoints = {128064},
	},
	["anatomical_heart"] = {
		names = {},
		codepoints = {129728},
	},
	["lungs"] = {
		names = {},
		codepoints = {129729},
	},
	["brain"] = {
		names = {},
		codepoints = {129504},
	},
	["speaking_head"] = {
		names = {"speaking_head_in_silhouette"},
		codepoints = {128483},
	},
	["bust_in_silhouette"] = {
		names = {},
		codepoints = {128100},
	},
	["busts_in_silhouette"] = {
		names = {},
		codepoints = {128101},
	},
	["people_hugging"] = {
		names = {},
		codepoints = {129730},
	},
	["baby"] = {
		names = {},
		codepoints = {128118},
	},
	["child"] = {
		names = {},
		codepoints = {129490},
	},
	["girl"] = {
		names = {},
		codepoints = {128103},
	},
	["boy"] = {
		names = {},
		codepoints = {128102},
	},
	["adult"] = {
		names = {"person"},
		codepoints = {129489},
	},
	["woman"] = {
		names = {},
		codepoints = {128105},
	},
	["man"] = {
		names = {},
		codepoints = {128104},
	},
	["person_curly_hair"] = {
		names = {},
		codepoints = {129489, 8205, 129457},
	},
	["woman_curly_haired"] = {
		names = {},
		codepoints = {128105, 8205, 129457},
	},
	["man_curly_haired"] = {
		names = {},
		codepoints = {128104, 8205, 129457},
	},
	["person_red_hair"] = {
		names = {},
		codepoints = {129489, 8205, 129456},
	},
	["woman_red_haired"] = {
		names = {},
		codepoints = {128105, 8205, 129456},
	},
	["man_red_haired"] = {
		names = {"man_red_hair"},
		codepoints = {128104, 8205, 129456},
	},
	["blond_haired_person"] = {
		names = {"person_with_blond_hair"},
		codepoints = {128113},
	},
	["blond_haired_woman"] = {
		names = {},
		codepoints = {128113, 8205, 9792, 65039},
	},
	["blond_haired_man"] = {
		names = {},
		codepoints = {128113, 8205, 9794, 65039},
	},
	["person_white_hair"] = {
		names = {},
		codepoints = {129489, 8205, 129459},
	},
	["woman_white_haired"] = {
		names = {},
		codepoints = {128105, 8205, 129459},
	},
	["man_white_haired"] = {
		names = {},
		codepoints = {128104, 8205, 129459},
	},
	["person_bald"] = {
		names = {},
		codepoints = {129489, 8205, 129458},
	},
	["woman_bald"] = {
		names = {},
		codepoints = {128105, 8205, 129458},
	},
	["man_bald"] = {
		names = {},
		codepoints = {128104, 8205, 129458},
	},
	["bearded_person"] = {
		names = {"person_beard"},
		codepoints = {129492},
	},
	["woman_beard"] = {
		names = {},
		codepoints = {129492, 8205, 9792, 65039},
	},
	["man_beard"] = {
		names = {},
		codepoints = {129492, 8205, 9794, 65039},
	},
	["older_adult"] = {
		names = {"older_person"},
		codepoints = {129491},
	},
	["older_woman"] = {
		names = {"grandma", "old_woman"},
		codepoints = {128117},
	},
	["older_man"] = {
		names = {"old_man"},
		codepoints = {128116},
	},
	["man_with_chinese_cap"] = {
		names = {"man_with_gua_pi_mao"},
		codepoints = {128114},
	},
	["person_wearing_turban"] = {
		names = {"man_with_turban"},
		codepoints = {128115},
	},
	["woman_wearing_turban"] = {
		names = {},
		codepoints = {128115, 8205, 9792, 65039},
	},
	["man_wearing_turban"] = {
		names = {},
		codepoints = {128115, 8205, 9794, 65039},
	},
	["woman_with_headscarf"] = {
		names = {},
		codepoints = {129493},
	},
	["police_officer"] = {
		names = {"cop"},
		codepoints = {128110},
	},
	["woman_police_officer"] = {
		names = {},
		codepoints = {128110, 8205, 9792, 65039},
	},
	["man_police_officer"] = {
		names = {},
		codepoints = {128110, 8205, 9794, 65039},
	},
	["construction_worker"] = {
		names = {},
		codepoints = {128119},
	},
	["woman_construction_worker"] = {
		names = {},
		codepoints = {128119, 8205, 9792, 65039},
	},
	["man_construction_worker"] = {
		names = {},
		codepoints = {128119, 8205, 9794, 65039},
	},
	["guard"] = {
		names = {"guardsman"},
		codepoints = {128130},
	},
	["woman_guard"] = {
		names = {},
		codepoints = {128130, 8205, 9792, 65039},
	},
	["man_guard"] = {
		names = {},
		codepoints = {128130, 8205, 9794, 65039},
	},
	["detective"] = {
		names = {"spy", "sleuth_or_spy"},
		codepoints = {128373},
	},
	["woman_detective"] = {
		names = {},
		codepoints = {128373, 65039, 8205, 9792, 65039},
	},
	["man_detective"] = {
		names = {},
		codepoints = {128373, 65039, 8205, 9794, 65039},
	},
	["health_worker"] = {
		names = {},
		codepoints = {129489, 8205, 9877, 65039},
	},
	["woman_health_worker"] = {
		names = {},
		codepoints = {128105, 8205, 9877, 65039},
	},
	["man_health_worker"] = {
		names = {},
		codepoints = {128104, 8205, 9877, 65039},
	},
	["farmer"] = {
		names = {},
		codepoints = {129489, 8205, 127806},
	},
	["woman_farmer"] = {
		names = {},
		codepoints = {128105, 8205, 127806},
	},
	["man_farmer"] = {
		names = {},
		codepoints = {128104, 8205, 127806},
	},
	["cook"] = {
		names = {},
		codepoints = {129489, 8205, 127859},
	},
	["woman_cook"] = {
		names = {},
		codepoints = {128105, 8205, 127859},
	},
	["man_cook"] = {
		names = {},
		codepoints = {128104, 8205, 127859},
	},
	["student"] = {
		names = {},
		codepoints = {129489, 8205, 127891},
	},
	["woman_student"] = {
		names = {},
		codepoints = {128105, 8205, 127891},
	},
	["man_student"] = {
		names = {},
		codepoints = {128104, 8205, 127891},
	},
	["singer"] = {
		names = {},
		codepoints = {129489, 8205, 127908},
	},
	["woman_singer"] = {
		names = {},
		codepoints = {128105, 8205, 127908},
	},
	["man_singer"] = {
		names = {},
		codepoints = {128104, 8205, 127908},
	},
	["teacher"] = {
		names = {},
		codepoints = {129489, 8205, 127979},
	},
	["woman_teacher"] = {
		names = {},
		codepoints = {128105, 8205, 127979},
	},
	["man_teacher"] = {
		names = {},
		codepoints = {128104, 8205, 127979},
	},
	["factory_worker"] = {
		names = {},
		codepoints = {129489, 8205, 127981},
	},
	["woman_factory_worker"] = {
		names = {},
		codepoints = {128105, 8205, 127981},
	},
	["man_factory_worker"] = {
		names = {},
		codepoints = {128104, 8205, 127981},
	},
	["technologist"] = {
		names = {},
		codepoints = {129489, 8205, 128187},
	},
	["woman_technologist"] = {
		names = {},
		codepoints = {128105, 8205, 128187},
	},
	["man_technologist"] = {
		names = {},
		codepoints = {128104, 8205, 128187},
	},
	["office_worker"] = {
		names = {},
		codepoints = {129489, 8205, 128188},
	},
	["woman_office_worker"] = {
		names = {},
		codepoints = {128105, 8205, 128188},
	},
	["man_office_worker"] = {
		names = {},
		codepoints = {128104, 8205, 128188},
	},
	["mechanic"] = {
		names = {},
		codepoints = {129489, 8205, 128295},
	},
	["woman_mechanic"] = {
		names = {},
		codepoints = {128105, 8205, 128295},
	},
	["man_mechanic"] = {
		names = {},
		codepoints = {128104, 8205, 128295},
	},
	["scientist"] = {
		names = {},
		codepoints = {129489, 8205, 128300},
	},
	["woman_scientist"] = {
		names = {},
		codepoints = {128105, 8205, 128300},
	},
	["man_scientist"] = {
		names = {},
		codepoints = {128104, 8205, 128300},
	},
	["artist"] = {
		names = {},
		codepoints = {129489, 8205, 127912},
	},
	["woman_artist"] = {
		names = {},
		codepoints = {128105, 8205, 127912},
	},
	["man_artist"] = {
		names = {},
		codepoints = {128104, 8205, 127912},
	},
	["firefighter"] = {
		names = {},
		codepoints = {129489, 8205, 128658},
	},
	["woman_firefighter"] = {
		names = {},
		codepoints = {128105, 8205, 128658},
	},
	["man_firefighter"] = {
		names = {},
		codepoints = {128104, 8205, 128658},
	},
	["pilot"] = {
		names = {},
		codepoints = {129489, 8205, 9992, 65039},
	},
	["woman_pilot"] = {
		names = {},
		codepoints = {128105, 8205, 9992, 65039},
	},
	["man_pilot"] = {
		names = {},
		codepoints = {128104, 8205, 9992, 65039},
	},
	["astronaut"] = {
		names = {},
		codepoints = {129489, 8205, 128640},
	},
	["woman_astronaut"] = {
		names = {},
		codepoints = {128105, 8205, 128640},
	},
	["man_astronaut"] = {
		names = {},
		codepoints = {128104, 8205, 128640},
	},
	["judge"] = {
		names = {},
		codepoints = {129489, 8205, 9878, 65039},
	},
	["woman_judge"] = {
		names = {},
		codepoints = {128105, 8205, 9878, 65039},
	},
	["man_judge"] = {
		names = {},
		codepoints = {128104, 8205, 9878, 65039},
	},
	["person_with_veil"] = {
		names = {},
		codepoints = {128112},
	},
	["woman_with_veil"] = {
		names = {"bride_with_veil"},
		codepoints = {128112, 8205, 9792, 65039},
	},
	["man_with_veil"] = {
		names = {},
		codepoints = {128112, 8205, 9794, 65039},
	},
	["person_in_tuxedo"] = {
		names = {},
		codepoints = {129333},
	},
	["woman_in_tuxedo"] = {
		names = {},
		codepoints = {129333, 8205, 9792, 65039},
	},
	["man_in_tuxedo"] = {
		names = {},
		codepoints = {129333, 8205, 9794, 65039},
	},
	["person_with_crown"] = {
		names = {},
		codepoints = {129733},
	},
	["princess"] = {
		names = {},
		codepoints = {128120},
	},
	["prince"] = {
		names = {},
		codepoints = {129332},
	},
	["superhero"] = {
		names = {},
		codepoints = {129464},
	},
	["woman_superhero"] = {
		names = {},
		codepoints = {129464, 8205, 9792, 65039},
	},
	["man_superhero"] = {
		names = {},
		codepoints = {129464, 8205, 9794, 65039},
	},
	["supervillain"] = {
		names = {},
		codepoints = {129465},
	},
	["woman_supervillain"] = {
		names = {},
		codepoints = {129465, 8205, 9792, 65039},
	},
	["man_supervillain"] = {
		names = {},
		codepoints = {129465, 8205, 9794, 65039},
	},
	["ninja"] = {
		names = {},
		codepoints = {129399},
	},
	["mx_claus"] = {
		names = {},
		codepoints = {129489, 8205, 127876},
	},
	["mrs_claus"] = {
		names = {"mother_christmas"},
		codepoints = {129334},
	},
	["santa"] = {
		names = {"santa_claus"},
		codepoints = {127877},
	},
	["mage"] = {
		names = {},
		codepoints = {129497},
	},
	["woman_mage"] = {
		names = {},
		codepoints = {129497, 8205, 9792, 65039},
	},
	["man_mage"] = {
		names = {},
		codepoints = {129497, 8205, 9794, 65039},
	},
	["elf"] = {
		names = {},
		codepoints = {129501},
	},
	["woman_elf"] = {
		names = {},
		codepoints = {129501, 8205, 9792, 65039},
	},
	["man_elf"] = {
		names = {},
		codepoints = {129501, 8205, 9794, 65039},
	},
	["troll"] = {
		names = {},
		codepoints = {129484},
	},
	["vampire"] = {
		names = {},
		codepoints = {129499},
	},
	["woman_vampire"] = {
		names = {},
		codepoints = {129499, 8205, 9792, 65039},
	},
	["man_vampire"] = {
		names = {},
		codepoints = {129499, 8205, 9794, 65039},
	},
	["zombie"] = {
		names = {},
		codepoints = {129503},
	},
	["woman_zombie"] = {
		names = {},
		codepoints = {129503, 8205, 9792, 65039},
	},
	["man_zombie"] = {
		names = {},
		codepoints = {129503, 8205, 9794, 65039},
	},
	["genie"] = {
		names = {},
		codepoints = {129502},
	},
	["woman_genie"] = {
		names = {},
		codepoints = {129502, 8205, 9792, 65039},
	},
	["man_genie"] = {
		names = {},
		codepoints = {129502, 8205, 9794, 65039},
	},
	["merperson"] = {
		names = {},
		codepoints = {129500},
	},
	["mermaid"] = {
		names = {},
		codepoints = {129500, 8205, 9792, 65039},
	},
	["merman"] = {
		names = {},
		codepoints = {129500, 8205, 9794, 65039},
	},
	["fairy"] = {
		names = {},
		codepoints = {129498},
	},
	["woman_fairy"] = {
		names = {},
		codepoints = {129498, 8205, 9792, 65039},
	},
	["man_fairy"] = {
		names = {},
		codepoints = {129498, 8205, 9794, 65039},
	},
	["angel"] = {
		names = {"baby_angel"},
		codepoints = {128124},
	},
	["pregnant_person"] = {
		names = {},
		codepoints = {129732},
	},
	["pregnant_woman"] = {
		names = {"expecting_woman"},
		codepoints = {129328},
	},
	["pregnant_man"] = {
		names = {},
		codepoints = {129731},
	},
	["breast_feeding"] = {
		names = {},
		codepoints = {129329},
	},
	["person_feeding_baby"] = {
		names = {},
		codepoints = {129489, 8205, 127868},
	},
	["woman_feeding_baby"] = {
		names = {},
		codepoints = {128105, 8205, 127868},
	},
	["man_feeding_baby"] = {
		names = {},
		codepoints = {128104, 8205, 127868},
	},
	["person_bowing"] = {
		names = {"bow"},
		codepoints = {128583},
	},
	["woman_bowing"] = {
		names = {},
		codepoints = {128583, 8205, 9792, 65039},
	},
	["man_bowing"] = {
		names = {},
		codepoints = {128583, 8205, 9794, 65039},
	},
	["person_tipping_hand"] = {
		names = {"information_desk_person"},
		codepoints = {128129},
	},
	["woman_tipping_hand"] = {
		names = {},
		codepoints = {128129, 8205, 9792, 65039},
	},
	["man_tipping_hand"] = {
		names = {},
		codepoints = {128129, 8205, 9794, 65039},
	},
	["person_gesturing_no"] = {
		names = {"no_good"},
		codepoints = {128581},
	},
	["woman_gesturing_no"] = {
		names = {},
		codepoints = {128581, 8205, 9792, 65039},
	},
	["man_gesturing_no"] = {
		names = {},
		codepoints = {128581, 8205, 9794, 65039},
	},
	["person_gesturing_ok"] = {
		names = {},
		codepoints = {128582},
	},
	["woman_gesturing_ok"] = {
		names = {},
		codepoints = {128582, 8205, 9792, 65039},
	},
	["man_gesturing_ok"] = {
		names = {},
		codepoints = {128582, 8205, 9794, 65039},
	},
	["person_raising_hand"] = {
		names = {"raising_hand"},
		codepoints = {128587},
	},
	["woman_raising_hand"] = {
		names = {},
		codepoints = {128587, 8205, 9792, 65039},
	},
	["man_raising_hand"] = {
		names = {},
		codepoints = {128587, 8205, 9794, 65039},
	},
	["deaf_person"] = {
		names = {},
		codepoints = {129487},
	},
	["deaf_woman"] = {
		names = {},
		codepoints = {129487, 8205, 9792, 65039},
	},
	["deaf_man"] = {
		names = {},
		codepoints = {129487, 8205, 9794, 65039},
	},
	["person_facepalming"] = {
		names = {"face_palm", "facepalm"},
		codepoints = {129318},
	},
	["woman_facepalming"] = {
		names = {},
		codepoints = {129318, 8205, 9792, 65039},
	},
	["man_facepalming"] = {
		names = {},
		codepoints = {129318, 8205, 9794, 65039},
	},
	["person_shrugging"] = {
		names = {"shrug"},
		codepoints = {129335},
	},
	["woman_shrugging"] = {
		names = {},
		codepoints = {129335, 8205, 9792, 65039},
	},
	["man_shrugging"] = {
		names = {},
		codepoints = {129335, 8205, 9794, 65039},
	},
	["person_pouting"] = {
		names = {"person_with_pouting_face"},
		codepoints = {128590},
	},
	["woman_pouting"] = {
		names = {},
		codepoints = {128590, 8205, 9792, 65039},
	},
	["man_pouting"] = {
		names = {},
		codepoints = {128590, 8205, 9794, 65039},
	},
	["person_frowning"] = {
		names = {},
		codepoints = {128589},
	},
	["woman_frowning"] = {
		names = {},
		codepoints = {128589, 8205, 9792, 65039},
	},
	["man_frowning"] = {
		names = {},
		codepoints = {128589, 8205, 9794, 65039},
	},
	["person_getting_haircut"] = {
		names = {"haircut"},
		codepoints = {128135},
	},
	["woman_getting_haircut"] = {
		names = {},
		codepoints = {128135, 8205, 9792, 65039},
	},
	["man_getting_haircut"] = {
		names = {},
		codepoints = {128135, 8205, 9794, 65039},
	},
	["person_getting_massage"] = {
		names = {"massage"},
		codepoints = {128134},
	},
	["woman_getting_face_massage"] = {
		names = {},
		codepoints = {128134, 8205, 9792, 65039},
	},
	["man_getting_face_massage"] = {
		names = {},
		codepoints = {128134, 8205, 9794, 65039},
	},
	["person_in_steamy_room"] = {
		names = {},
		codepoints = {129494},
	},
	["woman_in_steamy_room"] = {
		names = {},
		codepoints = {129494, 8205, 9792, 65039},
	},
	["man_in_steamy_room"] = {
		names = {},
		codepoints = {129494, 8205, 9794, 65039},
	},
	["nail_care"] = {
		names = {"nail_polish"},
		codepoints = {128133},
	},
	["selfie"] = {
		names = {},
		codepoints = {129331},
	},
	["dancer"] = {
		names = {"woman_dancing"},
		codepoints = {128131},
	},
	["man_dancing"] = {
		names = {"male_dancer"},
		codepoints = {128378},
	},
	["ballet_dancer"] = {
		names = {},
		codepoints = {129489, 8205, 129648},
	},
	["people_with_bunny_ears_partying"] = {
		names = {"dancers"},
		codepoints = {128111},
	},
	["women_with_bunny_ears_partying"] = {
		names = {},
		codepoints = {128111, 8205, 9792, 65039},
	},
	["men_with_bunny_ears_partying"] = {
		names = {},
		codepoints = {128111, 8205, 9794, 65039},
	},
	["levitate"] = {
		names = {"man_in_business_suit_levitating"},
		codepoints = {128372},
	},
	["person_in_manual_wheelchair"] = {
		names = {},
		codepoints = {129489, 8205, 129469},
	},
	["woman_in_manual_wheelchair"] = {
		names = {},
		codepoints = {128105, 8205, 129469},
	},
	["man_in_manual_wheelchair"] = {
		names = {},
		codepoints = {128104, 8205, 129469},
	},
	["person_in_manual_wheelchair_facing_right"] = {
		names = {},
		codepoints = {129489, 8205, 129469, 8205, 10145, 65039},
	},
	["woman_in_manual_wheelchair_facing_right"] = {
		names = {},
		codepoints = {128105, 8205, 129469, 8205, 10145, 65039},
	},
	["man_in_manual_wheelchair_facing_right"] = {
		names = {},
		codepoints = {128104, 8205, 129469, 8205, 10145, 65039},
	},
	["person_in_motorized_wheelchair"] = {
		names = {},
		codepoints = {129489, 8205, 129468},
	},
	["woman_in_motorized_wheelchair"] = {
		names = {},
		codepoints = {128105, 8205, 129468},
	},
	["man_in_motorized_wheelchair"] = {
		names = {},
		codepoints = {128104, 8205, 129468},
	},
	["person_in_motorized_wheelchair_facing_right"] = {
		names = {},
		codepoints = {129489, 8205, 129468, 8205, 10145, 65039},
	},
	["woman_in_motorized_wheelchair_facing_right"] = {
		names = {},
		codepoints = {128105, 8205, 129468, 8205, 10145, 65039},
	},
	["man_in_motorized_wheelchair_facing_right"] = {
		names = {},
		codepoints = {128104, 8205, 129468, 8205, 10145, 65039},
	},
	["person_walking"] = {
		names = {"walking"},
		codepoints = {128694},
	},
	["woman_walking"] = {
		names = {},
		codepoints = {128694, 8205, 9792, 65039},
	},
	["man_walking"] = {
		names = {},
		codepoints = {128694, 8205, 9794, 65039},
	},
	["person_walking_facing_right"] = {
		names = {},
		codepoints = {128694, 8205, 10145, 65039},
	},
	["woman_walking_facing_right"] = {
		names = {},
		codepoints = {128694, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["man_walking_facing_right"] = {
		names = {},
		codepoints = {128694, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["person_with_probing_cane"] = {
		names = {},
		codepoints = {129489, 8205, 129455},
	},
	["woman_with_probing_cane"] = {
		names = {},
		codepoints = {128105, 8205, 129455},
	},
	["man_with_probing_cane"] = {
		names = {},
		codepoints = {128104, 8205, 129455},
	},
	["person_with_white_cane_facing_right"] = {
		names = {},
		codepoints = {129489, 8205, 129455, 8205, 10145, 65039},
	},
	["woman_with_white_cane_facing_right"] = {
		names = {},
		codepoints = {128105, 8205, 129455, 8205, 10145, 65039},
	},
	["man_with_white_cane_facing_right"] = {
		names = {},
		codepoints = {128104, 8205, 129455, 8205, 10145, 65039},
	},
	["person_kneeling"] = {
		names = {},
		codepoints = {129486},
	},
	["woman_kneeling"] = {
		names = {},
		codepoints = {129486, 8205, 9792, 65039},
	},
	["man_kneeling"] = {
		names = {},
		codepoints = {129486, 8205, 9794, 65039},
	},
	["person_kneeling_facing_right"] = {
		names = {},
		codepoints = {129486, 8205, 10145, 65039},
	},
	["woman_kneeling_facing_right"] = {
		names = {},
		codepoints = {129486, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["man_kneeling_facing_right"] = {
		names = {},
		codepoints = {129486, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["person_running"] = {
		names = {"runner"},
		codepoints = {127939},
	},
	["woman_running"] = {
		names = {},
		codepoints = {127939, 8205, 9792, 65039},
	},
	["man_running"] = {
		names = {},
		codepoints = {127939, 8205, 9794, 65039},
	},
	["person_running_facing_right"] = {
		names = {},
		codepoints = {127939, 8205, 10145, 65039},
	},
	["woman_running_facing_right"] = {
		names = {},
		codepoints = {127939, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["man_running_facing_right"] = {
		names = {},
		codepoints = {127939, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["person_standing"] = {
		names = {},
		codepoints = {129485},
	},
	["woman_standing"] = {
		names = {},
		codepoints = {129485, 8205, 9792, 65039},
	},
	["man_standing"] = {
		names = {},
		codepoints = {129485, 8205, 9794, 65039},
	},
	["people_holding_hands"] = {
		names = {},
		codepoints = {129489, 8205, 129309, 8205, 129489},
	},
	["couple"] = {
		names = {},
		codepoints = {128107},
	},
	["two_women_holding_hands"] = {
		names = {},
		codepoints = {128109},
	},
	["two_men_holding_hands"] = {
		names = {},
		codepoints = {128108},
	},
	["couple_with_heart"] = {
		names = {},
		codepoints = {128145},
	},
	["couple_with_heart_woman_man"] = {
		names = {},
		codepoints = {128105, 8205, 10084, 65039, 8205, 128104},
	},
	["couple_ww"] = {
		names = {"couple_with_heart_ww"},
		codepoints = {128105, 8205, 10084, 65039, 8205, 128105},
	},
	["couple_mm"] = {
		names = {"couple_with_heart_mm"},
		codepoints = {128104, 8205, 10084, 65039, 8205, 128104},
	},
	["couplekiss"] = {
		names = {},
		codepoints = {128143},
	},
	["kiss_woman_man"] = {
		names = {},
		codepoints = {128105, 8205, 10084, 65039, 8205, 128139, 8205, 128104},
	},
	["kiss_ww"] = {
		names = {"couplekiss_ww"},
		codepoints = {128105, 8205, 10084, 65039, 8205, 128139, 8205, 128105},
	},
	["kiss_mm"] = {
		names = {"couplekiss_mm", "kiss_man_man"},
		codepoints = {128104, 8205, 10084, 65039, 8205, 128139, 8205, 128104},
	},
	["family_adult_adult_child"] = {
		names = {},
		codepoints = {129489, 8205, 129489, 8205, 129490},
	},
	["family_adult_adult_child_child"] = {
		names = {},
		codepoints = {129489, 8205, 129489, 8205, 129490, 8205, 129490},
	},
	["family_adult_child_child"] = {
		names = {},
		codepoints = {129489, 8205, 129490, 8205, 129490},
	},
	["family_adult_child"] = {
		names = {},
		codepoints = {129489, 8205, 129490},
	},
	["family"] = {
		names = {},
		codepoints = {128106},
	},
	["family_man_woman_boy"] = {
		names = {},
		codepoints = {128104, 8205, 128105, 8205, 128102},
	},
	["family_mwg"] = {
		names = {},
		codepoints = {128104, 8205, 128105, 8205, 128103},
	},
	["family_mwgb"] = {
		names = {},
		codepoints = {128104, 8205, 128105, 8205, 128103, 8205, 128102},
	},
	["family_mwbb"] = {
		names = {},
		codepoints = {128104, 8205, 128105, 8205, 128102, 8205, 128102},
	},
	["family_mwgg"] = {
		names = {},
		codepoints = {128104, 8205, 128105, 8205, 128103, 8205, 128103},
	},
	["family_wwb"] = {
		names = {},
		codepoints = {128105, 8205, 128105, 8205, 128102},
	},
	["family_wwg"] = {
		names = {},
		codepoints = {128105, 8205, 128105, 8205, 128103},
	},
	["family_wwgb"] = {
		names = {},
		codepoints = {128105, 8205, 128105, 8205, 128103, 8205, 128102},
	},
	["family_wwbb"] = {
		names = {},
		codepoints = {128105, 8205, 128105, 8205, 128102, 8205, 128102},
	},
	["family_wwgg"] = {
		names = {},
		codepoints = {128105, 8205, 128105, 8205, 128103, 8205, 128103},
	},
	["family_mmb"] = {
		names = {},
		codepoints = {128104, 8205, 128104, 8205, 128102},
	},
	["family_mmg"] = {
		names = {},
		codepoints = {128104, 8205, 128104, 8205, 128103},
	},
	["family_mmgb"] = {
		names = {},
		codepoints = {128104, 8205, 128104, 8205, 128103, 8205, 128102},
	},
	["family_mmbb"] = {
		names = {},
		codepoints = {128104, 8205, 128104, 8205, 128102, 8205, 128102},
	},
	["family_mmgg"] = {
		names = {},
		codepoints = {128104, 8205, 128104, 8205, 128103, 8205, 128103},
	},
	["family_woman_boy"] = {
		names = {},
		codepoints = {128105, 8205, 128102},
	},
	["family_woman_girl"] = {
		names = {},
		codepoints = {128105, 8205, 128103},
	},
	["family_woman_girl_boy"] = {
		names = {},
		codepoints = {128105, 8205, 128103, 8205, 128102},
	},
	["family_woman_boy_boy"] = {
		names = {},
		codepoints = {128105, 8205, 128102, 8205, 128102},
	},
	["family_woman_girl_girl"] = {
		names = {},
		codepoints = {128105, 8205, 128103, 8205, 128103},
	},
	["family_man_boy"] = {
		names = {},
		codepoints = {128104, 8205, 128102},
	},
	["family_man_girl"] = {
		names = {},
		codepoints = {128104, 8205, 128103},
	},
	["family_man_girl_boy"] = {
		names = {},
		codepoints = {128104, 8205, 128103, 8205, 128102},
	},
	["family_man_boy_boy"] = {
		names = {},
		codepoints = {128104, 8205, 128102, 8205, 128102},
	},
	["family_man_girl_girl"] = {
		names = {},
		codepoints = {128104, 8205, 128103, 8205, 128103},
	},
	["knot"] = {
		names = {},
		codepoints = {129698},
	},
	["yarn"] = {
		names = {},
		codepoints = {129526},
	},
	["thread"] = {
		names = {},
		codepoints = {129525},
	},
	["sewing_needle"] = {
		names = {},
		codepoints = {129697},
	},
	["coat"] = {
		names = {},
		codepoints = {129509},
	},
	["lab_coat"] = {
		names = {},
		codepoints = {129404},
	},
	["safety_vest"] = {
		names = {},
		codepoints = {129466},
	},
	["womans_clothes"] = {
		names = {},
		codepoints = {128090},
	},
	["shirt"] = {
		names = {"t_shirt"},
		codepoints = {128085},
	},
	["jeans"] = {
		names = {},
		codepoints = {128086},
	},
	["briefs"] = {
		names = {},
		codepoints = {129650},
	},
	["shorts"] = {
		names = {},
		codepoints = {129651},
	},
	["necktie"] = {
		names = {},
		codepoints = {128084},
	},
	["dress"] = {
		names = {},
		codepoints = {128087},
	},
	["bikini"] = {
		names = {},
		codepoints = {128089},
	},
	["one_piece_swimsuit"] = {
		names = {},
		codepoints = {129649},
	},
	["kimono"] = {
		names = {},
		codepoints = {128088},
	},
	["sari"] = {
		names = {},
		codepoints = {129403},
	},
	["thong_sandal"] = {
		names = {},
		codepoints = {129652},
	},
	["womans_flat_shoe"] = {
		names = {"flat_shoe"},
		codepoints = {129407},
	},
	["high_heel"] = {
		names = {},
		codepoints = {128096},
	},
	["sandal"] = {
		names = {"womans_sandal"},
		codepoints = {128097},
	},
	["boot"] = {
		names = {"womans_boot"},
		codepoints = {128098},
	},
	["mans_shoe"] = {
		names = {},
		codepoints = {128094},
	},
	["athletic_shoe"] = {
		names = {"running_shoe"},
		codepoints = {128095},
	},
	["hiking_boot"] = {
		names = {},
		codepoints = {129406},
	},
	["socks"] = {
		names = {},
		codepoints = {129510},
	},
	["gloves"] = {
		names = {},
		codepoints = {129508},
	},
	["scarf"] = {
		names = {},
		codepoints = {129507},
	},
	["tophat"] = {
		names = {"top_hat"},
		codepoints = {127913},
	},
	["billed_cap"] = {
		names = {},
		codepoints = {129506},
	},
	["womans_hat"] = {
		names = {},
		codepoints = {128082},
	},
	["mortar_board"] = {
		names = {},
		codepoints = {127891},
	},
	["helmet_with_cross"] = {
		names = {"helmet_with_white_cross"},
		codepoints = {9937},
	},
	["military_helmet"] = {
		names = {},
		codepoints = {129686},
	},
	["crown"] = {
		names = {},
		codepoints = {128081},
	},
	["ring"] = {
		names = {},
		codepoints = {128141},
	},
	["pouch"] = {
		names = {"clutch_bag"},
		codepoints = {128093},
	},
	["purse"] = {
		names = {},
		codepoints = {128091},
	},
	["handbag"] = {
		names = {},
		codepoints = {128092},
	},
	["briefcase"] = {
		names = {},
		codepoints = {128188},
	},
	["school_satchel"] = {
		names = {"backpack"},
		codepoints = {127890},
	},
	["luggage"] = {
		names = {},
		codepoints = {129523},
	},
	["eyeglasses"] = {
		names = {"glasses"},
		codepoints = {128083},
	},
	["dark_sunglasses"] = {
		names = {},
		codepoints = {128374},
	},
	["goggles"] = {
		names = {},
		codepoints = {129405},
	},
	["closed_umbrella"] = {
		names = {},
		codepoints = {127746},
	},
	["dog"] = {
		names = {"dog_face"},
		codepoints = {128054},
	},
	["cat"] = {
		names = {"cat_face"},
		codepoints = {128049},
	},
	["mouse"] = {
		names = {"mouse_face"},
		codepoints = {128045},
	},
	["hamster"] = {
		names = {},
		codepoints = {128057},
	},
	["rabbit"] = {
		names = {"rabbit_face"},
		codepoints = {128048},
	},
	["fox"] = {
		names = {"fox_face"},
		codepoints = {129418},
	},
	["bear"] = {
		names = {},
		codepoints = {128059},
	},
	["panda_face"] = {
		names = {"panda"},
		codepoints = {128060},
	},
	["polar_bear"] = {
		names = {},
		codepoints = {128059, 8205, 10052, 65039},
	},
	["koala"] = {
		names = {},
		codepoints = {128040},
	},
	["tiger"] = {
		names = {"tiger_face"},
		codepoints = {128047},
	},
	["lion_face"] = {
		names = {"lion"},
		codepoints = {129409},
	},
	["cow"] = {
		names = {"cow_face"},
		codepoints = {128046},
	},
	["pig"] = {
		names = {"pig_face"},
		codepoints = {128055},
	},
	["pig_nose"] = {
		names = {},
		codepoints = {128061},
	},
	["frog"] = {
		names = {},
		codepoints = {128056},
	},
	["monkey_face"] = {
		names = {},
		codepoints = {128053},
	},
	["see_no_evil"] = {
		names = {},
		codepoints = {128584},
	},
	["hear_no_evil"] = {
		names = {},
		codepoints = {128585},
	},
	["speak_no_evil"] = {
		names = {},
		codepoints = {128586},
	},
	["monkey"] = {
		names = {},
		codepoints = {128018},
	},
	["chicken"] = {
		names = {},
		codepoints = {128020},
	},
	["penguin"] = {
		names = {},
		codepoints = {128039},
	},
	["bird"] = {
		names = {},
		codepoints = {128038},
	},
	["baby_chick"] = {
		names = {},
		codepoints = {128036},
	},
	["hatching_chick"] = {
		names = {},
		codepoints = {128035},
	},
	["hatched_chick"] = {
		names = {},
		codepoints = {128037},
	},
	["goose"] = {
		names = {},
		codepoints = {129727},
	},
	["duck"] = {
		names = {},
		codepoints = {129414},
	},
	["black_bird"] = {
		names = {},
		codepoints = {128038, 8205, 11035},
	},
	["eagle"] = {
		names = {},
		codepoints = {129413},
	},
	["owl"] = {
		names = {},
		codepoints = {129417},
	},
	["bat"] = {
		names = {},
		codepoints = {129415},
	},
	["wolf"] = {
		names = {},
		codepoints = {128058},
	},
	["boar"] = {
		names = {},
		codepoints = {128023},
	},
	["horse"] = {
		names = {"horse_face"},
		codepoints = {128052},
	},
	["unicorn"] = {
		names = {"unicorn_face"},
		codepoints = {129412},
	},
	["moose"] = {
		names = {},
		codepoints = {129742},
	},
	["bee"] = {
		names = {"honeybee"},
		codepoints = {128029},
	},
	["worm"] = {
		names = {},
		codepoints = {129713},
	},
	["bug"] = {
		names = {},
		codepoints = {128027},
	},
	["butterfly"] = {
		names = {},
		codepoints = {129419},
	},
	["snail"] = {
		names = {},
		codepoints = {128012},
	},
	["lady_beetle"] = {
		names = {},
		codepoints = {128030},
	},
	["ant"] = {
		names = {},
		codepoints = {128028},
	},
	["fly"] = {
		names = {},
		codepoints = {129712},
	},
	["beetle"] = {
		names = {},
		codepoints = {129714},
	},
	["cockroach"] = {
		names = {},
		codepoints = {129715},
	},
	["mosquito"] = {
		names = {},
		codepoints = {129439},
	},
	["cricket"] = {
		names = {},
		codepoints = {129431},
	},
	["spider"] = {
		names = {},
		codepoints = {128375},
	},
	["spider_web"] = {
		names = {},
		codepoints = {128376},
	},
	["scorpion"] = {
		names = {},
		codepoints = {129410},
	},
	["turtle"] = {
		names = {},
		codepoints = {128034},
	},
	["snake"] = {
		names = {},
		codepoints = {128013},
	},
	["lizard"] = {
		names = {},
		codepoints = {129422},
	},
	["t_rex"] = {
		names = {},
		codepoints = {129430},
	},
	["sauropod"] = {
		names = {},
		codepoints = {129429},
	},
	["octopus"] = {
		names = {},
		codepoints = {128025},
	},
	["squid"] = {
		names = {},
		codepoints = {129425},
	},
	["jellyfish"] = {
		names = {},
		codepoints = {129724},
	},
	["shrimp"] = {
		names = {},
		codepoints = {129424},
	},
	["lobster"] = {
		names = {},
		codepoints = {129438},
	},
	["crab"] = {
		names = {},
		codepoints = {129408},
	},
	["blowfish"] = {
		names = {},
		codepoints = {128033},
	},
	["tropical_fish"] = {
		names = {},
		codepoints = {128032},
	},
	["fish"] = {
		names = {},
		codepoints = {128031},
	},
	["dolphin"] = {
		names = {},
		codepoints = {128044},
	},
	["whale"] = {
		names = {},
		codepoints = {128051},
	},
	["whale2"] = {
		names = {},
		codepoints = {128011},
	},
	["orca"] = {
		names = {},
		codepoints = {129741},
	},
	["shark"] = {
		names = {},
		codepoints = {129416},
	},
	["seal"] = {
		names = {},
		codepoints = {129453},
	},
	["crocodile"] = {
		names = {},
		codepoints = {128010},
	},
	["tiger2"] = {
		names = {},
		codepoints = {128005},
	},
	["leopard"] = {
		names = {},
		codepoints = {128006},
	},
	["zebra"] = {
		names = {},
		codepoints = {129427},
	},
	["gorilla"] = {
		names = {},
		codepoints = {129421},
	},
	["orangutan"] = {
		names = {},
		codepoints = {129447},
	},
	["hairy_creature"] = {
		names = {},
		codepoints = {129736},
	},
	["mammoth"] = {
		names = {},
		codepoints = {129443},
	},
	["elephant"] = {
		names = {},
		codepoints = {128024},
	},
	["hippopotamus"] = {
		names = {},
		codepoints = {129435},
	},
	["rhino"] = {
		names = {"rhinoceros"},
		codepoints = {129423},
	},
	["dromedary_camel"] = {
		names = {},
		codepoints = {128042},
	},
	["camel"] = {
		names = {},
		codepoints = {128043},
	},
	["giraffe"] = {
		names = {},
		codepoints = {129426},
	},
	["kangaroo"] = {
		names = {},
		codepoints = {129432},
	},
	["bison"] = {
		names = {},
		codepoints = {129452},
	},
	["water_buffalo"] = {
		names = {},
		codepoints = {128003},
	},
	["ox"] = {
		names = {},
		codepoints = {128002},
	},
	["cow2"] = {
		names = {},
		codepoints = {128004},
	},
	["donkey"] = {
		names = {},
		codepoints = {129743},
	},
	["racehorse"] = {
		names = {},
		codepoints = {128014},
	},
	["pig2"] = {
		names = {},
		codepoints = {128022},
	},
	["ram"] = {
		names = {},
		codepoints = {128015},
	},
	["sheep"] = {
		names = {"ewe"},
		codepoints = {128017},
	},
	["llama"] = {
		names = {},
		codepoints = {129433},
	},
	["goat"] = {
		names = {},
		codepoints = {128016},
	},
	["deer"] = {
		names = {},
		codepoints = {129420},
	},
	["dog2"] = {
		names = {},
		codepoints = {128021},
	},
	["poodle"] = {
		names = {},
		codepoints = {128041},
	},
	["guide_dog"] = {
		names = {},
		codepoints = {129454},
	},
	["service_dog"] = {
		names = {},
		codepoints = {128021, 8205, 129466},
	},
	["cat2"] = {
		names = {},
		codepoints = {128008},
	},
	["black_cat"] = {
		names = {},
		codepoints = {128008, 8205, 11035},
	},
	["feather"] = {
		names = {},
		codepoints = {129718},
	},
	["wing"] = {
		names = {},
		codepoints = {129725},
	},
	["rooster"] = {
		names = {},
		codepoints = {128019},
	},
	["turkey"] = {
		names = {},
		codepoints = {129411},
	},
	["dodo"] = {
		names = {},
		codepoints = {129444},
	},
	["peacock"] = {
		names = {},
		codepoints = {129434},
	},
	["parrot"] = {
		names = {},
		codepoints = {129436},
	},
	["swan"] = {
		names = {},
		codepoints = {129442},
	},
	["flamingo"] = {
		names = {},
		codepoints = {129449},
	},
	["dove"] = {
		names = {"dove_of_peace"},
		codepoints = {128330},
	},
	["rabbit2"] = {
		names = {},
		codepoints = {128007},
	},
	["raccoon"] = {
		names = {},
		codepoints = {129437},
	},
	["skunk"] = {
		names = {},
		codepoints = {129448},
	},
	["badger"] = {
		names = {},
		codepoints = {129441},
	},
	["beaver"] = {
		names = {},
		codepoints = {129451},
	},
	["otter"] = {
		names = {},
		codepoints = {129446},
	},
	["sloth"] = {
		names = {},
		codepoints = {129445},
	},
	["mouse2"] = {
		names = {},
		codepoints = {128001},
	},
	["rat"] = {
		names = {},
		codepoints = {128000},
	},
	["chipmunk"] = {
		names = {},
		codepoints = {128063},
	},
	["hedgehog"] = {
		names = {},
		codepoints = {129428},
	},
	["feet"] = {
		names = {"paw_prints"},
		codepoints = {128062},
	},
	["dragon"] = {
		names = {},
		codepoints = {128009},
	},
	["dragon_face"] = {
		names = {},
		codepoints = {128050},
	},
	["phoenix"] = {
		names = {},
		codepoints = {128038, 8205, 128293},
	},
	["cactus"] = {
		names = {},
		codepoints = {127797},
	},
	["christmas_tree"] = {
		names = {},
		codepoints = {127876},
	},
	["evergreen_tree"] = {
		names = {},
		codepoints = {127794},
	},
	["deciduous_tree"] = {
		names = {},
		codepoints = {127795},
	},
	["palm_tree"] = {
		names = {},
		codepoints = {127796},
	},
	["leafless_tree"] = {
		names = {},
		codepoints = {129726},
	},
	["wood"] = {
		names = {},
		codepoints = {129717},
	},
	["seedling"] = {
		names = {},
		codepoints = {127793},
	},
	["herb"] = {
		names = {},
		codepoints = {127807},
	},
	["shamrock"] = {
		names = {},
		codepoints = {9752},
	},
	["four_leaf_clover"] = {
		names = {},
		codepoints = {127808},
	},
	["bamboo"] = {
		names = {},
		codepoints = {127885},
	},
	["potted_plant"] = {
		names = {},
		codepoints = {129716},
	},
	["tanabata_tree"] = {
		names = {},
		codepoints = {127883},
	},
	["leaves"] = {
		names = {},
		codepoints = {127811},
	},
	["fallen_leaf"] = {
		names = {},
		codepoints = {127810},
	},
	["maple_leaf"] = {
		names = {},
		codepoints = {127809},
	},
	["nest_with_eggs"] = {
		names = {},
		codepoints = {129722},
	},
	["empty_nest"] = {
		names = {},
		codepoints = {129721},
	},
	["mushroom"] = {
		names = {},
		codepoints = {127812},
	},
	["brown_mushroom"] = {
		names = {},
		codepoints = {127812, 8205, 129003},
	},
	["shell"] = {
		names = {"spiral_shell"},
		codepoints = {128026},
	},
	["coral"] = {
		names = {},
		codepoints = {129720},
	},
	["rock"] = {
		names = {},
		codepoints = {129704},
	},
	["landslide"] = {
		names = {},
		codepoints = {128728},
	},
	["ear_of_rice"] = {
		names = {"sheaf_of_rice"},
		codepoints = {127806},
	},
	["bouquet"] = {
		names = {},
		codepoints = {128144},
	},
	["tulip"] = {
		names = {},
		codepoints = {127799},
	},
	["rose"] = {
		names = {},
		codepoints = {127801},
	},
	["wilted_rose"] = {
		names = {"wilted_flower"},
		codepoints = {129344},
	},
	["hyacinth"] = {
		names = {},
		codepoints = {129723},
	},
	["lotus"] = {
		names = {},
		codepoints = {129719},
	},
	["hibiscus"] = {
		names = {},
		codepoints = {127802},
	},
	["cherry_blossom"] = {
		names = {},
		codepoints = {127800},
	},
	["blossom"] = {
		names = {},
		codepoints = {127804},
	},
	["sunflower"] = {
		names = {},
		codepoints = {127803},
	},
	["sun_with_face"] = {
		names = {},
		codepoints = {127774},
	},
	["full_moon_with_face"] = {
		names = {},
		codepoints = {127773},
	},
	["first_quarter_moon_with_face"] = {
		names = {},
		codepoints = {127771},
	},
	["last_quarter_moon_with_face"] = {
		names = {},
		codepoints = {127772},
	},
	["new_moon_with_face"] = {
		names = {"new_moon_face"},
		codepoints = {127770},
	},
	["full_moon"] = {
		names = {},
		codepoints = {127765},
	},
	["waning_gibbous_moon"] = {
		names = {},
		codepoints = {127766},
	},
	["last_quarter_moon"] = {
		names = {},
		codepoints = {127767},
	},
	["waning_crescent_moon"] = {
		names = {},
		codepoints = {127768},
	},
	["new_moon"] = {
		names = {},
		codepoints = {127761},
	},
	["waxing_crescent_moon"] = {
		names = {},
		codepoints = {127762},
	},
	["first_quarter_moon"] = {
		names = {},
		codepoints = {127763},
	},
	["waxing_gibbous_moon"] = {
		names = {},
		codepoints = {127764},
	},
	["crescent_moon"] = {
		names = {},
		codepoints = {127769},
	},
	["earth_americas"] = {
		names = {},
		codepoints = {127758},
	},
	["earth_africa"] = {
		names = {},
		codepoints = {127757},
	},
	["earth_asia"] = {
		names = {},
		codepoints = {127759},
	},
	["ringed_planet"] = {
		names = {},
		codepoints = {129680},
	},
	["dizzy"] = {
		names = {},
		codepoints = {128171},
	},
	["star"] = {
		names = {},
		codepoints = {11088},
	},
	["star2"] = {
		names = {"glowing_star"},
		codepoints = {127775},
	},
	["sparkles"] = {
		names = {},
		codepoints = {10024},
	},
	["zap"] = {
		names = {"high_voltage"},
		codepoints = {9889},
	},
	["comet"] = {
		names = {},
		codepoints = {9732},
	},
	["boom"] = {
		names = {"collision"},
		codepoints = {128165},
	},
	["fire"] = {
		names = {"flame"},
		codepoints = {128293},
	},
	["fight_cloud"] = {
		names = {},
		codepoints = {129775},
	},
	["cloud_tornado"] = {
		names = {"cloud_with_tornado", "tornado"},
		codepoints = {127786},
	},
	["rainbow"] = {
		names = {},
		codepoints = {127752},
	},
	["sunny"] = {
		names = {"sun"},
		codepoints = {9728},
	},
	["white_sun_small_cloud"] = {
		names = {"white_sun_with_small_cloud"},
		codepoints = {127780},
	},
	["partly_sunny"] = {
		names = {},
		codepoints = {9925},
	},
	["white_sun_cloud"] = {
		names = {"white_sun_behind_cloud"},
		codepoints = {127781},
	},
	["cloud"] = {
		names = {},
		codepoints = {9729},
	},
	["white_sun_rain_cloud"] = {
		names = {"white_sun_behind_cloud_with_rain"},
		codepoints = {127782},
	},
	["cloud_rain"] = {
		names = {"cloud_with_rain"},
		codepoints = {127783},
	},
	["thunder_cloud_rain"] = {
		names = {"thunder_cloud_and_rain"},
		codepoints = {9928},
	},
	["cloud_lightning"] = {
		names = {"cloud_with_lightning"},
		codepoints = {127785},
	},
	["cloud_snow"] = {
		names = {"cloud_with_snow"},
		codepoints = {127784},
	},
	["snowflake"] = {
		names = {},
		codepoints = {10052},
	},
	["snowman2"] = {
		names = {},
		codepoints = {9731},
	},
	["snowman"] = {
		names = {},
		codepoints = {9924},
	},
	["wind_blowing_face"] = {
		names = {"wind_face"},
		codepoints = {127788},
	},
	["dash"] = {
		names = {"dashing_away"},
		codepoints = {128168},
	},
	["droplet"] = {
		names = {},
		codepoints = {128167},
	},
	["sweat_drops"] = {
		names = {},
		codepoints = {128166},
	},
	["bubbles"] = {
		names = {},
		codepoints = {129767},
	},
	["umbrella"] = {
		names = {},
		codepoints = {9748},
	},
	["umbrella2"] = {
		names = {},
		codepoints = {9730},
	},
	["ocean"] = {
		names = {"water_wave"},
		codepoints = {127754},
	},
	["fog"] = {
		names = {},
		codepoints = {127787},
	},
	["green_apple"] = {
		names = {},
		codepoints = {127823},
	},
	["apple"] = {
		names = {"red_apple"},
		codepoints = {127822},
	},
	["pear"] = {
		names = {},
		codepoints = {127824},
	},
	["tangerine"] = {
		names = {},
		codepoints = {127818},
	},
	["lemon"] = {
		names = {},
		codepoints = {127819},
	},
	["lime"] = {
		names = {},
		codepoints = {127819, 8205, 129001},
	},
	["banana"] = {
		names = {},
		codepoints = {127820},
	},
	["watermelon"] = {
		names = {},
		codepoints = {127817},
	},
	["grapes"] = {
		names = {},
		codepoints = {127815},
	},
	["strawberry"] = {
		names = {},
		codepoints = {127827},
	},
	["blueberries"] = {
		names = {},
		codepoints = {129744},
	},
	["melon"] = {
		names = {},
		codepoints = {127816},
	},
	["cherries"] = {
		names = {},
		codepoints = {127826},
	},
	["peach"] = {
		names = {},
		codepoints = {127825},
	},
	["mango"] = {
		names = {},
		codepoints = {129389},
	},
	["pineapple"] = {
		names = {},
		codepoints = {127821},
	},
	["coconut"] = {
		names = {},
		codepoints = {129381},
	},
	["kiwi"] = {
		names = {"kiwifruit", "kiwi_fruit"},
		codepoints = {129373},
	},
	["tomato"] = {
		names = {},
		codepoints = {127813},
	},
	["eggplant"] = {
		names = {},
		codepoints = {127814},
	},
	["avocado"] = {
		names = {},
		codepoints = {129361},
	},
	["pea_pod"] = {
		names = {},
		codepoints = {129755},
	},
	["broccoli"] = {
		names = {},
		codepoints = {129382},
	},
	["leafy_green"] = {
		names = {},
		codepoints = {129388},
	},
	["cucumber"] = {
		names = {},
		codepoints = {129362},
	},
	["hot_pepper"] = {
		names = {},
		codepoints = {127798},
	},
	["bell_pepper"] = {
		names = {},
		codepoints = {129745},
	},
	["corn"] = {
		names = {"ear_of_corn"},
		codepoints = {127805},
	},
	["carrot"] = {
		names = {},
		codepoints = {129365},
	},
	["olive"] = {
		names = {},
		codepoints = {129746},
	},
	["garlic"] = {
		names = {},
		codepoints = {129476},
	},
	["onion"] = {
		names = {},
		codepoints = {129477},
	},
	["potato"] = {
		names = {},
		codepoints = {129364},
	},
	["root_vegetable"] = {
		names = {},
		codepoints = {129756},
	},
	["sweet_potato"] = {
		names = {},
		codepoints = {127840},
	},
	["ginger_root"] = {
		names = {},
		codepoints = {129754},
	},
	["croissant"] = {
		names = {},
		codepoints = {129360},
	},
	["bagel"] = {
		names = {},
		codepoints = {129391},
	},
	["bread"] = {
		names = {},
		codepoints = {127838},
	},
	["french_bread"] = {
		names = {"baguette_bread"},
		codepoints = {129366},
	},
	["pretzel"] = {
		names = {},
		codepoints = {129384},
	},
	["cheese"] = {
		names = {"cheese_wedge"},
		codepoints = {129472},
	},
	["egg"] = {
		names = {},
		codepoints = {129370},
	},
	["cooking"] = {
		names = {},
		codepoints = {127859},
	},
	["butter"] = {
		names = {},
		codepoints = {129480},
	},
	["pancakes"] = {
		names = {},
		codepoints = {129374},
	},
	["waffle"] = {
		names = {},
		codepoints = {129479},
	},
	["bacon"] = {
		names = {},
		codepoints = {129363},
	},
	["cut_of_meat"] = {
		names = {},
		codepoints = {129385},
	},
	["poultry_leg"] = {
		names = {},
		codepoints = {127831},
	},
	["meat_on_bone"] = {
		names = {},
		codepoints = {127830},
	},
	["bone"] = {
		names = {},
		codepoints = {129460},
	},
	["hotdog"] = {
		names = {"hot_dog"},
		codepoints = {127789},
	},
	["hamburger"] = {
		names = {},
		codepoints = {127828},
	},
	["fries"] = {
		names = {"french_fries"},
		codepoints = {127839},
	},
	["pizza"] = {
		names = {},
		codepoints = {127829},
	},
	["flatbread"] = {
		names = {},
		codepoints = {129747},
	},
	["sandwich"] = {
		names = {},
		codepoints = {129386},
	},
	["stuffed_flatbread"] = {
		names = {"stuffed_pita"},
		codepoints = {129369},
	},
	["falafel"] = {
		names = {},
		codepoints = {129478},
	},
	["taco"] = {
		names = {},
		codepoints = {127790},
	},
	["burrito"] = {
		names = {},
		codepoints = {127791},
	},
	["tamale"] = {
		names = {},
		codepoints = {129748},
	},
	["salad"] = {
		names = {"green_salad"},
		codepoints = {129367},
	},
	["shallow_pan_of_food"] = {
		names = {"paella"},
		codepoints = {129368},
	},
	["fondue"] = {
		names = {},
		codepoints = {129749},
	},
	["canned_food"] = {
		names = {},
		codepoints = {129387},
	},
	["jar"] = {
		names = {},
		codepoints = {129753},
	},
	["spaghetti"] = {
		names = {},
		codepoints = {127837},
	},
	["ramen"] = {
		names = {"steaming_bowl"},
		codepoints = {127836},
	},
	["stew"] = {
		names = {"pot_of_food"},
		codepoints = {127858},
	},
	["curry"] = {
		names = {"curry_rice"},
		codepoints = {127835},
	},
	["sushi"] = {
		names = {},
		codepoints = {127843},
	},
	["bento"] = {
		names = {"bento_box"},
		codepoints = {127857},
	},
	["dumpling"] = {
		names = {},
		codepoints = {129375},
	},
	["oyster"] = {
		names = {},
		codepoints = {129450},
	},
	["fried_shrimp"] = {
		names = {},
		codepoints = {127844},
	},
	["rice_ball"] = {
		names = {},
		codepoints = {127833},
	},
	["rice"] = {
		names = {"cooked_rice"},
		codepoints = {127834},
	},
	["rice_cracker"] = {
		names = {},
		codepoints = {127832},
	},
	["fish_cake"] = {
		names = {},
		codepoints = {127845},
	},
	["fortune_cookie"] = {
		names = {},
		codepoints = {129376},
	},
	["moon_cake"] = {
		names = {},
		codepoints = {129390},
	},
	["oden"] = {
		names = {},
		codepoints = {127842},
	},
	["dango"] = {
		names = {},
		codepoints = {127841},
	},
	["shaved_ice"] = {
		names = {},
		codepoints = {127847},
	},
	["ice_cream"] = {
		names = {},
		codepoints = {127848},
	},
	["icecream"] = {
		names = {},
		codepoints = {127846},
	},
	["pie"] = {
		names = {},
		codepoints = {129383},
	},
	["cupcake"] = {
		names = {},
		codepoints = {129473},
	},
	["cake"] = {
		names = {"shortcake"},
		codepoints = {127856},
	},
	["birthday"] = {
		names = {"birthday_cake"},
		codepoints = {127874},
	},
	["custard"] = {
		names = {"pudding", "flan"},
		codepoints = {127854},
	},
	["lollipop"] = {
		names = {},
		codepoints = {127853},
	},
	["candy"] = {
		names = {},
		codepoints = {127852},
	},
	["chocolate_bar"] = {
		names = {},
		codepoints = {127851},
	},
	["popcorn"] = {
		names = {},
		codepoints = {127871},
	},
	["doughnut"] = {
		names = {},
		codepoints = {127849},
	},
	["cookie"] = {
		names = {},
		codepoints = {127850},
	},
	["chestnut"] = {
		names = {},
		codepoints = {127792},
	},
	["peanuts"] = {
		names = {"shelled_peanut"},
		codepoints = {129372},
	},
	["beans"] = {
		names = {},
		codepoints = {129752},
	},
	["honey_pot"] = {
		names = {},
		codepoints = {127855},
	},
	["milk"] = {
		names = {"glass_of_milk"},
		codepoints = {129371},
	},
	["pouring_liquid"] = {
		names = {},
		codepoints = {129751},
	},
	["baby_bottle"] = {
		names = {},
		codepoints = {127868},
	},
	["teapot"] = {
		names = {},
		codepoints = {129750},
	},
	["coffee"] = {
		names = {"hot_beverage"},
		codepoints = {9749},
	},
	["tea"] = {
		names = {},
		codepoints = {127861},
	},
	["mate"] = {
		names = {},
		codepoints = {129481},
	},
	["beverage_box"] = {
		names = {},
		codepoints = {129475},
	},
	["cup_with_straw"] = {
		names = {},
		codepoints = {129380},
	},
	["bubble_tea"] = {
		names = {},
		codepoints = {129483},
	},
	["sake"] = {
		names = {},
		codepoints = {127862},
	},
	["beer"] = {
		names = {"beer_mug"},
		codepoints = {127866},
	},
	["beers"] = {
		names = {},
		codepoints = {127867},
	},
	["champagne_glass"] = {
		names = {"clinking_glass"},
		codepoints = {129346},
	},
	["wine_glass"] = {
		names = {},
		codepoints = {127863},
	},
	["tumbler_glass"] = {
		names = {"whisky"},
		codepoints = {129347},
	},
	["cocktail"] = {
		names = {},
		codepoints = {127864},
	},
	["tropical_drink"] = {
		names = {},
		codepoints = {127865},
	},
	["champagne"] = {
		names = {"bottle_with_popping_cork"},
		codepoints = {127870},
	},
	["ice_cube"] = {
		names = {},
		codepoints = {129482},
	},
	["spoon"] = {
		names = {},
		codepoints = {129348},
	},
	["fork_and_knife"] = {
		names = {},
		codepoints = {127860},
	},
	["fork_knife_plate"] = {
		names = {"fork_and_knife_with_plate"},
		codepoints = {127869},
	},
	["bowl_with_spoon"] = {
		names = {},
		codepoints = {129379},
	},
	["takeout_box"] = {
		names = {},
		codepoints = {129377},
	},
	["chopsticks"] = {
		names = {},
		codepoints = {129378},
	},
	["salt"] = {
		names = {},
		codepoints = {129474},
	},
	["soccer"] = {
		names = {"soccer_ball", "actual_football"},
		codepoints = {9917},
	},
	["basketball"] = {
		names = {},
		codepoints = {127936},
	},
	["football"] = {
		names = {},
		codepoints = {127944},
	},
	["baseball"] = {
		names = {},
		codepoints = {9918},
	},
	["softball"] = {
		names = {},
		codepoints = {129358},
	},
	["tennis"] = {
		names = {},
		codepoints = {127934},
	},
	["volleyball"] = {
		names = {},
		codepoints = {127952},
	},
	["rugby_football"] = {
		names = {},
		codepoints = {127945},
	},
	["flying_disc"] = {
		names = {},
		codepoints = {129359},
	},
	["8ball"] = {
		names = {},
		codepoints = {127921},
	},
	["yo_yo"] = {
		names = {},
		codepoints = {129664},
	},
	["ping_pong"] = {
		names = {"table_tennis"},
		codepoints = {127955},
	},
	["badminton"] = {
		names = {},
		codepoints = {127992},
	},
	["hockey"] = {
		names = {"ice_hockey"},
		codepoints = {127954},
	},
	["field_hockey"] = {
		names = {},
		codepoints = {127953},
	},
	["lacrosse"] = {
		names = {},
		codepoints = {129357},
	},
	["cricket_game"] = {
		names = {"cricket_bat_ball"},
		codepoints = {127951},
	},
	["boomerang"] = {
		names = {},
		codepoints = {129667},
	},
	["goal"] = {
		names = {"goal_net"},
		codepoints = {129349},
	},
	["golf"] = {
		names = {"flag_in_hole"},
		codepoints = {9971},
	},
	["kite"] = {
		names = {},
		codepoints = {129665},
	},
	["playground_slide"] = {
		names = {},
		codepoints = {128733},
	},
	["bow_and_arrow"] = {
		names = {"archery"},
		codepoints = {127993},
	},
	["fishing_pole_and_fish"] = {
		names = {"fishing_pole"},
		codepoints = {127907},
	},
	["diving_mask"] = {
		names = {},
		codepoints = {129343},
	},
	["boxing_glove"] = {
		names = {"boxing_gloves"},
		codepoints = {129354},
	},
	["martial_arts_uniform"] = {
		names = {"karate_uniform"},
		codepoints = {129355},
	},
	["running_shirt_with_sash"] = {
		names = {"running_shirt"},
		codepoints = {127933},
	},
	["skateboard"] = {
		names = {},
		codepoints = {128761},
	},
	["roller_skate"] = {
		names = {},
		codepoints = {128764},
	},
	["sled"] = {
		names = {},
		codepoints = {128759},
	},
	["ice_skate"] = {
		names = {},
		codepoints = {9976},
	},
	["curling_stone"] = {
		names = {},
		codepoints = {129356},
	},
	["ski"] = {
		names = {"skis"},
		codepoints = {127935},
	},
	["skier"] = {
		names = {},
		codepoints = {9975},
	},
	["snowboarder"] = {
		names = {},
		codepoints = {127938},
	},
	["parachute"] = {
		names = {},
		codepoints = {129666},
	},
	["person_lifting_weights"] = {
		names = {"lifter", "weight_lifter"},
		codepoints = {127947},
	},
	["woman_lifting_weights"] = {
		names = {},
		codepoints = {127947, 65039, 8205, 9792, 65039},
	},
	["man_lifting_weights"] = {
		names = {},
		codepoints = {127947, 65039, 8205, 9794, 65039},
	},
	["people_wrestling"] = {
		names = {"wrestlers", "wrestling"},
		codepoints = {129340},
	},
	["women_wrestling"] = {
		names = {},
		codepoints = {129340, 8205, 9792, 65039},
	},
	["men_wrestling"] = {
		names = {},
		codepoints = {129340, 8205, 9794, 65039},
	},
	["person_doing_cartwheel"] = {
		names = {"cartwheel"},
		codepoints = {129336},
	},
	["woman_cartwheeling"] = {
		names = {},
		codepoints = {129336, 8205, 9792, 65039},
	},
	["man_cartwheeling"] = {
		names = {},
		codepoints = {129336, 8205, 9794, 65039},
	},
	["person_bouncing_ball"] = {
		names = {"basketball_player", "person_with_ball"},
		codepoints = {9977},
	},
	["woman_bouncing_ball"] = {
		names = {},
		codepoints = {9977, 65039, 8205, 9792, 65039},
	},
	["man_bouncing_ball"] = {
		names = {},
		codepoints = {9977, 65039, 8205, 9794, 65039},
	},
	["person_fencing"] = {
		names = {"fencer", "fencing"},
		codepoints = {129338},
	},
	["person_playing_handball"] = {
		names = {"handball"},
		codepoints = {129342},
	},
	["woman_playing_handball"] = {
		names = {},
		codepoints = {129342, 8205, 9792, 65039},
	},
	["man_playing_handball"] = {
		names = {},
		codepoints = {129342, 8205, 9794, 65039},
	},
	["person_golfing"] = {
		names = {"golfer"},
		codepoints = {127948},
	},
	["woman_golfing"] = {
		names = {},
		codepoints = {127948, 65039, 8205, 9792, 65039},
	},
	["man_golfing"] = {
		names = {},
		codepoints = {127948, 65039, 8205, 9794, 65039},
	},
	["horse_racing"] = {
		names = {},
		codepoints = {127943},
	},
	["person_in_lotus_position"] = {
		names = {},
		codepoints = {129496},
	},
	["woman_in_lotus_position"] = {
		names = {},
		codepoints = {129496, 8205, 9792, 65039},
	},
	["man_in_lotus_position"] = {
		names = {},
		codepoints = {129496, 8205, 9794, 65039},
	},
	["person_surfing"] = {
		names = {"surfer"},
		codepoints = {127940},
	},
	["woman_surfing"] = {
		names = {},
		codepoints = {127940, 8205, 9792, 65039},
	},
	["man_surfing"] = {
		names = {},
		codepoints = {127940, 8205, 9794, 65039},
	},
	["person_swimming"] = {
		names = {"swimmer"},
		codepoints = {127946},
	},
	["woman_swimming"] = {
		names = {},
		codepoints = {127946, 8205, 9792, 65039},
	},
	["man_swimming"] = {
		names = {},
		codepoints = {127946, 8205, 9794, 65039},
	},
	["person_playing_water_polo"] = {
		names = {"water_polo"},
		codepoints = {129341},
	},
	["woman_playing_water_polo"] = {
		names = {},
		codepoints = {129341, 8205, 9792, 65039},
	},
	["man_playing_water_polo"] = {
		names = {},
		codepoints = {129341, 8205, 9794, 65039},
	},
	["person_rowing_boat"] = {
		names = {"rowboat"},
		codepoints = {128675},
	},
	["woman_rowing_boat"] = {
		names = {},
		codepoints = {128675, 8205, 9792, 65039},
	},
	["man_rowing_boat"] = {
		names = {},
		codepoints = {128675, 8205, 9794, 65039},
	},
	["person_climbing"] = {
		names = {},
		codepoints = {129495},
	},
	["woman_climbing"] = {
		names = {},
		codepoints = {129495, 8205, 9792, 65039},
	},
	["man_climbing"] = {
		names = {},
		codepoints = {129495, 8205, 9794, 65039},
	},
	["person_mountain_biking"] = {
		names = {"mountain_bicyclist"},
		codepoints = {128693},
	},
	["woman_mountain_biking"] = {
		names = {},
		codepoints = {128693, 8205, 9792, 65039},
	},
	["man_mountain_biking"] = {
		names = {},
		codepoints = {128693, 8205, 9794, 65039},
	},
	["person_biking"] = {
		names = {"bicyclist"},
		codepoints = {128692},
	},
	["woman_biking"] = {
		names = {},
		codepoints = {128692, 8205, 9792, 65039},
	},
	["man_biking"] = {
		names = {},
		codepoints = {128692, 8205, 9794, 65039},
	},
	["trophy"] = {
		names = {},
		codepoints = {127942},
	},
	["first_place"] = {
		names = {"first_place_medal"},
		codepoints = {129351},
	},
	["second_place"] = {
		names = {"second_place_medal"},
		codepoints = {129352},
	},
	["third_place"] = {
		names = {"third_place_medal"},
		codepoints = {129353},
	},
	["medal"] = {
		names = {"sports_medal"},
		codepoints = {127941},
	},
	["military_medal"] = {
		names = {},
		codepoints = {127894},
	},
	["rosette"] = {
		names = {},
		codepoints = {127989},
	},
	["reminder_ribbon"] = {
		names = {},
		codepoints = {127895},
	},
	["ticket"] = {
		names = {},
		codepoints = {127915},
	},
	["tickets"] = {
		names = {"admission_tickets"},
		codepoints = {127903},
	},
	["circus_tent"] = {
		names = {},
		codepoints = {127914},
	},
	["person_juggling"] = {
		names = {"juggling", "juggler"},
		codepoints = {129337},
	},
	["woman_juggling"] = {
		names = {},
		codepoints = {129337, 8205, 9792, 65039},
	},
	["man_juggling"] = {
		names = {},
		codepoints = {129337, 8205, 9794, 65039},
	},
	["performing_arts"] = {
		names = {},
		codepoints = {127917},
	},
	["ballet_shoes"] = {
		names = {},
		codepoints = {129648},
	},
	["art"] = {
		names = {},
		codepoints = {127912},
	},
	["splatter"] = {
		names = {},
		codepoints = {129759},
	},
	["clapper"] = {
		names = {"clapper_board"},
		codepoints = {127916},
	},
	["microphone"] = {
		names = {},
		codepoints = {127908},
	},
	["headphones"] = {
		names = {"headphone"},
		codepoints = {127911},
	},
	["musical_score"] = {
		names = {},
		codepoints = {127932},
	},
	["musical_keyboard"] = {
		names = {},
		codepoints = {127929},
	},
	["maracas"] = {
		names = {},
		codepoints = {129671},
	},
	["drum"] = {
		names = {"drum_with_drumsticks"},
		codepoints = {129345},
	},
	["long_drum"] = {
		names = {},
		codepoints = {129688},
	},
	["saxophone"] = {
		names = {},
		codepoints = {127927},
	},
	["trumpet"] = {
		names = {},
		codepoints = {127930},
	},
	["trombone"] = {
		names = {},
		codepoints = {129674},
	},
	["accordion"] = {
		names = {},
		codepoints = {129687},
	},
	["guitar"] = {
		names = {},
		codepoints = {127928},
	},
	["banjo"] = {
		names = {},
		codepoints = {129685},
	},
	["harp"] = {
		names = {},
		codepoints = {129673},
	},
	["violin"] = {
		names = {},
		codepoints = {127931},
	},
	["flute"] = {
		names = {},
		codepoints = {129672},
	},
	["game_die"] = {
		names = {},
		codepoints = {127922},
	},
	["chess_pawn"] = {
		names = {},
		codepoints = {9823},
	},
	["dart"] = {
		names = {"direct_hit"},
		codepoints = {127919},
	},
	["bowling"] = {
		names = {},
		codepoints = {127923},
	},
	["video_game"] = {
		names = {},
		codepoints = {127918},
	},
	["slot_machine"] = {
		names = {},
		codepoints = {127920},
	},
	["jigsaw"] = {
		names = {"puzzle_piece"},
		codepoints = {129513},
	},
	["red_car"] = {
		names = {"automobile"},
		codepoints = {128663},
	},
	["taxi"] = {
		names = {},
		codepoints = {128661},
	},
	["blue_car"] = {
		names = {},
		codepoints = {128665},
	},
	["pickup_truck"] = {
		names = {},
		codepoints = {128763},
	},
	["minibus"] = {
		names = {},
		codepoints = {128656},
	},
	["bus"] = {
		names = {},
		codepoints = {128652},
	},
	["trolleybus"] = {
		names = {},
		codepoints = {128654},
	},
	["race_car"] = {
		names = {"racing_car"},
		codepoints = {127950},
	},
	["police_car"] = {
		names = {},
		codepoints = {128659},
	},
	["ambulance"] = {
		names = {},
		codepoints = {128657},
	},
	["fire_engine"] = {
		names = {},
		codepoints = {128658},
	},
	["truck"] = {
		names = {},
		codepoints = {128666},
	},
	["articulated_lorry"] = {
		names = {},
		codepoints = {128667},
	},
	["tractor"] = {
		names = {},
		codepoints = {128668},
	},
	["probing_cane"] = {
		names = {},
		codepoints = {129455},
	},
	["manual_wheelchair"] = {
		names = {},
		codepoints = {129469},
	},
	["motorized_wheelchair"] = {
		names = {},
		codepoints = {129468},
	},
	["crutch"] = {
		names = {},
		codepoints = {129660},
	},
	["scooter"] = {
		names = {"kick_scooter"},
		codepoints = {128756},
	},
	["bike"] = {
		names = {"bicycle"},
		codepoints = {128690},
	},
	["motor_scooter"] = {
		names = {"motorbike"},
		codepoints = {128757},
	},
	["motorcycle"] = {
		names = {"racing_motorcycle"},
		codepoints = {127949},
	},
	["auto_rickshaw"] = {
		names = {},
		codepoints = {128762},
	},
	["wheel"] = {
		names = {},
		codepoints = {128734},
	},
	["rotating_light"] = {
		names = {},
		codepoints = {128680},
	},
	["oncoming_police_car"] = {
		names = {},
		codepoints = {128660},
	},
	["oncoming_bus"] = {
		names = {},
		codepoints = {128653},
	},
	["oncoming_automobile"] = {
		names = {},
		codepoints = {128664},
	},
	["oncoming_taxi"] = {
		names = {},
		codepoints = {128662},
	},
	["aerial_tramway"] = {
		names = {},
		codepoints = {128673},
	},
	["mountain_cableway"] = {
		names = {},
		codepoints = {128672},
	},
	["suspension_railway"] = {
		names = {},
		codepoints = {128671},
	},
	["railway_car"] = {
		names = {},
		codepoints = {128643},
	},
	["train"] = {
		names = {"tram_car"},
		codepoints = {128651},
	},
	["mountain_railway"] = {
		names = {},
		codepoints = {128670},
	},
	["monorail"] = {
		names = {},
		codepoints = {128669},
	},
	["bullettrain_side"] = {
		names = {},
		codepoints = {128644},
	},
	["bullettrain_front"] = {
		names = {"bullet_train"},
		codepoints = {128645},
	},
	["light_rail"] = {
		names = {},
		codepoints = {128648},
	},
	["steam_locomotive"] = {
		names = {"locomotive"},
		codepoints = {128642},
	},
	["train2"] = {
		names = {},
		codepoints = {128646},
	},
	["metro"] = {
		names = {},
		codepoints = {128647},
	},
	["tram"] = {
		names = {},
		codepoints = {128650},
	},
	["station"] = {
		names = {},
		codepoints = {128649},
	},
	["airplane"] = {
		names = {},
		codepoints = {9992},
	},
	["airplane_departure"] = {
		names = {},
		codepoints = {128747},
	},
	["airplane_arriving"] = {
		names = {},
		codepoints = {128748},
	},
	["airplane_small"] = {
		names = {"small_airplane"},
		codepoints = {128745},
	},
	["seat"] = {
		names = {},
		codepoints = {128186},
	},
	["satellite_orbital"] = {
		names = {},
		codepoints = {128752},
	},
	["rocket"] = {
		names = {},
		codepoints = {128640},
	},
	["flying_saucer"] = {
		names = {},
		codepoints = {128760},
	},
	["helicopter"] = {
		names = {},
		codepoints = {128641},
	},
	["canoe"] = {
		names = {"kayak"},
		codepoints = {128758},
	},
	["sailboat"] = {
		names = {},
		codepoints = {9973},
	},
	["speedboat"] = {
		names = {},
		codepoints = {128676},
	},
	["motorboat"] = {
		names = {"motor_boat"},
		codepoints = {128741},
	},
	["cruise_ship"] = {
		names = {"passenger_ship"},
		codepoints = {128755},
	},
	["ferry"] = {
		names = {},
		codepoints = {9972},
	},
	["ship"] = {
		names = {},
		codepoints = {128674},
	},
	["ring_buoy"] = {
		names = {},
		codepoints = {128735},
	},
	["anchor"] = {
		names = {},
		codepoints = {9875},
	},
	["hook"] = {
		names = {},
		codepoints = {129693},
	},
	["fuelpump"] = {
		names = {"fuel_pump"},
		codepoints = {9981},
	},
	["construction"] = {
		names = {},
		codepoints = {128679},
	},
	["vertical_traffic_light"] = {
		names = {},
		codepoints = {128678},
	},
	["traffic_light"] = {
		names = {},
		codepoints = {128677},
	},
	["busstop"] = {
		names = {"bus_stop"},
		codepoints = {128655},
	},
	["map"] = {
		names = {"world_map"},
		codepoints = {128506},
	},
	["moyai"] = {
		names = {"moai"},
		codepoints = {128511},
	},
	["statue_of_liberty"] = {
		names = {},
		codepoints = {128509},
	},
	["tokyo_tower"] = {
		names = {},
		codepoints = {128508},
	},
	["european_castle"] = {
		names = {"castle"},
		codepoints = {127984},
	},
	["japanese_castle"] = {
		names = {},
		codepoints = {127983},
	},
	["stadium"] = {
		names = {},
		codepoints = {127967},
	},
	["ferris_wheel"] = {
		names = {},
		codepoints = {127905},
	},
	["roller_coaster"] = {
		names = {},
		codepoints = {127906},
	},
	["carousel_horse"] = {
		names = {},
		codepoints = {127904},
	},
	["fountain"] = {
		names = {},
		codepoints = {9970},
	},
	["beach_umbrella"] = {
		names = {"umbrella_on_ground"},
		codepoints = {9969},
	},
	["beach"] = {
		names = {"beach_with_umbrella"},
		codepoints = {127958},
	},
	["island"] = {
		names = {"desert_island"},
		codepoints = {127965},
	},
	["desert"] = {
		names = {},
		codepoints = {127964},
	},
	["volcano"] = {
		names = {},
		codepoints = {127755},
	},
	["mountain"] = {
		names = {},
		codepoints = {9968},
	},
	["mountain_snow"] = {
		names = {"snow_capped_mountain"},
		codepoints = {127956},
	},
	["mount_fuji"] = {
		names = {},
		codepoints = {128507},
	},
	["camping"] = {
		names = {},
		codepoints = {127957},
	},
	["tent"] = {
		names = {},
		codepoints = {9978},
	},
	["house"] = {
		names = {},
		codepoints = {127968},
	},
	["house_with_garden"] = {
		names = {},
		codepoints = {127969},
	},
	["homes"] = {
		names = {"house_buildings", "houses"},
		codepoints = {127960},
	},
	["house_abandoned"] = {
		names = {"derelict_house_building"},
		codepoints = {127962},
	},
	["hut"] = {
		names = {},
		codepoints = {128726},
	},
	["construction_site"] = {
		names = {"building_construction"},
		codepoints = {127959},
	},
	["factory"] = {
		names = {},
		codepoints = {127981},
	},
	["office"] = {
		names = {},
		codepoints = {127970},
	},
	["department_store"] = {
		names = {},
		codepoints = {127980},
	},
	["post_office"] = {
		names = {},
		codepoints = {127971},
	},
	["european_post_office"] = {
		names = {},
		codepoints = {127972},
	},
	["hospital"] = {
		names = {},
		codepoints = {127973},
	},
	["bank"] = {
		names = {},
		codepoints = {127974},
	},
	["hotel"] = {
		names = {},
		codepoints = {127976},
	},
	["convenience_store"] = {
		names = {},
		codepoints = {127978},
	},
	["school"] = {
		names = {},
		codepoints = {127979},
	},
	["love_hotel"] = {
		names = {},
		codepoints = {127977},
	},
	["wedding"] = {
		names = {},
		codepoints = {128146},
	},
	["classical_building"] = {
		names = {},
		codepoints = {127963},
	},
	["church"] = {
		names = {},
		codepoints = {9962},
	},
	["mosque"] = {
		names = {},
		codepoints = {128332},
	},
	["synagogue"] = {
		names = {},
		codepoints = {128333},
	},
	["hindu_temple"] = {
		names = {},
		codepoints = {128725},
	},
	["kaaba"] = {
		names = {},
		codepoints = {128331},
	},
	["shinto_shrine"] = {
		names = {},
		codepoints = {9961},
	},
	["railway_track"] = {
		names = {"railroad_track"},
		codepoints = {128740},
	},
	["motorway"] = {
		names = {},
		codepoints = {128739},
	},
	["japan"] = {
		names = {"map_of_japan"},
		codepoints = {128510},
	},
	["rice_scene"] = {
		names = {},
		codepoints = {127889},
	},
	["park"] = {
		names = {"national_park"},
		codepoints = {127966},
	},
	["sunrise"] = {
		names = {},
		codepoints = {127749},
	},
	["sunrise_over_mountains"] = {
		names = {},
		codepoints = {127748},
	},
	["stars"] = {
		names = {"shooting_star"},
		codepoints = {127776},
	},
	["sparkler"] = {
		names = {},
		codepoints = {127879},
	},
	["fireworks"] = {
		names = {},
		codepoints = {127878},
	},
	["city_sunset"] = {
		names = {"city_sunrise", "sunset"},
		codepoints = {127751},
	},
	["city_dusk"] = {
		names = {},
		codepoints = {127750},
	},
	["cityscape"] = {
		names = {},
		codepoints = {127961},
	},
	["night_with_stars"] = {
		names = {},
		codepoints = {127747},
	},
	["milky_way"] = {
		names = {},
		codepoints = {127756},
	},
	["bridge_at_night"] = {
		names = {},
		codepoints = {127753},
	},
	["foggy"] = {
		names = {},
		codepoints = {127745},
	},
	["watch"] = {
		names = {},
		codepoints = {8986},
	},
	["mobile_phone"] = {
		names = {"iphone"},
		codepoints = {128241},
	},
	["calling"] = {
		names = {},
		codepoints = {128242},
	},
	["computer"] = {
		names = {},
		codepoints = {128187},
	},
	["keyboard"] = {
		names = {},
		codepoints = {9000},
	},
	["desktop"] = {
		names = {"desktop_computer"},
		codepoints = {128421},
	},
	["printer"] = {
		names = {},
		codepoints = {128424},
	},
	["mouse_three_button"] = {
		names = {"three_button_mouse"},
		codepoints = {128433},
	},
	["trackball"] = {
		names = {},
		codepoints = {128434},
	},
	["joystick"] = {
		names = {},
		codepoints = {128377},
	},
	["compression"] = {
		names = {"clamp"},
		codepoints = {128476},
	},
	["minidisc"] = {
		names = {"computer_disk"},
		codepoints = {128189},
	},
	["floppy_disk"] = {
		names = {},
		codepoints = {128190},
	},
	["cd"] = {
		names = {"optical_disk"},
		codepoints = {128191},
	},
	["dvd"] = {
		names = {},
		codepoints = {128192},
	},
	["vhs"] = {
		names = {"videocassette"},
		codepoints = {128252},
	},
	["camera"] = {
		names = {},
		codepoints = {128247},
	},
	["camera_with_flash"] = {
		names = {},
		codepoints = {128248},
	},
	["video_camera"] = {
		names = {},
		codepoints = {128249},
	},
	["movie_camera"] = {
		names = {},
		codepoints = {127909},
	},
	["projector"] = {
		names = {"film_projector"},
		codepoints = {128253},
	},
	["film_frames"] = {
		names = {},
		codepoints = {127902},
	},
	["telephone_receiver"] = {
		names = {},
		codepoints = {128222},
	},
	["telephone"] = {
		names = {},
		codepoints = {9742},
	},
	["pager"] = {
		names = {},
		codepoints = {128223},
	},
	["fax"] = {
		names = {"fax_machine"},
		codepoints = {128224},
	},
	["tv"] = {
		names = {"television"},
		codepoints = {128250},
	},
	["radio"] = {
		names = {},
		codepoints = {128251},
	},
	["microphone2"] = {
		names = {"studio_microphone"},
		codepoints = {127897},
	},
	["level_slider"] = {
		names = {},
		codepoints = {127898},
	},
	["control_knobs"] = {
		names = {},
		codepoints = {127899},
	},
	["compass"] = {
		names = {},
		codepoints = {129517},
	},
	["stopwatch"] = {
		names = {},
		codepoints = {9201},
	},
	["timer"] = {
		names = {"timer_clock"},
		codepoints = {9202},
	},
	["alarm_clock"] = {
		names = {},
		codepoints = {9200},
	},
	["clock"] = {
		names = {"mantlepiece_clock"},
		codepoints = {128368},
	},
	["hourglass"] = {
		names = {},
		codepoints = {8987},
	},
	["hourglass_flowing_sand"] = {
		names = {},
		codepoints = {9203},
	},
	["satellite"] = {
		names = {},
		codepoints = {128225},
	},
	["battery"] = {
		names = {},
		codepoints = {128267},
	},
	["low_battery"] = {
		names = {},
		codepoints = {129707},
	},
	["electric_plug"] = {
		names = {},
		codepoints = {128268},
	},
	["bulb"] = {
		names = {"light_bulb"},
		codepoints = {128161},
	},
	["flashlight"] = {
		names = {},
		codepoints = {128294},
	},
	["candle"] = {
		names = {},
		codepoints = {128367},
	},
	["diya_lamp"] = {
		names = {},
		codepoints = {129684},
	},
	["fire_extinguisher"] = {
		names = {},
		codepoints = {129519},
	},
	["oil"] = {
		names = {"oil_drum"},
		codepoints = {128738},
	},
	["money_with_wings"] = {
		names = {},
		codepoints = {128184},
	},
	["dollar"] = {
		names = {},
		codepoints = {128181},
	},
	["yen"] = {
		names = {"yen_banknote"},
		codepoints = {128180},
	},
	["euro"] = {
		names = {"euro_banknote"},
		codepoints = {128182},
	},
	["pound"] = {
		names = {},
		codepoints = {128183},
	},
	["coin"] = {
		names = {},
		codepoints = {129689},
	},
	["moneybag"] = {
		names = {"money_bag"},
		codepoints = {128176},
	},
	["credit_card"] = {
		names = {},
		codepoints = {128179},
	},
	["identification_card"] = {
		names = {},
		codepoints = {129706},
	},
	["gem"] = {
		names = {"gem_stone"},
		codepoints = {128142},
	},
	["treasure_chest"] = {
		names = {},
		codepoints = {129678},
	},
	["scales"] = {
		names = {"balance_scale"},
		codepoints = {9878},
	},
	["ladder"] = {
		names = {},
		codepoints = {129692},
	},
	["toolbox"] = {
		names = {},
		codepoints = {129520},
	},
	["screwdriver"] = {
		names = {},
		codepoints = {129691},
	},
	["wrench"] = {
		names = {},
		codepoints = {128295},
	},
	["hammer"] = {
		names = {},
		codepoints = {128296},
	},
	["hammer_pick"] = {
		names = {"hammer_and_pick"},
		codepoints = {9874},
	},
	["tools"] = {
		names = {"hammer_and_wrench"},
		codepoints = {128736},
	},
	["pick"] = {
		names = {},
		codepoints = {9935},
	},
	["shovel"] = {
		names = {},
		codepoints = {129679},
	},
	["carpentry_saw"] = {
		names = {},
		codepoints = {129690},
	},
	["nut_and_bolt"] = {
		names = {},
		codepoints = {128297},
	},
	["gear"] = {
		names = {},
		codepoints = {9881},
	},
	["mouse_trap"] = {
		names = {},
		codepoints = {129700},
	},
	["bricks"] = {
		names = {"brick"},
		codepoints = {129521},
	},
	["chains"] = {
		names = {},
		codepoints = {9939},
	},
	["broken_chain"] = {
		names = {},
		codepoints = {9939, 65039, 8205, 128165},
	},
	["magnet"] = {
		names = {},
		codepoints = {129522},
	},
	["gun"] = {
		names = {"pistol"},
		codepoints = {128299},
	},
	["bomb"] = {
		names = {},
		codepoints = {128163},
	},
	["firecracker"] = {
		names = {},
		codepoints = {129512},
	},
	["axe"] = {
		names = {},
		codepoints = {129683},
	},
	["knife"] = {
		names = {"kitchen_knife"},
		codepoints = {128298},
	},
	["dagger"] = {
		names = {"dagger_knife"},
		codepoints = {128481},
	},
	["crossed_swords"] = {
		names = {},
		codepoints = {9876},
	},
	["shield"] = {
		names = {},
		codepoints = {128737},
	},
	["smoking"] = {
		names = {"cigarette"},
		codepoints = {128684},
	},
	["coffin"] = {
		names = {},
		codepoints = {9904},
	},
	["headstone"] = {
		names = {},
		codepoints = {129702},
	},
	["urn"] = {
		names = {"funeral_urn"},
		codepoints = {9905},
	},
	["amphora"] = {
		names = {},
		codepoints = {127994},
	},
	["crystal_ball"] = {
		names = {},
		codepoints = {128302},
	},
	["prayer_beads"] = {
		names = {},
		codepoints = {128255},
	},
	["nazar_amulet"] = {
		names = {},
		codepoints = {129535},
	},
	["hamsa"] = {
		names = {},
		codepoints = {129708},
	},
	["barber"] = {
		names = {"barber_pole"},
		codepoints = {128136},
	},
	["alembic"] = {
		names = {},
		codepoints = {9879},
	},
	["telescope"] = {
		names = {},
		codepoints = {128301},
	},
	["microscope"] = {
		names = {},
		codepoints = {128300},
	},
	["hole"] = {
		names = {},
		codepoints = {128371},
	},
	["x_ray"] = {
		names = {},
		codepoints = {129659},
	},
	["adhesive_bandage"] = {
		names = {},
		codepoints = {129657},
	},
	["stethoscope"] = {
		names = {},
		codepoints = {129658},
	},
	["pill"] = {
		names = {},
		codepoints = {128138},
	},
	["syringe"] = {
		names = {},
		codepoints = {128137},
	},
	["drop_of_blood"] = {
		names = {},
		codepoints = {129656},
	},
	["dna"] = {
		names = {},
		codepoints = {129516},
	},
	["microbe"] = {
		names = {},
		codepoints = {129440},
	},
	["petri_dish"] = {
		names = {},
		codepoints = {129515},
	},
	["test_tube"] = {
		names = {},
		codepoints = {129514},
	},
	["thermometer"] = {
		names = {},
		codepoints = {127777},
	},
	["broom"] = {
		names = {},
		codepoints = {129529},
	},
	["plunger"] = {
		names = {},
		codepoints = {129696},
	},
	["basket"] = {
		names = {},
		codepoints = {129530},
	},
	["roll_of_paper"] = {
		names = {},
		codepoints = {129531},
	},
	["toilet"] = {
		names = {},
		codepoints = {128701},
	},
	["potable_water"] = {
		names = {},
		codepoints = {128688},
	},
	["shower"] = {
		names = {},
		codepoints = {128703},
	},
	["bathtub"] = {
		names = {},
		codepoints = {128705},
	},
	["bath"] = {
		names = {},
		codepoints = {128704},
	},
	["soap"] = {
		names = {},
		codepoints = {129532},
	},
	["toothbrush"] = {
		names = {},
		codepoints = {129701},
	},
	["razor"] = {
		names = {},
		codepoints = {129682},
	},
	["hair_pick"] = {
		names = {},
		codepoints = {129710},
	},
	["sponge"] = {
		names = {},
		codepoints = {129533},
	},
	["bucket"] = {
		names = {},
		codepoints = {129699},
	},
	["squeeze_bottle"] = {
		names = {"lotion_bottle"},
		codepoints = {129524},
	},
	["bellhop"] = {
		names = {"bellhop_bell"},
		codepoints = {128718},
	},
	["key"] = {
		names = {},
		codepoints = {128273},
	},
	["key2"] = {
		names = {"old_key"},
		codepoints = {128477},
	},
	["door"] = {
		names = {},
		codepoints = {128682},
	},
	["chair"] = {
		names = {},
		codepoints = {129681},
	},
	["couch"] = {
		names = {"couch_and_lamp"},
		codepoints = {128715},
	},
	["bed"] = {
		names = {},
		codepoints = {128719},
	},
	["sleeping_accommodation"] = {
		names = {"person_in_bed"},
		codepoints = {128716},
	},
	["teddy_bear"] = {
		names = {},
		codepoints = {129528},
	},
	["nesting_dolls"] = {
		names = {},
		codepoints = {129670},
	},
	["frame_photo"] = {
		names = {"frame_with_picture"},
		codepoints = {128444},
	},
	["mirror"] = {
		names = {},
		codepoints = {129694},
	},
	["window"] = {
		names = {},
		codepoints = {129695},
	},
	["shopping_bags"] = {
		names = {},
		codepoints = {128717},
	},
	["shopping_cart"] = {
		names = {"shopping_trolley"},
		codepoints = {128722},
	},
	["gift"] = {
		names = {"wrapped_gift"},
		codepoints = {127873},
	},
	["balloon"] = {
		names = {},
		codepoints = {127880},
	},
	["flags"] = {
		names = {"carp_streamer"},
		codepoints = {127887},
	},
	["ribbon"] = {
		names = {},
		codepoints = {127872},
	},
	["magic_wand"] = {
		names = {},
		codepoints = {129668},
	},
	["piñata"] = {
		names = {"pinata"},
		codepoints = {129669},
	},
	["confetti_ball"] = {
		names = {},
		codepoints = {127882},
	},
	["tada"] = {
		names = {"party_popper"},
		codepoints = {127881},
	},
	["dolls"] = {
		names = {},
		codepoints = {127886},
	},
	["folding_hand_fan"] = {
		names = {},
		codepoints = {129709},
	},
	["izakaya_lantern"] = {
		names = {},
		codepoints = {127982},
	},
	["wind_chime"] = {
		names = {},
		codepoints = {127888},
	},
	["mirror_ball"] = {
		names = {},
		codepoints = {129705},
	},
	["red_envelope"] = {
		names = {},
		codepoints = {129511},
	},
	["envelope"] = {
		names = {},
		codepoints = {9993},
	},
	["envelope_with_arrow"] = {
		names = {},
		codepoints = {128233},
	},
	["incoming_envelope"] = {
		names = {},
		codepoints = {128232},
	},
	["e_mail"] = {
		names = {"email"},
		codepoints = {128231},
	},
	["love_letter"] = {
		names = {},
		codepoints = {128140},
	},
	["inbox_tray"] = {
		names = {},
		codepoints = {128229},
	},
	["outbox_tray"] = {
		names = {},
		codepoints = {128228},
	},
	["package"] = {
		names = {},
		codepoints = {128230},
	},
	["label"] = {
		names = {},
		codepoints = {127991},
	},
	["placard"] = {
		names = {},
		codepoints = {129703},
	},
	["mailbox_closed"] = {
		names = {},
		codepoints = {128234},
	},
	["mailbox"] = {
		names = {},
		codepoints = {128235},
	},
	["mailbox_with_mail"] = {
		names = {},
		codepoints = {128236},
	},
	["mailbox_with_no_mail"] = {
		names = {},
		codepoints = {128237},
	},
	["postbox"] = {
		names = {},
		codepoints = {128238},
	},
	["postal_horn"] = {
		names = {},
		codepoints = {128239},
	},
	["scroll"] = {
		names = {},
		codepoints = {128220},
	},
	["page_with_curl"] = {
		names = {},
		codepoints = {128195},
	},
	["page_facing_up"] = {
		names = {},
		codepoints = {128196},
	},
	["bookmark_tabs"] = {
		names = {},
		codepoints = {128209},
	},
	["receipt"] = {
		names = {},
		codepoints = {129534},
	},
	["bar_chart"] = {
		names = {},
		codepoints = {128202},
	},
	["chart_with_upwards_trend"] = {
		names = {},
		codepoints = {128200},
	},
	["chart_with_downwards_trend"] = {
		names = {},
		codepoints = {128201},
	},
	["notepad_spiral"] = {
		names = {"spiral_note_pad"},
		codepoints = {128466},
	},
	["calendar_spiral"] = {
		names = {"spiral_calendar_pad"},
		codepoints = {128467},
	},
	["calendar"] = {
		names = {},
		codepoints = {128198},
	},
	["date"] = {
		names = {},
		codepoints = {128197},
	},
	["wastebasket"] = {
		names = {},
		codepoints = {128465},
	},
	["card_index"] = {
		names = {},
		codepoints = {128199},
	},
	["card_box"] = {
		names = {"card_file_box"},
		codepoints = {128451},
	},
	["ballot_box"] = {
		names = {"ballot_box_with_ballot"},
		codepoints = {128499},
	},
	["file_cabinet"] = {
		names = {},
		codepoints = {128452},
	},
	["clipboard"] = {
		names = {},
		codepoints = {128203},
	},
	["file_folder"] = {
		names = {},
		codepoints = {128193},
	},
	["open_file_folder"] = {
		names = {},
		codepoints = {128194},
	},
	["dividers"] = {
		names = {"card_index_dividers"},
		codepoints = {128450},
	},
	["newspaper2"] = {
		names = {"rolled_up_newspaper"},
		codepoints = {128478},
	},
	["newspaper"] = {
		names = {},
		codepoints = {128240},
	},
	["notebook"] = {
		names = {},
		codepoints = {128211},
	},
	["notebook_with_decorative_cover"] = {
		names = {},
		codepoints = {128212},
	},
	["ledger"] = {
		names = {},
		codepoints = {128210},
	},
	["closed_book"] = {
		names = {},
		codepoints = {128213},
	},
	["green_book"] = {
		names = {},
		codepoints = {128215},
	},
	["blue_book"] = {
		names = {},
		codepoints = {128216},
	},
	["orange_book"] = {
		names = {},
		codepoints = {128217},
	},
	["books"] = {
		names = {},
		codepoints = {128218},
	},
	["book"] = {
		names = {"open_book"},
		codepoints = {128214},
	},
	["bookmark"] = {
		names = {},
		codepoints = {128278},
	},
	["safety_pin"] = {
		names = {},
		codepoints = {129527},
	},
	["link"] = {
		names = {},
		codepoints = {128279},
	},
	["paperclip"] = {
		names = {},
		codepoints = {128206},
	},
	["paperclips"] = {
		names = {"linked_paperclips"},
		codepoints = {128391},
	},
	["triangular_ruler"] = {
		names = {},
		codepoints = {128208},
	},
	["straight_ruler"] = {
		names = {},
		codepoints = {128207},
	},
	["abacus"] = {
		names = {},
		codepoints = {129518},
	},
	["pushpin"] = {
		names = {},
		codepoints = {128204},
	},
	["round_pushpin"] = {
		names = {},
		codepoints = {128205},
	},
	["scissors"] = {
		names = {},
		codepoints = {9986},
	},
	["pen_ballpoint"] = {
		names = {"lower_left_ballpoint_pen", "pen"},
		codepoints = {128394},
	},
	["pen_fountain"] = {
		names = {"lower_left_fountain_pen", "fountain_pen"},
		codepoints = {128395},
	},
	["black_nib"] = {
		names = {},
		codepoints = {10002},
	},
	["paintbrush"] = {
		names = {"lower_left_paintbrush"},
		codepoints = {128396},
	},
	["crayon"] = {
		names = {"lower_left_crayon"},
		codepoints = {128397},
	},
	["pencil"] = {
		names = {"memo"},
		codepoints = {128221},
	},
	["pencil2"] = {
		names = {},
		codepoints = {9999},
	},
	["mag"] = {
		names = {},
		codepoints = {128269},
	},
	["mag_right"] = {
		names = {},
		codepoints = {128270},
	},
	["lock_with_ink_pen"] = {
		names = {},
		codepoints = {128271},
	},
	["closed_lock_with_key"] = {
		names = {},
		codepoints = {128272},
	},
	["lock"] = {
		names = {"locked"},
		codepoints = {128274},
	},
	["unlock"] = {
		names = {"unlocked"},
		codepoints = {128275},
	},
	["pink_heart"] = {
		names = {},
		codepoints = {129655},
	},
	["heart"] = {
		names = {"red_heart"},
		codepoints = {10084},
	},
	["orange_heart"] = {
		names = {},
		codepoints = {129505},
	},
	["yellow_heart"] = {
		names = {},
		codepoints = {128155},
	},
	["green_heart"] = {
		names = {},
		codepoints = {128154},
	},
	["light_blue_heart"] = {
		names = {},
		codepoints = {129653},
	},
	["blue_heart"] = {
		names = {},
		codepoints = {128153},
	},
	["purple_heart"] = {
		names = {},
		codepoints = {128156},
	},
	["black_heart"] = {
		names = {},
		codepoints = {128420},
	},
	["grey_heart"] = {
		names = {},
		codepoints = {129654},
	},
	["white_heart"] = {
		names = {},
		codepoints = {129293},
	},
	["brown_heart"] = {
		names = {},
		codepoints = {129294},
	},
	["broken_heart"] = {
		names = {},
		codepoints = {128148},
	},
	["heart_exclamation"] = {
		names = {"heavy_heart_exclamation_mark_ornament"},
		codepoints = {10083},
	},
	["two_hearts"] = {
		names = {},
		codepoints = {128149},
	},
	["revolving_hearts"] = {
		names = {},
		codepoints = {128158},
	},
	["heartbeat"] = {
		names = {"beating_heart"},
		codepoints = {128147},
	},
	["heartpulse"] = {
		names = {"growing_heart"},
		codepoints = {128151},
	},
	["sparkling_heart"] = {
		names = {},
		codepoints = {128150},
	},
	["cupid"] = {
		names = {},
		codepoints = {128152},
	},
	["gift_heart"] = {
		names = {},
		codepoints = {128157},
	},
	["mending_heart"] = {
		names = {},
		codepoints = {10084, 65039, 8205, 129657},
	},
	["heart_on_fire"] = {
		names = {},
		codepoints = {10084, 65039, 8205, 128293},
	},
	["heart_decoration"] = {
		names = {},
		codepoints = {128159},
	},
	["peace"] = {
		names = {"peace_symbol"},
		codepoints = {9774},
	},
	["cross"] = {
		names = {"latin_cross"},
		codepoints = {10013},
	},
	["star_and_crescent"] = {
		names = {},
		codepoints = {9770},
	},
	["om_symbol"] = {
		names = {},
		codepoints = {128329},
	},
	["wheel_of_dharma"] = {
		names = {},
		codepoints = {9784},
	},
	["khanda"] = {
		names = {},
		codepoints = {129711},
	},
	["star_of_david"] = {
		names = {},
		codepoints = {10017},
	},
	["six_pointed_star"] = {
		names = {},
		codepoints = {128303},
	},
	["menorah"] = {
		names = {},
		codepoints = {128334},
	},
	["yin_yang"] = {
		names = {},
		codepoints = {9775},
	},
	["orthodox_cross"] = {
		names = {},
		codepoints = {9766},
	},
	["place_of_worship"] = {
		names = {"worship_symbol"},
		codepoints = {128720},
	},
	["ophiuchus"] = {
		names = {},
		codepoints = {9934},
	},
	["aries"] = {
		names = {},
		codepoints = {9800},
	},
	["taurus"] = {
		names = {},
		codepoints = {9801},
	},
	["gemini"] = {
		names = {},
		codepoints = {9802},
	},
	["cancer"] = {
		names = {},
		codepoints = {9803},
	},
	["leo"] = {
		names = {},
		codepoints = {9804},
	},
	["virgo"] = {
		names = {},
		codepoints = {9805},
	},
	["libra"] = {
		names = {},
		codepoints = {9806},
	},
	["scorpius"] = {
		names = {"scorpio"},
		codepoints = {9807},
	},
	["sagittarius"] = {
		names = {},
		codepoints = {9808},
	},
	["capricorn"] = {
		names = {},
		codepoints = {9809},
	},
	["aquarius"] = {
		names = {},
		codepoints = {9810},
	},
	["pisces"] = {
		names = {},
		codepoints = {9811},
	},
	["id"] = {
		names = {},
		codepoints = {127380},
	},
	["atom"] = {
		names = {"atom_symbol"},
		codepoints = {9883},
	},
	["accept"] = {
		names = {},
		codepoints = {127569},
	},
	["radioactive"] = {
		names = {"radioactive_sign"},
		codepoints = {9762},
	},
	["biohazard"] = {
		names = {"biohazard_sign"},
		codepoints = {9763},
	},
	["mobile_phone_off"] = {
		names = {},
		codepoints = {128244},
	},
	["vibration_mode"] = {
		names = {},
		codepoints = {128243},
	},
	["u6709"] = {
		names = {},
		codepoints = {127542},
	},
	["u7121"] = {
		names = {},
		codepoints = {127514},
	},
	["u7533"] = {
		names = {},
		codepoints = {127544},
	},
	["u55b6"] = {
		names = {},
		codepoints = {127546},
	},
	["u6708"] = {
		names = {},
		codepoints = {127543},
	},
	["eight_pointed_black_star"] = {
		names = {},
		codepoints = {10036},
	},
	["vs"] = {
		names = {},
		codepoints = {127386},
	},
	["white_flower"] = {
		names = {},
		codepoints = {128174},
	},
	["ideograph_advantage"] = {
		names = {},
		codepoints = {127568},
	},
	["secret"] = {
		names = {},
		codepoints = {12953},
	},
	["congratulations"] = {
		names = {},
		codepoints = {12951},
	},
	["u5408"] = {
		names = {},
		codepoints = {127540},
	},
	["u6e80"] = {
		names = {},
		codepoints = {127541},
	},
	["u5272"] = {
		names = {},
		codepoints = {127545},
	},
	["u7981"] = {
		names = {},
		codepoints = {127538},
	},
	["a"] = {
		names = {},
		codepoints = {127344},
	},
	["b"] = {
		names = {},
		codepoints = {127345},
	},
	["ab"] = {
		names = {},
		codepoints = {127374},
	},
	["cl"] = {
		names = {},
		codepoints = {127377},
	},
	["o2"] = {
		names = {},
		codepoints = {127358},
	},
	["sos"] = {
		names = {},
		codepoints = {127384},
	},
	["x"] = {
		names = {"cross_mark"},
		codepoints = {10060},
	},
	["o"] = {
		names = {},
		codepoints = {11093},
	},
	["octagonal_sign"] = {
		names = {"stop_sign"},
		codepoints = {128721},
	},
	["no_entry"] = {
		names = {},
		codepoints = {9940},
	},
	["name_badge"] = {
		names = {},
		codepoints = {128219},
	},
	["no_entry_sign"] = {
		names = {"prohibited"},
		codepoints = {128683},
	},
	["100"] = {
		names = {},
		codepoints = {128175},
	},
	["anger"] = {
		names = {},
		codepoints = {128162},
	},
	["hotsprings"] = {
		names = {"hot_springs"},
		codepoints = {9832},
	},
	["no_pedestrians"] = {
		names = {},
		codepoints = {128695},
	},
	["do_not_litter"] = {
		names = {"no_littering"},
		codepoints = {128687},
	},
	["no_bicycles"] = {
		names = {},
		codepoints = {128691},
	},
	["non_potable_water"] = {
		names = {},
		codepoints = {128689},
	},
	["underage"] = {
		names = {},
		codepoints = {128286},
	},
	["no_mobile_phones"] = {
		names = {},
		codepoints = {128245},
	},
	["no_smoking"] = {
		names = {},
		codepoints = {128685},
	},
	["exclamation"] = {
		names = {},
		codepoints = {10071},
	},
	["grey_exclamation"] = {
		names = {},
		codepoints = {10069},
	},
	["question"] = {
		names = {"question_mark"},
		codepoints = {10067},
	},
	["grey_question"] = {
		names = {},
		codepoints = {10068},
	},
	["bangbang"] = {
		names = {},
		codepoints = {8252},
	},
	["interrobang"] = {
		names = {},
		codepoints = {8265},
	},
	["low_brightness"] = {
		names = {},
		codepoints = {128261},
	},
	["high_brightness"] = {
		names = {},
		codepoints = {128262},
	},
	["part_alternation_mark"] = {
		names = {},
		codepoints = {12349},
	},
	["warning"] = {
		names = {},
		codepoints = {9888},
	},
	["children_crossing"] = {
		names = {},
		codepoints = {128696},
	},
	["trident"] = {
		names = {},
		codepoints = {128305},
	},
	["fleur_de_lis"] = {
		names = {},
		codepoints = {9884},
	},
	["beginner"] = {
		names = {},
		codepoints = {128304},
	},
	["recycle"] = {
		names = {},
		codepoints = {9851},
	},
	["white_check_mark"] = {
		names = {},
		codepoints = {9989},
	},
	["u6307"] = {
		names = {},
		codepoints = {127535},
	},
	["chart"] = {
		names = {},
		codepoints = {128185},
	},
	["sparkle"] = {
		names = {},
		codepoints = {10055},
	},
	["eight_spoked_asterisk"] = {
		names = {},
		codepoints = {10035},
	},
	["negative_squared_cross_mark"] = {
		names = {},
		codepoints = {10062},
	},
	["globe_with_meridians"] = {
		names = {},
		codepoints = {127760},
	},
	["diamond_shape_with_a_dot_inside"] = {
		names = {},
		codepoints = {128160},
	},
	["m"] = {
		names = {"circled_m"},
		codepoints = {9410},
	},
	["cyclone"] = {
		names = {},
		codepoints = {127744},
	},
	["zzz"] = {
		names = {},
		codepoints = {128164},
	},
	["atm"] = {
		names = {},
		codepoints = {127975},
	},
	["wc"] = {
		names = {"water_closet"},
		codepoints = {128702},
	},
	["wheelchair"] = {
		names = {},
		codepoints = {9855},
	},
	["parking"] = {
		names = {},
		codepoints = {127359},
	},
	["elevator"] = {
		names = {},
		codepoints = {128727},
	},
	["u7a7a"] = {
		names = {},
		codepoints = {127539},
	},
	["sa"] = {
		names = {},
		codepoints = {127490},
	},
	["passport_control"] = {
		names = {},
		codepoints = {128706},
	},
	["customs"] = {
		names = {},
		codepoints = {128707},
	},
	["baggage_claim"] = {
		names = {},
		codepoints = {128708},
	},
	["left_luggage"] = {
		names = {},
		codepoints = {128709},
	},
	["wireless"] = {
		names = {},
		codepoints = {128732},
	},
	["mens"] = {
		names = {"mens_room"},
		codepoints = {128697},
	},
	["womens"] = {
		names = {"womens_room"},
		codepoints = {128698},
	},
	["baby_symbol"] = {
		names = {},
		codepoints = {128700},
	},
	["restroom"] = {
		names = {},
		codepoints = {128699},
	},
	["put_litter_in_its_place"] = {
		names = {},
		codepoints = {128686},
	},
	["cinema"] = {
		names = {},
		codepoints = {127910},
	},
	["signal_strength"] = {
		names = {"antenna_bars"},
		codepoints = {128246},
	},
	["koko"] = {
		names = {},
		codepoints = {127489},
	},
	["symbols"] = {
		names = {"input_symbols"},
		codepoints = {128291},
	},
	["information_source"] = {
		names = {"information"},
		codepoints = {8505},
	},
	["abc"] = {
		names = {},
		codepoints = {128292},
	},
	["abcd"] = {
		names = {},
		codepoints = {128289},
	},
	["capital_abcd"] = {
		names = {},
		codepoints = {128288},
	},
	["ng"] = {
		names = {},
		codepoints = {127382},
	},
	["ok"] = {
		names = {},
		codepoints = {127383},
	},
	["up"] = {
		names = {},
		codepoints = {127385},
	},
	["cool"] = {
		names = {},
		codepoints = {127378},
	},
	["new"] = {
		names = {},
		codepoints = {127381},
	},
	["free"] = {
		names = {},
		codepoints = {127379},
	},
	["zero"] = {
		names = {"number_0"},
		codepoints = {48, 8419},
	},
	["one"] = {
		names = {"number_1"},
		codepoints = {49, 8419},
	},
	["two"] = {
		names = {"number_2"},
		codepoints = {50, 8419},
	},
	["three"] = {
		names = {"number_3"},
		codepoints = {51, 8419},
	},
	["four"] = {
		names = {"number_4"},
		codepoints = {52, 8419},
	},
	["five"] = {
		names = {"number_5"},
		codepoints = {53, 8419},
	},
	["six"] = {
		names = {"number_6"},
		codepoints = {54, 8419},
	},
	["seven"] = {
		names = {"number_7"},
		codepoints = {55, 8419},
	},
	["eight"] = {
		names = {"number_8"},
		codepoints = {56, 8419},
	},
	["nine"] = {
		names = {"number_9"},
		codepoints = {57, 8419},
	},
	["keycap_ten"] = {
		names = {"number_10"},
		codepoints = {128287},
	},
	["1234"] = {
		names = {"input_numbers"},
		codepoints = {128290},
	},
	["hash"] = {
		names = {},
		codepoints = {35, 8419},
	},
	["asterisk"] = {
		names = {"keycap_asterisk"},
		codepoints = {42, 8419},
	},
	["eject"] = {
		names = {"eject_symbol"},
		codepoints = {9167},
	},
	["arrow_forward"] = {
		names = {},
		codepoints = {9654},
	},
	["pause_button"] = {
		names = {"double_vertical_bar"},
		codepoints = {9208},
	},
	["play_pause"] = {
		names = {},
		codepoints = {9199},
	},
	["stop_button"] = {
		names = {},
		codepoints = {9209},
	},
	["record_button"] = {
		names = {},
		codepoints = {9210},
	},
	["track_next"] = {
		names = {"next_track"},
		codepoints = {9197},
	},
	["track_previous"] = {
		names = {"previous_track"},
		codepoints = {9198},
	},
	["fast_forward"] = {
		names = {},
		codepoints = {9193},
	},
	["rewind"] = {
		names = {},
		codepoints = {9194},
	},
	["arrow_double_up"] = {
		names = {},
		codepoints = {9195},
	},
	["arrow_double_down"] = {
		names = {},
		codepoints = {9196},
	},
	["arrow_backward"] = {
		names = {},
		codepoints = {9664},
	},
	["arrow_up_small"] = {
		names = {},
		codepoints = {128316},
	},
	["arrow_down_small"] = {
		names = {},
		codepoints = {128317},
	},
	["arrow_right"] = {
		names = {"right_arrow"},
		codepoints = {10145},
	},
	["arrow_left"] = {
		names = {"left_arrow"},
		codepoints = {11013},
	},
	["arrow_up"] = {
		names = {"up_arrow"},
		codepoints = {11014},
	},
	["arrow_down"] = {
		names = {"down_arrow"},
		codepoints = {11015},
	},
	["arrow_upper_right"] = {
		names = {},
		codepoints = {8599},
	},
	["arrow_lower_right"] = {
		names = {},
		codepoints = {8600},
	},
	["arrow_lower_left"] = {
		names = {},
		codepoints = {8601},
	},
	["arrow_upper_left"] = {
		names = {"up_left_arrow"},
		codepoints = {8598},
	},
	["arrow_up_down"] = {
		names = {"up_down_arrow"},
		codepoints = {8597},
	},
	["left_right_arrow"] = {
		names = {},
		codepoints = {8596},
	},
	["arrow_right_hook"] = {
		names = {},
		codepoints = {8618},
	},
	["leftwards_arrow_with_hook"] = {
		names = {},
		codepoints = {8617},
	},
	["arrow_heading_up"] = {
		names = {},
		codepoints = {10548},
	},
	["arrow_heading_down"] = {
		names = {},
		codepoints = {10549},
	},
	["twisted_rightwards_arrows"] = {
		names = {},
		codepoints = {128256},
	},
	["repeat"] = {
		names = {},
		codepoints = {128257},
	},
	["repeat_one"] = {
		names = {},
		codepoints = {128258},
	},
	["arrows_counterclockwise"] = {
		names = {},
		codepoints = {128260},
	},
	["arrows_clockwise"] = {
		names = {},
		codepoints = {128259},
	},
	["musical_note"] = {
		names = {},
		codepoints = {127925},
	},
	["notes"] = {
		names = {"musical_notes"},
		codepoints = {127926},
	},
	["heavy_plus_sign"] = {
		names = {},
		codepoints = {10133},
	},
	["heavy_minus_sign"] = {
		names = {},
		codepoints = {10134},
	},
	["heavy_division_sign"] = {
		names = {},
		codepoints = {10135},
	},
	["heavy_multiplication_x"] = {
		names = {},
		codepoints = {10006},
	},
	["heavy_equals_sign"] = {
		names = {},
		codepoints = {129008},
	},
	["infinity"] = {
		names = {},
		codepoints = {9854},
	},
	["heavy_dollar_sign"] = {
		names = {},
		codepoints = {128178},
	},
	["currency_exchange"] = {
		names = {},
		codepoints = {128177},
	},
	["tm"] = {
		names = {"trade_mark"},
		codepoints = {8482},
	},
	["copyright"] = {
		names = {"c"},
		codepoints = {169},
	},
	["registered"] = {
		names = {"r"},
		codepoints = {174},
	},
	["wavy_dash"] = {
		names = {},
		codepoints = {12336},
	},
	["curly_loop"] = {
		names = {},
		codepoints = {10160},
	},
	["loop"] = {
		names = {},
		codepoints = {10175},
	},
	["end"] = {
		names = {"end_arrow"},
		codepoints = {128282},
	},
	["back"] = {
		names = {"back_arrow"},
		codepoints = {128281},
	},
	["on"] = {
		names = {"on_arrow"},
		codepoints = {128283},
	},
	["top"] = {
		names = {"top_arrow"},
		codepoints = {128285},
	},
	["soon"] = {
		names = {"soon_arrow"},
		codepoints = {128284},
	},
	["heavy_check_mark"] = {
		names = {"check_mark"},
		codepoints = {10004},
	},
	["ballot_box_with_check"] = {
		names = {},
		codepoints = {9745},
	},
	["radio_button"] = {
		names = {},
		codepoints = {128280},
	},
	["white_circle"] = {
		names = {},
		codepoints = {9898},
	},
	["black_circle"] = {
		names = {},
		codepoints = {9899},
	},
	["red_circle"] = {
		names = {},
		codepoints = {128308},
	},
	["blue_circle"] = {
		names = {},
		codepoints = {128309},
	},
	["brown_circle"] = {
		names = {},
		codepoints = {128996},
	},
	["purple_circle"] = {
		names = {},
		codepoints = {128995},
	},
	["green_circle"] = {
		names = {},
		codepoints = {128994},
	},
	["yellow_circle"] = {
		names = {},
		codepoints = {128993},
	},
	["orange_circle"] = {
		names = {},
		codepoints = {128992},
	},
	["small_red_triangle"] = {
		names = {},
		codepoints = {128314},
	},
	["small_red_triangle_down"] = {
		names = {},
		codepoints = {128315},
	},
	["small_orange_diamond"] = {
		names = {},
		codepoints = {128312},
	},
	["small_blue_diamond"] = {
		names = {},
		codepoints = {128313},
	},
	["large_orange_diamond"] = {
		names = {},
		codepoints = {128310},
	},
	["large_blue_diamond"] = {
		names = {},
		codepoints = {128311},
	},
	["white_square_button"] = {
		names = {},
		codepoints = {128307},
	},
	["black_square_button"] = {
		names = {},
		codepoints = {128306},
	},
	["black_small_square"] = {
		names = {},
		codepoints = {9642},
	},
	["white_small_square"] = {
		names = {},
		codepoints = {9643},
	},
	["black_medium_small_square"] = {
		names = {},
		codepoints = {9726},
	},
	["white_medium_small_square"] = {
		names = {},
		codepoints = {9725},
	},
	["black_medium_square"] = {
		names = {},
		codepoints = {9724},
	},
	["white_medium_square"] = {
		names = {},
		codepoints = {9723},
	},
	["black_large_square"] = {
		names = {},
		codepoints = {11035},
	},
	["white_large_square"] = {
		names = {},
		codepoints = {11036},
	},
	["orange_square"] = {
		names = {},
		codepoints = {128999},
	},
	["blue_square"] = {
		names = {},
		codepoints = {128998},
	},
	["red_square"] = {
		names = {},
		codepoints = {128997},
	},
	["brown_square"] = {
		names = {},
		codepoints = {129003},
	},
	["purple_square"] = {
		names = {},
		codepoints = {129002},
	},
	["green_square"] = {
		names = {},
		codepoints = {129001},
	},
	["yellow_square"] = {
		names = {},
		codepoints = {129000},
	},
	["speaker"] = {
		names = {},
		codepoints = {128264},
	},
	["mute"] = {
		names = {"muted_speaker"},
		codepoints = {128263},
	},
	["sound"] = {
		names = {},
		codepoints = {128265},
	},
	["loud_sound"] = {
		names = {},
		codepoints = {128266},
	},
	["bell"] = {
		names = {},
		codepoints = {128276},
	},
	["no_bell"] = {
		names = {},
		codepoints = {128277},
	},
	["mega"] = {
		names = {"megaphone"},
		codepoints = {128227},
	},
	["loudspeaker"] = {
		names = {},
		codepoints = {128226},
	},
	["speech_left"] = {
		names = {"left_speech_bubble"},
		codepoints = {128488},
	},
	["eye_in_speech_bubble"] = {
		names = {},
		codepoints = {128065, 8205, 128488},
	},
	["speech_balloon"] = {
		names = {},
		codepoints = {128172},
	},
	["thought_balloon"] = {
		names = {},
		codepoints = {128173},
	},
	["anger_right"] = {
		names = {"right_anger_bubble"},
		codepoints = {128495},
	},
	["spades"] = {
		names = {"spade_suit"},
		codepoints = {9824},
	},
	["clubs"] = {
		names = {"club_suit"},
		codepoints = {9827},
	},
	["hearts"] = {
		names = {"heart_suit"},
		codepoints = {9829},
	},
	["diamonds"] = {
		names = {"diamond_suit"},
		codepoints = {9830},
	},
	["black_joker"] = {
		names = {"joker"},
		codepoints = {127183},
	},
	["flower_playing_cards"] = {
		names = {},
		codepoints = {127924},
	},
	["mahjong"] = {
		names = {},
		codepoints = {126980},
	},
	["clock1"] = {
		names = {"one_oclock"},
		codepoints = {128336},
	},
	["clock2"] = {
		names = {"two_oclock"},
		codepoints = {128337},
	},
	["clock3"] = {
		names = {"three_oclock"},
		codepoints = {128338},
	},
	["clock4"] = {
		names = {"four_oclock"},
		codepoints = {128339},
	},
	["clock5"] = {
		names = {"five_oclock"},
		codepoints = {128340},
	},
	["clock6"] = {
		names = {"six_oclock"},
		codepoints = {128341},
	},
	["clock7"] = {
		names = {"seven_oclock"},
		codepoints = {128342},
	},
	["clock8"] = {
		names = {"eight_oclock"},
		codepoints = {128343},
	},
	["clock9"] = {
		names = {"nine_oclock"},
		codepoints = {128344},
	},
	["clock10"] = {
		names = {"ten_oclock"},
		codepoints = {128345},
	},
	["clock11"] = {
		names = {"eleven_oclock"},
		codepoints = {128346},
	},
	["clock12"] = {
		names = {"twelve_oclock"},
		codepoints = {128347},
	},
	["clock130"] = {
		names = {"one_thirty"},
		codepoints = {128348},
	},
	["clock230"] = {
		names = {"two_thirty"},
		codepoints = {128349},
	},
	["clock330"] = {
		names = {"three_thirty"},
		codepoints = {128350},
	},
	["clock430"] = {
		names = {"four_thirty"},
		codepoints = {128351},
	},
	["clock530"] = {
		names = {"five_thirty"},
		codepoints = {128352},
	},
	["clock630"] = {
		names = {"six_thirty"},
		codepoints = {128353},
	},
	["clock730"] = {
		names = {"seven_thirty"},
		codepoints = {128354},
	},
	["clock830"] = {
		names = {"eight_thirty"},
		codepoints = {128355},
	},
	["clock930"] = {
		names = {"nine_thirty"},
		codepoints = {128356},
	},
	["clock1030"] = {
		names = {"ten_thirty"},
		codepoints = {128357},
	},
	["clock1130"] = {
		names = {"eleven_thirty"},
		codepoints = {128358},
	},
	["clock1230"] = {
		names = {"twelve_thirty"},
		codepoints = {128359},
	},
	["female_sign"] = {
		names = {},
		codepoints = {9792},
	},
	["male_sign"] = {
		names = {},
		codepoints = {9794},
	},
	["transgender_symbol"] = {
		names = {},
		codepoints = {9895},
	},
	["medical_symbol"] = {
		names = {},
		codepoints = {9877},
	},
	["regional_indicator_z"] = {
		names = {},
		codepoints = {127487},
	},
	["regional_indicator_y"] = {
		names = {},
		codepoints = {127486},
	},
	["regional_indicator_x"] = {
		names = {},
		codepoints = {127485},
	},
	["regional_indicator_w"] = {
		names = {},
		codepoints = {127484},
	},
	["regional_indicator_v"] = {
		names = {},
		codepoints = {127483},
	},
	["regional_indicator_u"] = {
		names = {},
		codepoints = {127482},
	},
	["regional_indicator_t"] = {
		names = {},
		codepoints = {127481},
	},
	["regional_indicator_s"] = {
		names = {},
		codepoints = {127480},
	},
	["regional_indicator_r"] = {
		names = {},
		codepoints = {127479},
	},
	["regional_indicator_q"] = {
		names = {},
		codepoints = {127478},
	},
	["regional_indicator_p"] = {
		names = {},
		codepoints = {127477},
	},
	["regional_indicator_o"] = {
		names = {},
		codepoints = {127476},
	},
	["regional_indicator_n"] = {
		names = {},
		codepoints = {127475},
	},
	["regional_indicator_m"] = {
		names = {},
		codepoints = {127474},
	},
	["regional_indicator_l"] = {
		names = {},
		codepoints = {127473},
	},
	["regional_indicator_k"] = {
		names = {},
		codepoints = {127472},
	},
	["regional_indicator_j"] = {
		names = {},
		codepoints = {127471},
	},
	["regional_indicator_i"] = {
		names = {},
		codepoints = {127470},
	},
	["regional_indicator_h"] = {
		names = {},
		codepoints = {127469},
	},
	["regional_indicator_g"] = {
		names = {},
		codepoints = {127468},
	},
	["regional_indicator_f"] = {
		names = {},
		codepoints = {127467},
	},
	["regional_indicator_e"] = {
		names = {},
		codepoints = {127466},
	},
	["regional_indicator_d"] = {
		names = {},
		codepoints = {127465},
	},
	["regional_indicator_c"] = {
		names = {},
		codepoints = {127464},
	},
	["regional_indicator_b"] = {
		names = {},
		codepoints = {127463},
	},
	["regional_indicator_a"] = {
		names = {},
		codepoints = {127462},
	},
	["flag_white"] = {
		names = {},
		codepoints = {127987},
	},
	["flag_black"] = {
		names = {},
		codepoints = {127988},
	},
	["pirate_flag"] = {
		names = {},
		codepoints = {127988, 8205, 9760, 65039},
	},
	["checkered_flag"] = {
		names = {},
		codepoints = {127937},
	},
	["triangular_flag_on_post"] = {
		names = {},
		codepoints = {128681},
	},
	["rainbow_flag"] = {
		names = {"gay_pride_flag"},
		codepoints = {127987, 65039, 8205, 127752},
	},
	["transgender_flag"] = {
		names = {},
		codepoints = {127987, 65039, 8205, 9895, 65039},
	},
	["united_nations"] = {
		names = {},
		codepoints = {127482, 127475},
	},
	["flag_af"] = {
		names = {},
		codepoints = {127462, 127467},
	},
	["flag_ax"] = {
		names = {},
		codepoints = {127462, 127485},
	},
	["flag_al"] = {
		names = {},
		codepoints = {127462, 127473},
	},
	["flag_dz"] = {
		names = {},
		codepoints = {127465, 127487},
	},
	["flag_as"] = {
		names = {},
		codepoints = {127462, 127480},
	},
	["flag_ad"] = {
		names = {},
		codepoints = {127462, 127465},
	},
	["flag_ao"] = {
		names = {},
		codepoints = {127462, 127476},
	},
	["flag_ai"] = {
		names = {},
		codepoints = {127462, 127470},
	},
	["flag_aq"] = {
		names = {},
		codepoints = {127462, 127478},
	},
	["flag_ag"] = {
		names = {},
		codepoints = {127462, 127468},
	},
	["flag_ar"] = {
		names = {},
		codepoints = {127462, 127479},
	},
	["flag_am"] = {
		names = {},
		codepoints = {127462, 127474},
	},
	["flag_aw"] = {
		names = {},
		codepoints = {127462, 127484},
	},
	["flag_au"] = {
		names = {},
		codepoints = {127462, 127482},
	},
	["flag_at"] = {
		names = {},
		codepoints = {127462, 127481},
	},
	["flag_az"] = {
		names = {},
		codepoints = {127462, 127487},
	},
	["flag_bs"] = {
		names = {},
		codepoints = {127463, 127480},
	},
	["flag_bh"] = {
		names = {},
		codepoints = {127463, 127469},
	},
	["flag_bd"] = {
		names = {},
		codepoints = {127463, 127465},
	},
	["flag_bb"] = {
		names = {},
		codepoints = {127463, 127463},
	},
	["flag_by"] = {
		names = {},
		codepoints = {127463, 127486},
	},
	["flag_be"] = {
		names = {},
		codepoints = {127463, 127466},
	},
	["flag_bz"] = {
		names = {},
		codepoints = {127463, 127487},
	},
	["flag_bj"] = {
		names = {},
		codepoints = {127463, 127471},
	},
	["flag_bm"] = {
		names = {},
		codepoints = {127463, 127474},
	},
	["flag_bt"] = {
		names = {},
		codepoints = {127463, 127481},
	},
	["flag_bo"] = {
		names = {},
		codepoints = {127463, 127476},
	},
	["flag_ba"] = {
		names = {},
		codepoints = {127463, 127462},
	},
	["flag_bw"] = {
		names = {},
		codepoints = {127463, 127484},
	},
	["flag_br"] = {
		names = {},
		codepoints = {127463, 127479},
	},
	["flag_io"] = {
		names = {},
		codepoints = {127470, 127476},
	},
	["flag_vg"] = {
		names = {},
		codepoints = {127483, 127468},
	},
	["flag_bn"] = {
		names = {},
		codepoints = {127463, 127475},
	},
	["flag_bg"] = {
		names = {},
		codepoints = {127463, 127468},
	},
	["flag_bf"] = {
		names = {},
		codepoints = {127463, 127467},
	},
	["flag_bi"] = {
		names = {},
		codepoints = {127463, 127470},
	},
	["flag_kh"] = {
		names = {},
		codepoints = {127472, 127469},
	},
	["flag_cm"] = {
		names = {},
		codepoints = {127464, 127474},
	},
	["flag_ca"] = {
		names = {},
		codepoints = {127464, 127462},
	},
	["flag_ic"] = {
		names = {},
		codepoints = {127470, 127464},
	},
	["flag_cv"] = {
		names = {},
		codepoints = {127464, 127483},
	},
	["flag_bq"] = {
		names = {},
		codepoints = {127463, 127478},
	},
	["flag_ky"] = {
		names = {},
		codepoints = {127472, 127486},
	},
	["flag_cf"] = {
		names = {},
		codepoints = {127464, 127467},
	},
	["flag_td"] = {
		names = {},
		codepoints = {127481, 127465},
	},
	["flag_cl"] = {
		names = {},
		codepoints = {127464, 127473},
	},
	["flag_cn"] = {
		names = {},
		codepoints = {127464, 127475},
	},
	["flag_cx"] = {
		names = {},
		codepoints = {127464, 127485},
	},
	["flag_cc"] = {
		names = {},
		codepoints = {127464, 127464},
	},
	["flag_co"] = {
		names = {},
		codepoints = {127464, 127476},
	},
	["flag_km"] = {
		names = {},
		codepoints = {127472, 127474},
	},
	["flag_cg"] = {
		names = {},
		codepoints = {127464, 127468},
	},
	["flag_cd"] = {
		names = {},
		codepoints = {127464, 127465},
	},
	["flag_ck"] = {
		names = {},
		codepoints = {127464, 127472},
	},
	["flag_cr"] = {
		names = {},
		codepoints = {127464, 127479},
	},
	["flag_ci"] = {
		names = {},
		codepoints = {127464, 127470},
	},
	["flag_hr"] = {
		names = {},
		codepoints = {127469, 127479},
	},
	["flag_cu"] = {
		names = {},
		codepoints = {127464, 127482},
	},
	["flag_cw"] = {
		names = {},
		codepoints = {127464, 127484},
	},
	["flag_cy"] = {
		names = {},
		codepoints = {127464, 127486},
	},
	["flag_cz"] = {
		names = {},
		codepoints = {127464, 127487},
	},
	["flag_dk"] = {
		names = {},
		codepoints = {127465, 127472},
	},
	["flag_dj"] = {
		names = {},
		codepoints = {127465, 127471},
	},
	["flag_dm"] = {
		names = {},
		codepoints = {127465, 127474},
	},
	["flag_do"] = {
		names = {},
		codepoints = {127465, 127476},
	},
	["flag_ec"] = {
		names = {},
		codepoints = {127466, 127464},
	},
	["flag_eg"] = {
		names = {},
		codepoints = {127466, 127468},
	},
	["flag_sv"] = {
		names = {},
		codepoints = {127480, 127483},
	},
	["flag_gq"] = {
		names = {},
		codepoints = {127468, 127478},
	},
	["flag_er"] = {
		names = {},
		codepoints = {127466, 127479},
	},
	["flag_ee"] = {
		names = {},
		codepoints = {127466, 127466},
	},
	["flag_et"] = {
		names = {},
		codepoints = {127466, 127481},
	},
	["flag_eu"] = {
		names = {},
		codepoints = {127466, 127482},
	},
	["flag_fk"] = {
		names = {},
		codepoints = {127467, 127472},
	},
	["flag_fo"] = {
		names = {},
		codepoints = {127467, 127476},
	},
	["flag_fj"] = {
		names = {},
		codepoints = {127467, 127471},
	},
	["flag_fi"] = {
		names = {},
		codepoints = {127467, 127470},
	},
	["flag_fr"] = {
		names = {},
		codepoints = {127467, 127479},
	},
	["flag_gf"] = {
		names = {},
		codepoints = {127468, 127467},
	},
	["flag_pf"] = {
		names = {},
		codepoints = {127477, 127467},
	},
	["flag_tf"] = {
		names = {},
		codepoints = {127481, 127467},
	},
	["flag_ga"] = {
		names = {},
		codepoints = {127468, 127462},
	},
	["flag_gm"] = {
		names = {},
		codepoints = {127468, 127474},
	},
	["flag_ge"] = {
		names = {},
		codepoints = {127468, 127466},
	},
	["flag_de"] = {
		names = {},
		codepoints = {127465, 127466},
	},
	["flag_gh"] = {
		names = {},
		codepoints = {127468, 127469},
	},
	["flag_gi"] = {
		names = {},
		codepoints = {127468, 127470},
	},
	["flag_gr"] = {
		names = {},
		codepoints = {127468, 127479},
	},
	["flag_gl"] = {
		names = {},
		codepoints = {127468, 127473},
	},
	["flag_gd"] = {
		names = {},
		codepoints = {127468, 127465},
	},
	["flag_gp"] = {
		names = {},
		codepoints = {127468, 127477},
	},
	["flag_gu"] = {
		names = {},
		codepoints = {127468, 127482},
	},
	["flag_gt"] = {
		names = {},
		codepoints = {127468, 127481},
	},
	["flag_gg"] = {
		names = {},
		codepoints = {127468, 127468},
	},
	["flag_gn"] = {
		names = {},
		codepoints = {127468, 127475},
	},
	["flag_gw"] = {
		names = {},
		codepoints = {127468, 127484},
	},
	["flag_gy"] = {
		names = {},
		codepoints = {127468, 127486},
	},
	["flag_ht"] = {
		names = {},
		codepoints = {127469, 127481},
	},
	["flag_hn"] = {
		names = {},
		codepoints = {127469, 127475},
	},
	["flag_hk"] = {
		names = {},
		codepoints = {127469, 127472},
	},
	["flag_hu"] = {
		names = {},
		codepoints = {127469, 127482},
	},
	["flag_is"] = {
		names = {},
		codepoints = {127470, 127480},
	},
	["flag_in"] = {
		names = {},
		codepoints = {127470, 127475},
	},
	["flag_id"] = {
		names = {},
		codepoints = {127470, 127465},
	},
	["flag_ir"] = {
		names = {},
		codepoints = {127470, 127479},
	},
	["flag_iq"] = {
		names = {},
		codepoints = {127470, 127478},
	},
	["flag_ie"] = {
		names = {},
		codepoints = {127470, 127466},
	},
	["flag_im"] = {
		names = {},
		codepoints = {127470, 127474},
	},
	["flag_il"] = {
		names = {},
		codepoints = {127470, 127473},
	},
	["flag_it"] = {
		names = {},
		codepoints = {127470, 127481},
	},
	["flag_jm"] = {
		names = {},
		codepoints = {127471, 127474},
	},
	["flag_jp"] = {
		names = {},
		codepoints = {127471, 127477},
	},
	["crossed_flags"] = {
		names = {},
		codepoints = {127884},
	},
	["flag_je"] = {
		names = {},
		codepoints = {127471, 127466},
	},
	["flag_jo"] = {
		names = {},
		codepoints = {127471, 127476},
	},
	["flag_kz"] = {
		names = {},
		codepoints = {127472, 127487},
	},
	["flag_ke"] = {
		names = {},
		codepoints = {127472, 127466},
	},
	["flag_ki"] = {
		names = {},
		codepoints = {127472, 127470},
	},
	["flag_xk"] = {
		names = {},
		codepoints = {127485, 127472},
	},
	["flag_kw"] = {
		names = {},
		codepoints = {127472, 127484},
	},
	["flag_kg"] = {
		names = {},
		codepoints = {127472, 127468},
	},
	["flag_la"] = {
		names = {},
		codepoints = {127473, 127462},
	},
	["flag_lv"] = {
		names = {},
		codepoints = {127473, 127483},
	},
	["flag_lb"] = {
		names = {},
		codepoints = {127473, 127463},
	},
	["flag_ls"] = {
		names = {},
		codepoints = {127473, 127480},
	},
	["flag_lr"] = {
		names = {},
		codepoints = {127473, 127479},
	},
	["flag_ly"] = {
		names = {},
		codepoints = {127473, 127486},
	},
	["flag_li"] = {
		names = {},
		codepoints = {127473, 127470},
	},
	["flag_lt"] = {
		names = {},
		codepoints = {127473, 127481},
	},
	["flag_lu"] = {
		names = {},
		codepoints = {127473, 127482},
	},
	["flag_mo"] = {
		names = {},
		codepoints = {127474, 127476},
	},
	["flag_mk"] = {
		names = {},
		codepoints = {127474, 127472},
	},
	["flag_mg"] = {
		names = {},
		codepoints = {127474, 127468},
	},
	["flag_mw"] = {
		names = {},
		codepoints = {127474, 127484},
	},
	["flag_my"] = {
		names = {},
		codepoints = {127474, 127486},
	},
	["flag_mv"] = {
		names = {},
		codepoints = {127474, 127483},
	},
	["flag_ml"] = {
		names = {},
		codepoints = {127474, 127473},
	},
	["flag_mt"] = {
		names = {},
		codepoints = {127474, 127481},
	},
	["flag_mh"] = {
		names = {},
		codepoints = {127474, 127469},
	},
	["flag_mq"] = {
		names = {},
		codepoints = {127474, 127478},
	},
	["flag_mr"] = {
		names = {},
		codepoints = {127474, 127479},
	},
	["flag_mu"] = {
		names = {},
		codepoints = {127474, 127482},
	},
	["flag_yt"] = {
		names = {},
		codepoints = {127486, 127481},
	},
	["flag_mx"] = {
		names = {},
		codepoints = {127474, 127485},
	},
	["flag_fm"] = {
		names = {},
		codepoints = {127467, 127474},
	},
	["flag_md"] = {
		names = {},
		codepoints = {127474, 127465},
	},
	["flag_mc"] = {
		names = {},
		codepoints = {127474, 127464},
	},
	["flag_mn"] = {
		names = {},
		codepoints = {127474, 127475},
	},
	["flag_me"] = {
		names = {},
		codepoints = {127474, 127466},
	},
	["flag_ms"] = {
		names = {},
		codepoints = {127474, 127480},
	},
	["flag_ma"] = {
		names = {},
		codepoints = {127474, 127462},
	},
	["flag_mz"] = {
		names = {},
		codepoints = {127474, 127487},
	},
	["flag_mm"] = {
		names = {},
		codepoints = {127474, 127474},
	},
	["flag_na"] = {
		names = {},
		codepoints = {127475, 127462},
	},
	["flag_nr"] = {
		names = {},
		codepoints = {127475, 127479},
	},
	["flag_np"] = {
		names = {},
		codepoints = {127475, 127477},
	},
	["flag_nl"] = {
		names = {},
		codepoints = {127475, 127473},
	},
	["flag_nc"] = {
		names = {},
		codepoints = {127475, 127464},
	},
	["flag_nz"] = {
		names = {},
		codepoints = {127475, 127487},
	},
	["flag_ni"] = {
		names = {},
		codepoints = {127475, 127470},
	},
	["flag_ne"] = {
		names = {},
		codepoints = {127475, 127466},
	},
	["flag_ng"] = {
		names = {},
		codepoints = {127475, 127468},
	},
	["flag_nu"] = {
		names = {},
		codepoints = {127475, 127482},
	},
	["flag_nf"] = {
		names = {},
		codepoints = {127475, 127467},
	},
	["flag_kp"] = {
		names = {},
		codepoints = {127472, 127477},
	},
	["flag_mp"] = {
		names = {},
		codepoints = {127474, 127477},
	},
	["flag_no"] = {
		names = {},
		codepoints = {127475, 127476},
	},
	["flag_om"] = {
		names = {},
		codepoints = {127476, 127474},
	},
	["flag_pk"] = {
		names = {},
		codepoints = {127477, 127472},
	},
	["flag_pw"] = {
		names = {},
		codepoints = {127477, 127484},
	},
	["flag_ps"] = {
		names = {},
		codepoints = {127477, 127480},
	},
	["flag_pa"] = {
		names = {},
		codepoints = {127477, 127462},
	},
	["flag_pg"] = {
		names = {},
		codepoints = {127477, 127468},
	},
	["flag_py"] = {
		names = {},
		codepoints = {127477, 127486},
	},
	["flag_pe"] = {
		names = {},
		codepoints = {127477, 127466},
	},
	["flag_ph"] = {
		names = {},
		codepoints = {127477, 127469},
	},
	["flag_pn"] = {
		names = {},
		codepoints = {127477, 127475},
	},
	["flag_pl"] = {
		names = {},
		codepoints = {127477, 127473},
	},
	["flag_pt"] = {
		names = {},
		codepoints = {127477, 127481},
	},
	["flag_pr"] = {
		names = {},
		codepoints = {127477, 127479},
	},
	["flag_qa"] = {
		names = {},
		codepoints = {127478, 127462},
	},
	["flag_re"] = {
		names = {},
		codepoints = {127479, 127466},
	},
	["flag_ro"] = {
		names = {},
		codepoints = {127479, 127476},
	},
	["flag_ru"] = {
		names = {},
		codepoints = {127479, 127482},
	},
	["flag_rw"] = {
		names = {},
		codepoints = {127479, 127484},
	},
	["flag_ws"] = {
		names = {},
		codepoints = {127484, 127480},
	},
	["flag_sm"] = {
		names = {},
		codepoints = {127480, 127474},
	},
	["flag_st"] = {
		names = {},
		codepoints = {127480, 127481},
	},
	["flag_cq"] = {
		names = {"flag_sark"},
		codepoints = {127464, 127478},
	},
	["flag_sa"] = {
		names = {},
		codepoints = {127480, 127462},
	},
	["flag_sn"] = {
		names = {},
		codepoints = {127480, 127475},
	},
	["flag_rs"] = {
		names = {},
		codepoints = {127479, 127480},
	},
	["flag_sc"] = {
		names = {},
		codepoints = {127480, 127464},
	},
	["flag_sl"] = {
		names = {},
		codepoints = {127480, 127473},
	},
	["flag_sg"] = {
		names = {},
		codepoints = {127480, 127468},
	},
	["flag_sx"] = {
		names = {},
		codepoints = {127480, 127485},
	},
	["flag_sk"] = {
		names = {},
		codepoints = {127480, 127472},
	},
	["flag_si"] = {
		names = {},
		codepoints = {127480, 127470},
	},
	["flag_gs"] = {
		names = {},
		codepoints = {127468, 127480},
	},
	["flag_sb"] = {
		names = {},
		codepoints = {127480, 127463},
	},
	["flag_so"] = {
		names = {},
		codepoints = {127480, 127476},
	},
	["flag_za"] = {
		names = {},
		codepoints = {127487, 127462},
	},
	["flag_kr"] = {
		names = {},
		codepoints = {127472, 127479},
	},
	["flag_ss"] = {
		names = {},
		codepoints = {127480, 127480},
	},
	["flag_es"] = {
		names = {},
		codepoints = {127466, 127480},
	},
	["flag_lk"] = {
		names = {},
		codepoints = {127473, 127472},
	},
	["flag_bl"] = {
		names = {},
		codepoints = {127463, 127473},
	},
	["flag_sh"] = {
		names = {},
		codepoints = {127480, 127469},
	},
	["flag_kn"] = {
		names = {},
		codepoints = {127472, 127475},
	},
	["flag_lc"] = {
		names = {},
		codepoints = {127473, 127464},
	},
	["flag_pm"] = {
		names = {},
		codepoints = {127477, 127474},
	},
	["flag_vc"] = {
		names = {},
		codepoints = {127483, 127464},
	},
	["flag_sd"] = {
		names = {},
		codepoints = {127480, 127465},
	},
	["flag_sr"] = {
		names = {},
		codepoints = {127480, 127479},
	},
	["flag_sz"] = {
		names = {},
		codepoints = {127480, 127487},
	},
	["flag_se"] = {
		names = {},
		codepoints = {127480, 127466},
	},
	["flag_ch"] = {
		names = {},
		codepoints = {127464, 127469},
	},
	["flag_sy"] = {
		names = {},
		codepoints = {127480, 127486},
	},
	["flag_tw"] = {
		names = {},
		codepoints = {127481, 127484},
	},
	["flag_tj"] = {
		names = {},
		codepoints = {127481, 127471},
	},
	["flag_tz"] = {
		names = {},
		codepoints = {127481, 127487},
	},
	["flag_th"] = {
		names = {},
		codepoints = {127481, 127469},
	},
	["flag_tl"] = {
		names = {},
		codepoints = {127481, 127473},
	},
	["flag_tg"] = {
		names = {},
		codepoints = {127481, 127468},
	},
	["flag_tk"] = {
		names = {},
		codepoints = {127481, 127472},
	},
	["flag_to"] = {
		names = {},
		codepoints = {127481, 127476},
	},
	["flag_tt"] = {
		names = {},
		codepoints = {127481, 127481},
	},
	["flag_tn"] = {
		names = {},
		codepoints = {127481, 127475},
	},
	["flag_tr"] = {
		names = {},
		codepoints = {127481, 127479},
	},
	["flag_tm"] = {
		names = {},
		codepoints = {127481, 127474},
	},
	["flag_tc"] = {
		names = {},
		codepoints = {127481, 127464},
	},
	["flag_vi"] = {
		names = {},
		codepoints = {127483, 127470},
	},
	["flag_tv"] = {
		names = {},
		codepoints = {127481, 127483},
	},
	["flag_ug"] = {
		names = {},
		codepoints = {127482, 127468},
	},
	["flag_ua"] = {
		names = {},
		codepoints = {127482, 127462},
	},
	["flag_ae"] = {
		names = {},
		codepoints = {127462, 127466},
	},
	["flag_gb"] = {
		names = {},
		codepoints = {127468, 127463},
	},
	["england"] = {
		names = {},
		codepoints = {127988, 917607, 917602, 917605, 917614, 917607, 917631},
	},
	["scotland"] = {
		names = {},
		codepoints = {127988, 917607, 917602, 917619, 917603, 917620, 917631},
	},
	["wales"] = {
		names = {},
		codepoints = {127988, 917607, 917602, 917623, 917612, 917619, 917631},
	},
	["flag_us"] = {
		names = {},
		codepoints = {127482, 127480},
	},
	["flag_uy"] = {
		names = {},
		codepoints = {127482, 127486},
	},
	["flag_uz"] = {
		names = {},
		codepoints = {127482, 127487},
	},
	["flag_vu"] = {
		names = {},
		codepoints = {127483, 127482},
	},
	["flag_va"] = {
		names = {},
		codepoints = {127483, 127462},
	},
	["flag_ve"] = {
		names = {},
		codepoints = {127483, 127466},
	},
	["flag_vn"] = {
		names = {},
		codepoints = {127483, 127475},
	},
	["flag_wf"] = {
		names = {},
		codepoints = {127484, 127467},
	},
	["flag_eh"] = {
		names = {},
		codepoints = {127466, 127469},
	},
	["flag_ye"] = {
		names = {},
		codepoints = {127486, 127466},
	},
	["flag_zm"] = {
		names = {},
		codepoints = {127487, 127474},
	},
	["flag_zw"] = {
		names = {},
		codepoints = {127487, 127484},
	},
	["flag_ac"] = {
		names = {},
		codepoints = {127462, 127464},
	},
	["flag_bv"] = {
		names = {},
		codepoints = {127463, 127483},
	},
	["flag_cp"] = {
		names = {},
		codepoints = {127464, 127477},
	},
	["flag_ea"] = {
		names = {},
		codepoints = {127466, 127462},
	},
	["flag_dg"] = {
		names = {},
		codepoints = {127465, 127468},
	},
	["flag_hm"] = {
		names = {},
		codepoints = {127469, 127474},
	},
	["flag_mf"] = {
		names = {},
		codepoints = {127474, 127467},
	},
	["flag_sj"] = {
		names = {},
		codepoints = {127480, 127471},
	},
	["flag_ta"] = {
		names = {},
		codepoints = {127481, 127462},
	},
	["flag_um"] = {
		names = {},
		codepoints = {127482, 127474},
	},
	["handshake_tone1"] = {
		names = {"handshake_light_skin_tone"},
		codepoints = {129309, 127995},
	},
	["handshake_tone1_tone2"] = {
		names = {"handshake_light_skin_tone_medium_light_skin_tone"},
		codepoints = {129777, 127995, 8205, 129778, 127996},
	},
	["handshake_tone1_tone3"] = {
		names = {"handshake_light_skin_tone_medium_skin_tone"},
		codepoints = {129777, 127995, 8205, 129778, 127997},
	},
	["handshake_tone1_tone4"] = {
		names = {"handshake_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {129777, 127995, 8205, 129778, 127998},
	},
	["handshake_tone1_tone5"] = {
		names = {"handshake_light_skin_tone_dark_skin_tone"},
		codepoints = {129777, 127995, 8205, 129778, 127999},
	},
	["handshake_tone2_tone1"] = {
		names = {"handshake_medium_light_skin_tone_light_skin_tone"},
		codepoints = {129777, 127996, 8205, 129778, 127995},
	},
	["handshake_tone2"] = {
		names = {"handshake_medium_light_skin_tone"},
		codepoints = {129309, 127996},
	},
	["handshake_tone2_tone3"] = {
		names = {"handshake_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {129777, 127996, 8205, 129778, 127997},
	},
	["handshake_tone2_tone4"] = {
		names = {"handshake_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {129777, 127996, 8205, 129778, 127998},
	},
	["handshake_tone2_tone5"] = {
		names = {"handshake_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {129777, 127996, 8205, 129778, 127999},
	},
	["handshake_tone3_tone1"] = {
		names = {"handshake_medium_skin_tone_light_skin_tone"},
		codepoints = {129777, 127997, 8205, 129778, 127995},
	},
	["handshake_tone3_tone2"] = {
		names = {"handshake_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {129777, 127997, 8205, 129778, 127996},
	},
	["handshake_tone3"] = {
		names = {"handshake_medium_skin_tone"},
		codepoints = {129309, 127997},
	},
	["handshake_tone3_tone4"] = {
		names = {"handshake_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {129777, 127997, 8205, 129778, 127998},
	},
	["handshake_tone3_tone5"] = {
		names = {"handshake_medium_skin_tone_dark_skin_tone"},
		codepoints = {129777, 127997, 8205, 129778, 127999},
	},
	["handshake_tone4_tone1"] = {
		names = {"handshake_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {129777, 127998, 8205, 129778, 127995},
	},
	["handshake_tone4_tone2"] = {
		names = {"handshake_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {129777, 127998, 8205, 129778, 127996},
	},
	["handshake_tone4_tone3"] = {
		names = {"handshake_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {129777, 127998, 8205, 129778, 127997},
	},
	["handshake_tone4"] = {
		names = {"handshake_medium_dark_skin_tone"},
		codepoints = {129309, 127998},
	},
	["handshake_tone4_tone5"] = {
		names = {"handshake_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {129777, 127998, 8205, 129778, 127999},
	},
	["handshake_tone5_tone1"] = {
		names = {"handshake_dark_skin_tone_light_skin_tone"},
		codepoints = {129777, 127999, 8205, 129778, 127995},
	},
	["handshake_tone5_tone2"] = {
		names = {"handshake_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {129777, 127999, 8205, 129778, 127996},
	},
	["handshake_tone5_tone3"] = {
		names = {"handshake_dark_skin_tone_medium_skin_tone"},
		codepoints = {129777, 127999, 8205, 129778, 127997},
	},
	["handshake_tone5_tone4"] = {
		names = {"handshake_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {129777, 127999, 8205, 129778, 127998},
	},
	["handshake_tone5"] = {
		names = {"handshake_dark_skin_tone"},
		codepoints = {129309, 127999},
	},
	["heart_hands_tone1"] = {
		names = {"heart_hands_light_skin_tone"},
		codepoints = {129782, 127995},
	},
	["heart_hands_tone2"] = {
		names = {"heart_hands_medium_light_skin_tone"},
		codepoints = {129782, 127996},
	},
	["heart_hands_tone3"] = {
		names = {"heart_hands_medium_skin_tone"},
		codepoints = {129782, 127997},
	},
	["heart_hands_tone4"] = {
		names = {"heart_hands_medium_dark_skin_tone"},
		codepoints = {129782, 127998},
	},
	["heart_hands_tone5"] = {
		names = {"heart_hands_dark_skin_tone"},
		codepoints = {129782, 127999},
	},
	["palms_up_together_tone1"] = {
		names = {"palms_up_together_light_skin_tone"},
		codepoints = {129330, 127995},
	},
	["palms_up_together_tone2"] = {
		names = {"palms_up_together_medium_light_skin_tone"},
		codepoints = {129330, 127996},
	},
	["palms_up_together_tone3"] = {
		names = {"palms_up_together_medium_skin_tone"},
		codepoints = {129330, 127997},
	},
	["palms_up_together_tone4"] = {
		names = {"palms_up_together_medium_dark_skin_tone"},
		codepoints = {129330, 127998},
	},
	["palms_up_together_tone5"] = {
		names = {"palms_up_together_dark_skin_tone"},
		codepoints = {129330, 127999},
	},
	["open_hands_tone1"] = {
		names = {},
		codepoints = {128080, 127995},
	},
	["open_hands_tone2"] = {
		names = {},
		codepoints = {128080, 127996},
	},
	["open_hands_tone3"] = {
		names = {},
		codepoints = {128080, 127997},
	},
	["open_hands_tone4"] = {
		names = {},
		codepoints = {128080, 127998},
	},
	["open_hands_tone5"] = {
		names = {},
		codepoints = {128080, 127999},
	},
	["raised_hands_tone1"] = {
		names = {},
		codepoints = {128588, 127995},
	},
	["raised_hands_tone2"] = {
		names = {},
		codepoints = {128588, 127996},
	},
	["raised_hands_tone3"] = {
		names = {},
		codepoints = {128588, 127997},
	},
	["raised_hands_tone4"] = {
		names = {},
		codepoints = {128588, 127998},
	},
	["raised_hands_tone5"] = {
		names = {},
		codepoints = {128588, 127999},
	},
	["clap_tone1"] = {
		names = {},
		codepoints = {128079, 127995},
	},
	["clap_tone2"] = {
		names = {},
		codepoints = {128079, 127996},
	},
	["clap_tone3"] = {
		names = {},
		codepoints = {128079, 127997},
	},
	["clap_tone4"] = {
		names = {},
		codepoints = {128079, 127998},
	},
	["clap_tone5"] = {
		names = {},
		codepoints = {128079, 127999},
	},
	["thumbsup_tone1"] = {
		names = {"+1_tone1", "thumbup_tone1"},
		codepoints = {128077, 127995},
	},
	["thumbsup_tone2"] = {
		names = {"+1_tone2", "thumbup_tone2"},
		codepoints = {128077, 127996},
	},
	["thumbsup_tone3"] = {
		names = {"+1_tone3", "thumbup_tone3"},
		codepoints = {128077, 127997},
	},
	["thumbsup_tone4"] = {
		names = {"+1_tone4", "thumbup_tone4"},
		codepoints = {128077, 127998},
	},
	["thumbsup_tone5"] = {
		names = {"+1_tone5", "thumbup_tone5"},
		codepoints = {128077, 127999},
	},
	["thumbsdown_tone1"] = {
		names = {"_1_tone1", "thumbdown_tone1"},
		codepoints = {128078, 127995},
	},
	["thumbsdown_tone2"] = {
		names = {"_1_tone2", "thumbdown_tone2"},
		codepoints = {128078, 127996},
	},
	["thumbsdown_tone3"] = {
		names = {"_1_tone3", "thumbdown_tone3"},
		codepoints = {128078, 127997},
	},
	["thumbsdown_tone4"] = {
		names = {"_1_tone4", "thumbdown_tone4"},
		codepoints = {128078, 127998},
	},
	["thumbsdown_tone5"] = {
		names = {"_1_tone5", "thumbdown_tone5"},
		codepoints = {128078, 127999},
	},
	["punch_tone1"] = {
		names = {},
		codepoints = {128074, 127995},
	},
	["punch_tone2"] = {
		names = {},
		codepoints = {128074, 127996},
	},
	["punch_tone3"] = {
		names = {},
		codepoints = {128074, 127997},
	},
	["punch_tone4"] = {
		names = {},
		codepoints = {128074, 127998},
	},
	["punch_tone5"] = {
		names = {},
		codepoints = {128074, 127999},
	},
	["fist_tone1"] = {
		names = {},
		codepoints = {9994, 127995},
	},
	["fist_tone2"] = {
		names = {},
		codepoints = {9994, 127996},
	},
	["fist_tone3"] = {
		names = {},
		codepoints = {9994, 127997},
	},
	["fist_tone4"] = {
		names = {},
		codepoints = {9994, 127998},
	},
	["fist_tone5"] = {
		names = {},
		codepoints = {9994, 127999},
	},
	["left_facing_fist_tone1"] = {
		names = {"left_fist_tone1"},
		codepoints = {129307, 127995},
	},
	["left_facing_fist_tone2"] = {
		names = {"left_fist_tone2"},
		codepoints = {129307, 127996},
	},
	["left_facing_fist_tone3"] = {
		names = {"left_fist_tone3"},
		codepoints = {129307, 127997},
	},
	["left_facing_fist_tone4"] = {
		names = {"left_fist_tone4"},
		codepoints = {129307, 127998},
	},
	["left_facing_fist_tone5"] = {
		names = {"left_fist_tone5"},
		codepoints = {129307, 127999},
	},
	["right_facing_fist_tone1"] = {
		names = {"right_fist_tone1"},
		codepoints = {129308, 127995},
	},
	["right_facing_fist_tone2"] = {
		names = {"right_fist_tone2"},
		codepoints = {129308, 127996},
	},
	["right_facing_fist_tone3"] = {
		names = {"right_fist_tone3"},
		codepoints = {129308, 127997},
	},
	["right_facing_fist_tone4"] = {
		names = {"right_fist_tone4"},
		codepoints = {129308, 127998},
	},
	["right_facing_fist_tone5"] = {
		names = {"right_fist_tone5"},
		codepoints = {129308, 127999},
	},
	["leftwards_pushing_hand_tone1"] = {
		names = {"leftwards_pushing_hand_light_skin_tone"},
		codepoints = {129783, 127995},
	},
	["leftwards_pushing_hand_tone2"] = {
		names = {"leftwards_pushing_hand_medium_light_skin_tone"},
		codepoints = {129783, 127996},
	},
	["leftwards_pushing_hand_tone3"] = {
		names = {"leftwards_pushing_hand_medium_skin_tone"},
		codepoints = {129783, 127997},
	},
	["leftwards_pushing_hand_tone4"] = {
		names = {"leftwards_pushing_hand_medium_dark_skin_tone"},
		codepoints = {129783, 127998},
	},
	["leftwards_pushing_hand_tone5"] = {
		names = {"leftwards_pushing_hand_dark_skin_tone"},
		codepoints = {129783, 127999},
	},
	["rightwards_pushing_hand_tone1"] = {
		names = {"rightwards_pushing_hand_light_skin_tone"},
		codepoints = {129784, 127995},
	},
	["rightwards_pushing_hand_tone2"] = {
		names = {"rightwards_pushing_hand_medium_light_skin_tone"},
		codepoints = {129784, 127996},
	},
	["rightwards_pushing_hand_tone3"] = {
		names = {"rightwards_pushing_hand_medium_skin_tone"},
		codepoints = {129784, 127997},
	},
	["rightwards_pushing_hand_tone4"] = {
		names = {"rightwards_pushing_hand_medium_dark_skin_tone"},
		codepoints = {129784, 127998},
	},
	["rightwards_pushing_hand_tone5"] = {
		names = {"rightwards_pushing_hand_dark_skin_tone"},
		codepoints = {129784, 127999},
	},
	["fingers_crossed_tone1"] = {
		names = {"hand_with_index_and_middle_fingers_crossed_tone1"},
		codepoints = {129310, 127995},
	},
	["fingers_crossed_tone2"] = {
		names = {"hand_with_index_and_middle_fingers_crossed_tone2"},
		codepoints = {129310, 127996},
	},
	["fingers_crossed_tone3"] = {
		names = {"hand_with_index_and_middle_fingers_crossed_tone3"},
		codepoints = {129310, 127997},
	},
	["fingers_crossed_tone4"] = {
		names = {"hand_with_index_and_middle_fingers_crossed_tone4"},
		codepoints = {129310, 127998},
	},
	["fingers_crossed_tone5"] = {
		names = {"hand_with_index_and_middle_fingers_crossed_tone5"},
		codepoints = {129310, 127999},
	},
	["v_tone1"] = {
		names = {},
		codepoints = {9996, 127995},
	},
	["v_tone2"] = {
		names = {},
		codepoints = {9996, 127996},
	},
	["v_tone3"] = {
		names = {},
		codepoints = {9996, 127997},
	},
	["v_tone4"] = {
		names = {},
		codepoints = {9996, 127998},
	},
	["v_tone5"] = {
		names = {},
		codepoints = {9996, 127999},
	},
	["hand_with_index_finger_and_thumb_crossed_tone1"] = {
		names = {"hand_with_index_finger_and_thumb_crossed_light_skin_tone"},
		codepoints = {129776, 127995},
	},
	["hand_with_index_finger_and_thumb_crossed_tone2"] = {
		names = {"hand_with_index_finger_and_thumb_crossed_medium_light_skin_tone"},
		codepoints = {129776, 127996},
	},
	["hand_with_index_finger_and_thumb_crossed_tone3"] = {
		names = {"hand_with_index_finger_and_thumb_crossed_medium_skin_tone"},
		codepoints = {129776, 127997},
	},
	["hand_with_index_finger_and_thumb_crossed_tone4"] = {
		names = {"hand_with_index_finger_and_thumb_crossed_medium_dark_skin_tone"},
		codepoints = {129776, 127998},
	},
	["hand_with_index_finger_and_thumb_crossed_tone5"] = {
		names = {"hand_with_index_finger_and_thumb_crossed_dark_skin_tone"},
		codepoints = {129776, 127999},
	},
	["love_you_gesture_tone1"] = {
		names = {"love_you_gesture_light_skin_tone"},
		codepoints = {129311, 127995},
	},
	["love_you_gesture_tone2"] = {
		names = {"love_you_gesture_medium_light_skin_tone"},
		codepoints = {129311, 127996},
	},
	["love_you_gesture_tone3"] = {
		names = {"love_you_gesture_medium_skin_tone"},
		codepoints = {129311, 127997},
	},
	["love_you_gesture_tone4"] = {
		names = {"love_you_gesture_medium_dark_skin_tone"},
		codepoints = {129311, 127998},
	},
	["love_you_gesture_tone5"] = {
		names = {"love_you_gesture_dark_skin_tone"},
		codepoints = {129311, 127999},
	},
	["metal_tone1"] = {
		names = {"sign_of_the_horns_tone1"},
		codepoints = {129304, 127995},
	},
	["metal_tone2"] = {
		names = {"sign_of_the_horns_tone2"},
		codepoints = {129304, 127996},
	},
	["metal_tone3"] = {
		names = {"sign_of_the_horns_tone3"},
		codepoints = {129304, 127997},
	},
	["metal_tone4"] = {
		names = {"sign_of_the_horns_tone4"},
		codepoints = {129304, 127998},
	},
	["metal_tone5"] = {
		names = {"sign_of_the_horns_tone5"},
		codepoints = {129304, 127999},
	},
	["ok_hand_tone1"] = {
		names = {},
		codepoints = {128076, 127995},
	},
	["ok_hand_tone2"] = {
		names = {},
		codepoints = {128076, 127996},
	},
	["ok_hand_tone3"] = {
		names = {},
		codepoints = {128076, 127997},
	},
	["ok_hand_tone4"] = {
		names = {},
		codepoints = {128076, 127998},
	},
	["ok_hand_tone5"] = {
		names = {},
		codepoints = {128076, 127999},
	},
	["pinched_fingers_tone2"] = {
		names = {"pinched_fingers_medium_light_skin_tone"},
		codepoints = {129292, 127996},
	},
	["pinched_fingers_tone1"] = {
		names = {"pinched_fingers_light_skin_tone"},
		codepoints = {129292, 127995},
	},
	["pinched_fingers_tone3"] = {
		names = {"pinched_fingers_medium_skin_tone"},
		codepoints = {129292, 127997},
	},
	["pinched_fingers_tone4"] = {
		names = {"pinched_fingers_medium_dark_skin_tone"},
		codepoints = {129292, 127998},
	},
	["pinched_fingers_tone5"] = {
		names = {"pinched_fingers_dark_skin_tone"},
		codepoints = {129292, 127999},
	},
	["pinching_hand_tone1"] = {
		names = {"pinching_hand_light_skin_tone"},
		codepoints = {129295, 127995},
	},
	["pinching_hand_tone2"] = {
		names = {"pinching_hand_medium_light_skin_tone"},
		codepoints = {129295, 127996},
	},
	["pinching_hand_tone3"] = {
		names = {"pinching_hand_medium_skin_tone"},
		codepoints = {129295, 127997},
	},
	["pinching_hand_tone4"] = {
		names = {"pinching_hand_medium_dark_skin_tone"},
		codepoints = {129295, 127998},
	},
	["pinching_hand_tone5"] = {
		names = {"pinching_hand_dark_skin_tone"},
		codepoints = {129295, 127999},
	},
	["palm_down_hand_tone1"] = {
		names = {"palm_down_hand_light_skin_tone"},
		codepoints = {129779, 127995},
	},
	["palm_down_hand_tone2"] = {
		names = {"palm_down_hand_medium_light_skin_tone"},
		codepoints = {129779, 127996},
	},
	["palm_down_hand_tone3"] = {
		names = {"palm_down_hand_medium_skin_tone"},
		codepoints = {129779, 127997},
	},
	["palm_down_hand_tone4"] = {
		names = {"palm_down_hand_medium_dark_skin_tone"},
		codepoints = {129779, 127998},
	},
	["palm_down_hand_tone5"] = {
		names = {"palm_down_hand_dark_skin_tone"},
		codepoints = {129779, 127999},
	},
	["palm_up_hand_tone1"] = {
		names = {"palm_up_hand_light_skin_tone"},
		codepoints = {129780, 127995},
	},
	["palm_up_hand_tone2"] = {
		names = {"palm_up_hand_medium_light_skin_tone"},
		codepoints = {129780, 127996},
	},
	["palm_up_hand_tone3"] = {
		names = {"palm_up_hand_medium_skin_tone"},
		codepoints = {129780, 127997},
	},
	["palm_up_hand_tone4"] = {
		names = {"palm_up_hand_medium_dark_skin_tone"},
		codepoints = {129780, 127998},
	},
	["palm_up_hand_tone5"] = {
		names = {"palm_up_hand_dark_skin_tone"},
		codepoints = {129780, 127999},
	},
	["point_left_tone1"] = {
		names = {},
		codepoints = {128072, 127995},
	},
	["point_left_tone2"] = {
		names = {},
		codepoints = {128072, 127996},
	},
	["point_left_tone3"] = {
		names = {},
		codepoints = {128072, 127997},
	},
	["point_left_tone4"] = {
		names = {},
		codepoints = {128072, 127998},
	},
	["point_left_tone5"] = {
		names = {},
		codepoints = {128072, 127999},
	},
	["point_right_tone1"] = {
		names = {},
		codepoints = {128073, 127995},
	},
	["point_right_tone2"] = {
		names = {},
		codepoints = {128073, 127996},
	},
	["point_right_tone3"] = {
		names = {},
		codepoints = {128073, 127997},
	},
	["point_right_tone4"] = {
		names = {},
		codepoints = {128073, 127998},
	},
	["point_right_tone5"] = {
		names = {},
		codepoints = {128073, 127999},
	},
	["point_up_2_tone1"] = {
		names = {},
		codepoints = {128070, 127995},
	},
	["point_up_2_tone2"] = {
		names = {},
		codepoints = {128070, 127996},
	},
	["point_up_2_tone3"] = {
		names = {},
		codepoints = {128070, 127997},
	},
	["point_up_2_tone4"] = {
		names = {},
		codepoints = {128070, 127998},
	},
	["point_up_2_tone5"] = {
		names = {},
		codepoints = {128070, 127999},
	},
	["point_down_tone1"] = {
		names = {},
		codepoints = {128071, 127995},
	},
	["point_down_tone2"] = {
		names = {},
		codepoints = {128071, 127996},
	},
	["point_down_tone3"] = {
		names = {},
		codepoints = {128071, 127997},
	},
	["point_down_tone4"] = {
		names = {},
		codepoints = {128071, 127998},
	},
	["point_down_tone5"] = {
		names = {},
		codepoints = {128071, 127999},
	},
	["point_up_tone1"] = {
		names = {},
		codepoints = {9757, 127995},
	},
	["point_up_tone2"] = {
		names = {},
		codepoints = {9757, 127996},
	},
	["point_up_tone3"] = {
		names = {},
		codepoints = {9757, 127997},
	},
	["point_up_tone4"] = {
		names = {},
		codepoints = {9757, 127998},
	},
	["point_up_tone5"] = {
		names = {},
		codepoints = {9757, 127999},
	},
	["raised_hand_tone1"] = {
		names = {},
		codepoints = {9995, 127995},
	},
	["raised_hand_tone2"] = {
		names = {},
		codepoints = {9995, 127996},
	},
	["raised_hand_tone3"] = {
		names = {},
		codepoints = {9995, 127997},
	},
	["raised_hand_tone4"] = {
		names = {},
		codepoints = {9995, 127998},
	},
	["raised_hand_tone5"] = {
		names = {},
		codepoints = {9995, 127999},
	},
	["raised_back_of_hand_tone1"] = {
		names = {"back_of_hand_tone1"},
		codepoints = {129306, 127995},
	},
	["raised_back_of_hand_tone2"] = {
		names = {"back_of_hand_tone2"},
		codepoints = {129306, 127996},
	},
	["raised_back_of_hand_tone3"] = {
		names = {"back_of_hand_tone3"},
		codepoints = {129306, 127997},
	},
	["raised_back_of_hand_tone4"] = {
		names = {"back_of_hand_tone4"},
		codepoints = {129306, 127998},
	},
	["raised_back_of_hand_tone5"] = {
		names = {"back_of_hand_tone5"},
		codepoints = {129306, 127999},
	},
	["hand_splayed_tone1"] = {
		names = {"raised_hand_with_fingers_splayed_tone1"},
		codepoints = {128400, 127995},
	},
	["hand_splayed_tone2"] = {
		names = {"raised_hand_with_fingers_splayed_tone2"},
		codepoints = {128400, 127996},
	},
	["hand_splayed_tone3"] = {
		names = {"raised_hand_with_fingers_splayed_tone3"},
		codepoints = {128400, 127997},
	},
	["hand_splayed_tone4"] = {
		names = {"raised_hand_with_fingers_splayed_tone4"},
		codepoints = {128400, 127998},
	},
	["hand_splayed_tone5"] = {
		names = {"raised_hand_with_fingers_splayed_tone5"},
		codepoints = {128400, 127999},
	},
	["vulcan_tone1"] = {
		names = {"raised_hand_with_part_between_middle_and_ring_fingers_tone1"},
		codepoints = {128406, 127995},
	},
	["vulcan_tone2"] = {
		names = {"raised_hand_with_part_between_middle_and_ring_fingers_tone2"},
		codepoints = {128406, 127996},
	},
	["vulcan_tone3"] = {
		names = {"raised_hand_with_part_between_middle_and_ring_fingers_tone3"},
		codepoints = {128406, 127997},
	},
	["vulcan_tone4"] = {
		names = {"raised_hand_with_part_between_middle_and_ring_fingers_tone4"},
		codepoints = {128406, 127998},
	},
	["vulcan_tone5"] = {
		names = {"raised_hand_with_part_between_middle_and_ring_fingers_tone5"},
		codepoints = {128406, 127999},
	},
	["wave_tone1"] = {
		names = {},
		codepoints = {128075, 127995},
	},
	["wave_tone2"] = {
		names = {},
		codepoints = {128075, 127996},
	},
	["wave_tone3"] = {
		names = {},
		codepoints = {128075, 127997},
	},
	["wave_tone4"] = {
		names = {},
		codepoints = {128075, 127998},
	},
	["wave_tone5"] = {
		names = {},
		codepoints = {128075, 127999},
	},
	["call_me_tone1"] = {
		names = {"call_me_hand_tone1"},
		codepoints = {129305, 127995},
	},
	["call_me_tone2"] = {
		names = {"call_me_hand_tone2"},
		codepoints = {129305, 127996},
	},
	["call_me_tone3"] = {
		names = {"call_me_hand_tone3"},
		codepoints = {129305, 127997},
	},
	["call_me_tone4"] = {
		names = {"call_me_hand_tone4"},
		codepoints = {129305, 127998},
	},
	["call_me_tone5"] = {
		names = {"call_me_hand_tone5"},
		codepoints = {129305, 127999},
	},
	["leftwards_hand_tone1"] = {
		names = {"leftwards_hand_light_skin_tone"},
		codepoints = {129778, 127995},
	},
	["leftwards_hand_tone2"] = {
		names = {"leftwards_hand_medium_light_skin_tone"},
		codepoints = {129778, 127996},
	},
	["leftwards_hand_tone3"] = {
		names = {"leftwards_hand_medium_skin_tone"},
		codepoints = {129778, 127997},
	},
	["leftwards_hand_tone4"] = {
		names = {"leftwards_hand_medium_dark_skin_tone"},
		codepoints = {129778, 127998},
	},
	["leftwards_hand_tone5"] = {
		names = {"leftwards_hand_dark_skin_tone"},
		codepoints = {129778, 127999},
	},
	["rightwards_hand_tone1"] = {
		names = {"rightwards_hand_light_skin_tone"},
		codepoints = {129777, 127995},
	},
	["rightwards_hand_tone2"] = {
		names = {"rightwards_hand_medium_light_skin_tone"},
		codepoints = {129777, 127996},
	},
	["rightwards_hand_tone3"] = {
		names = {"rightwards_hand_medium_skin_tone"},
		codepoints = {129777, 127997},
	},
	["rightwards_hand_tone4"] = {
		names = {"rightwards_hand_medium_dark_skin_tone"},
		codepoints = {129777, 127998},
	},
	["rightwards_hand_tone5"] = {
		names = {"rightwards_hand_dark_skin_tone"},
		codepoints = {129777, 127999},
	},
	["muscle_tone1"] = {
		names = {},
		codepoints = {128170, 127995},
	},
	["muscle_tone2"] = {
		names = {},
		codepoints = {128170, 127996},
	},
	["muscle_tone3"] = {
		names = {},
		codepoints = {128170, 127997},
	},
	["muscle_tone4"] = {
		names = {},
		codepoints = {128170, 127998},
	},
	["muscle_tone5"] = {
		names = {},
		codepoints = {128170, 127999},
	},
	["middle_finger_tone1"] = {
		names = {"reversed_hand_with_middle_finger_extended_tone1"},
		codepoints = {128405, 127995},
	},
	["middle_finger_tone2"] = {
		names = {"reversed_hand_with_middle_finger_extended_tone2"},
		codepoints = {128405, 127996},
	},
	["middle_finger_tone3"] = {
		names = {"reversed_hand_with_middle_finger_extended_tone3"},
		codepoints = {128405, 127997},
	},
	["middle_finger_tone4"] = {
		names = {"reversed_hand_with_middle_finger_extended_tone4"},
		codepoints = {128405, 127998},
	},
	["middle_finger_tone5"] = {
		names = {"reversed_hand_with_middle_finger_extended_tone5"},
		codepoints = {128405, 127999},
	},
	["writing_hand_tone1"] = {
		names = {},
		codepoints = {9997, 127995},
	},
	["writing_hand_tone2"] = {
		names = {},
		codepoints = {9997, 127996},
	},
	["writing_hand_tone3"] = {
		names = {},
		codepoints = {9997, 127997},
	},
	["writing_hand_tone4"] = {
		names = {},
		codepoints = {9997, 127998},
	},
	["writing_hand_tone5"] = {
		names = {},
		codepoints = {9997, 127999},
	},
	["pray_tone1"] = {
		names = {},
		codepoints = {128591, 127995},
	},
	["pray_tone2"] = {
		names = {},
		codepoints = {128591, 127996},
	},
	["pray_tone3"] = {
		names = {},
		codepoints = {128591, 127997},
	},
	["pray_tone4"] = {
		names = {},
		codepoints = {128591, 127998},
	},
	["pray_tone5"] = {
		names = {},
		codepoints = {128591, 127999},
	},
	["index_pointing_at_the_viewer_tone1"] = {
		names = {"index_pointing_at_the_viewer_light_skin_tone"},
		codepoints = {129781, 127995},
	},
	["index_pointing_at_the_viewer_tone2"] = {
		names = {"index_pointing_at_the_viewer_medium_light_skin_tone"},
		codepoints = {129781, 127996},
	},
	["index_pointing_at_the_viewer_tone3"] = {
		names = {"index_pointing_at_the_viewer_medium_skin_tone"},
		codepoints = {129781, 127997},
	},
	["index_pointing_at_the_viewer_tone4"] = {
		names = {"index_pointing_at_the_viewer_medium_dark_skin_tone"},
		codepoints = {129781, 127998},
	},
	["index_pointing_at_the_viewer_tone5"] = {
		names = {"index_pointing_at_the_viewer_dark_skin_tone"},
		codepoints = {129781, 127999},
	},
	["foot_tone1"] = {
		names = {"foot_light_skin_tone"},
		codepoints = {129462, 127995},
	},
	["foot_tone2"] = {
		names = {"foot_medium_light_skin_tone"},
		codepoints = {129462, 127996},
	},
	["foot_tone3"] = {
		names = {"foot_medium_skin_tone"},
		codepoints = {129462, 127997},
	},
	["foot_tone4"] = {
		names = {"foot_medium_dark_skin_tone"},
		codepoints = {129462, 127998},
	},
	["foot_tone5"] = {
		names = {"foot_dark_skin_tone"},
		codepoints = {129462, 127999},
	},
	["leg_tone1"] = {
		names = {"leg_light_skin_tone"},
		codepoints = {129461, 127995},
	},
	["leg_tone2"] = {
		names = {"leg_medium_light_skin_tone"},
		codepoints = {129461, 127996},
	},
	["leg_tone3"] = {
		names = {"leg_medium_skin_tone"},
		codepoints = {129461, 127997},
	},
	["leg_tone4"] = {
		names = {"leg_medium_dark_skin_tone"},
		codepoints = {129461, 127998},
	},
	["leg_tone5"] = {
		names = {"leg_dark_skin_tone"},
		codepoints = {129461, 127999},
	},
	["ear_tone1"] = {
		names = {},
		codepoints = {128066, 127995},
	},
	["ear_tone2"] = {
		names = {},
		codepoints = {128066, 127996},
	},
	["ear_tone3"] = {
		names = {},
		codepoints = {128066, 127997},
	},
	["ear_tone4"] = {
		names = {},
		codepoints = {128066, 127998},
	},
	["ear_tone5"] = {
		names = {},
		codepoints = {128066, 127999},
	},
	["ear_with_hearing_aid_tone1"] = {
		names = {"ear_with_hearing_aid_light_skin_tone"},
		codepoints = {129467, 127995},
	},
	["ear_with_hearing_aid_tone2"] = {
		names = {"ear_with_hearing_aid_medium_light_skin_tone"},
		codepoints = {129467, 127996},
	},
	["ear_with_hearing_aid_tone3"] = {
		names = {"ear_with_hearing_aid_medium_skin_tone"},
		codepoints = {129467, 127997},
	},
	["ear_with_hearing_aid_tone4"] = {
		names = {"ear_with_hearing_aid_medium_dark_skin_tone"},
		codepoints = {129467, 127998},
	},
	["ear_with_hearing_aid_tone5"] = {
		names = {"ear_with_hearing_aid_dark_skin_tone"},
		codepoints = {129467, 127999},
	},
	["nose_tone1"] = {
		names = {},
		codepoints = {128067, 127995},
	},
	["nose_tone2"] = {
		names = {},
		codepoints = {128067, 127996},
	},
	["nose_tone3"] = {
		names = {},
		codepoints = {128067, 127997},
	},
	["nose_tone4"] = {
		names = {},
		codepoints = {128067, 127998},
	},
	["nose_tone5"] = {
		names = {},
		codepoints = {128067, 127999},
	},
	["baby_tone1"] = {
		names = {},
		codepoints = {128118, 127995},
	},
	["baby_tone2"] = {
		names = {},
		codepoints = {128118, 127996},
	},
	["baby_tone3"] = {
		names = {},
		codepoints = {128118, 127997},
	},
	["baby_tone4"] = {
		names = {},
		codepoints = {128118, 127998},
	},
	["baby_tone5"] = {
		names = {},
		codepoints = {128118, 127999},
	},
	["child_tone1"] = {
		names = {"child_light_skin_tone"},
		codepoints = {129490, 127995},
	},
	["child_tone2"] = {
		names = {"child_medium_light_skin_tone"},
		codepoints = {129490, 127996},
	},
	["child_tone3"] = {
		names = {"child_medium_skin_tone"},
		codepoints = {129490, 127997},
	},
	["child_tone4"] = {
		names = {"child_medium_dark_skin_tone"},
		codepoints = {129490, 127998},
	},
	["child_tone5"] = {
		names = {"child_dark_skin_tone"},
		codepoints = {129490, 127999},
	},
	["girl_tone1"] = {
		names = {},
		codepoints = {128103, 127995},
	},
	["girl_tone2"] = {
		names = {},
		codepoints = {128103, 127996},
	},
	["girl_tone3"] = {
		names = {},
		codepoints = {128103, 127997},
	},
	["girl_tone4"] = {
		names = {},
		codepoints = {128103, 127998},
	},
	["girl_tone5"] = {
		names = {},
		codepoints = {128103, 127999},
	},
	["boy_tone1"] = {
		names = {},
		codepoints = {128102, 127995},
	},
	["boy_tone2"] = {
		names = {},
		codepoints = {128102, 127996},
	},
	["boy_tone3"] = {
		names = {},
		codepoints = {128102, 127997},
	},
	["boy_tone4"] = {
		names = {},
		codepoints = {128102, 127998},
	},
	["boy_tone5"] = {
		names = {},
		codepoints = {128102, 127999},
	},
	["adult_tone1"] = {
		names = {"adult_light_skin_tone"},
		codepoints = {129489, 127995},
	},
	["adult_tone2"] = {
		names = {"adult_medium_light_skin_tone"},
		codepoints = {129489, 127996},
	},
	["adult_tone3"] = {
		names = {"adult_medium_skin_tone"},
		codepoints = {129489, 127997},
	},
	["adult_tone4"] = {
		names = {"adult_medium_dark_skin_tone"},
		codepoints = {129489, 127998},
	},
	["adult_tone5"] = {
		names = {"adult_dark_skin_tone"},
		codepoints = {129489, 127999},
	},
	["woman_tone1"] = {
		names = {},
		codepoints = {128105, 127995},
	},
	["woman_tone2"] = {
		names = {},
		codepoints = {128105, 127996},
	},
	["woman_tone3"] = {
		names = {},
		codepoints = {128105, 127997},
	},
	["woman_tone4"] = {
		names = {},
		codepoints = {128105, 127998},
	},
	["woman_tone5"] = {
		names = {},
		codepoints = {128105, 127999},
	},
	["man_tone1"] = {
		names = {},
		codepoints = {128104, 127995},
	},
	["man_tone2"] = {
		names = {},
		codepoints = {128104, 127996},
	},
	["man_tone3"] = {
		names = {},
		codepoints = {128104, 127997},
	},
	["man_tone4"] = {
		names = {},
		codepoints = {128104, 127998},
	},
	["man_tone5"] = {
		names = {},
		codepoints = {128104, 127999},
	},
	["person_tone1_curly_hair"] = {
		names = {"person_light_skin_tone_curly_hair"},
		codepoints = {129489, 127995, 8205, 129457},
	},
	["person_tone2_curly_hair"] = {
		names = {"person_medium_light_skin_tone_curly_hair"},
		codepoints = {129489, 127996, 8205, 129457},
	},
	["person_tone3_curly_hair"] = {
		names = {"person_medium_skin_tone_curly_hair"},
		codepoints = {129489, 127997, 8205, 129457},
	},
	["person_tone4_curly_hair"] = {
		names = {"person_medium_dark_skin_tone_curly_hair"},
		codepoints = {129489, 127998, 8205, 129457},
	},
	["person_tone5_curly_hair"] = {
		names = {"person_dark_skin_tone_curly_hair"},
		codepoints = {129489, 127999, 8205, 129457},
	},
	["woman_curly_haired_tone1"] = {
		names = {"woman_curly_haired_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 129457},
	},
	["woman_curly_haired_tone2"] = {
		names = {"woman_curly_haired_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 129457},
	},
	["woman_curly_haired_tone3"] = {
		names = {"woman_curly_haired_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 129457},
	},
	["woman_curly_haired_tone4"] = {
		names = {"woman_curly_haired_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 129457},
	},
	["woman_curly_haired_tone5"] = {
		names = {"woman_curly_haired_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 129457},
	},
	["man_curly_haired_tone1"] = {
		names = {"man_curly_haired_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 129457},
	},
	["man_curly_haired_tone2"] = {
		names = {"man_curly_haired_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 129457},
	},
	["man_curly_haired_tone3"] = {
		names = {"man_curly_haired_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 129457},
	},
	["man_curly_haired_tone4"] = {
		names = {"man_curly_haired_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 129457},
	},
	["man_curly_haired_tone5"] = {
		names = {"man_curly_haired_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 129457},
	},
	["person_tone1_red_hair"] = {
		names = {"person_light_skin_tone_red_hair"},
		codepoints = {129489, 127995, 8205, 129456},
	},
	["person_tone2_red_hair"] = {
		names = {"person_medium_light_skin_tone_red_hair"},
		codepoints = {129489, 127996, 8205, 129456},
	},
	["person_tone3_red_hair"] = {
		names = {"person_medium_skin_tone_red_hair"},
		codepoints = {129489, 127997, 8205, 129456},
	},
	["person_tone4_red_hair"] = {
		names = {"person_medium_dark_skin_tone_red_hair"},
		codepoints = {129489, 127998, 8205, 129456},
	},
	["person_tone5_red_hair"] = {
		names = {"person_dark_skin_tone_red_hair"},
		codepoints = {129489, 127999, 8205, 129456},
	},
	["woman_red_haired_tone1"] = {
		names = {"woman_red_haired_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 129456},
	},
	["woman_red_haired_tone2"] = {
		names = {"woman_red_haired_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 129456},
	},
	["woman_red_haired_tone3"] = {
		names = {"woman_red_haired_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 129456},
	},
	["woman_red_haired_tone4"] = {
		names = {"woman_red_haired_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 129456},
	},
	["woman_red_haired_tone5"] = {
		names = {"woman_red_haired_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 129456},
	},
	["man_red_haired_tone1"] = {
		names = {"man_red_haired_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 129456},
	},
	["man_red_haired_tone2"] = {
		names = {"man_red_haired_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 129456},
	},
	["man_red_haired_tone3"] = {
		names = {"man_red_haired_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 129456},
	},
	["man_red_haired_tone4"] = {
		names = {"man_red_haired_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 129456},
	},
	["man_red_haired_tone5"] = {
		names = {"man_red_haired_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 129456},
	},
	["blond_haired_person_tone1"] = {
		names = {"person_with_blond_hair_tone1"},
		codepoints = {128113, 127995},
	},
	["blond_haired_person_tone2"] = {
		names = {"person_with_blond_hair_tone2"},
		codepoints = {128113, 127996},
	},
	["blond_haired_person_tone3"] = {
		names = {"person_with_blond_hair_tone3"},
		codepoints = {128113, 127997},
	},
	["blond_haired_person_tone4"] = {
		names = {"person_with_blond_hair_tone4"},
		codepoints = {128113, 127998},
	},
	["blond_haired_person_tone5"] = {
		names = {"person_with_blond_hair_tone5"},
		codepoints = {128113, 127999},
	},
	["blond_haired_woman_tone1"] = {
		names = {"blond_haired_woman_light_skin_tone"},
		codepoints = {128113, 127995, 8205, 9792, 65039},
	},
	["blond_haired_woman_tone2"] = {
		names = {"blond_haired_woman_medium_light_skin_tone"},
		codepoints = {128113, 127996, 8205, 9792, 65039},
	},
	["blond_haired_woman_tone3"] = {
		names = {"blond_haired_woman_medium_skin_tone"},
		codepoints = {128113, 127997, 8205, 9792, 65039},
	},
	["blond_haired_woman_tone4"] = {
		names = {"blond_haired_woman_medium_dark_skin_tone"},
		codepoints = {128113, 127998, 8205, 9792, 65039},
	},
	["blond_haired_woman_tone5"] = {
		names = {"blond_haired_woman_dark_skin_tone"},
		codepoints = {128113, 127999, 8205, 9792, 65039},
	},
	["blond_haired_man_tone1"] = {
		names = {"blond_haired_man_light_skin_tone"},
		codepoints = {128113, 127995, 8205, 9794, 65039},
	},
	["blond_haired_man_tone2"] = {
		names = {"blond_haired_man_medium_light_skin_tone"},
		codepoints = {128113, 127996, 8205, 9794, 65039},
	},
	["blond_haired_man_tone3"] = {
		names = {"blond_haired_man_medium_skin_tone"},
		codepoints = {128113, 127997, 8205, 9794, 65039},
	},
	["blond_haired_man_tone4"] = {
		names = {"blond_haired_man_medium_dark_skin_tone"},
		codepoints = {128113, 127998, 8205, 9794, 65039},
	},
	["blond_haired_man_tone5"] = {
		names = {"blond_haired_man_dark_skin_tone"},
		codepoints = {128113, 127999, 8205, 9794, 65039},
	},
	["person_tone1_white_hair"] = {
		names = {"person_light_skin_tone_white_hair"},
		codepoints = {129489, 127995, 8205, 129459},
	},
	["person_tone2_white_hair"] = {
		names = {"person_medium_light_skin_tone_white_hair"},
		codepoints = {129489, 127996, 8205, 129459},
	},
	["person_tone3_white_hair"] = {
		names = {"person_medium_skin_tone_white_hair"},
		codepoints = {129489, 127997, 8205, 129459},
	},
	["person_tone4_white_hair"] = {
		names = {"person_medium_dark_skin_tone_white_hair"},
		codepoints = {129489, 127998, 8205, 129459},
	},
	["person_tone5_white_hair"] = {
		names = {"person_dark_skin_tone_white_hair"},
		codepoints = {129489, 127999, 8205, 129459},
	},
	["woman_white_haired_tone1"] = {
		names = {"woman_white_haired_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 129459},
	},
	["woman_white_haired_tone2"] = {
		names = {"woman_white_haired_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 129459},
	},
	["woman_white_haired_tone3"] = {
		names = {"woman_white_haired_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 129459},
	},
	["woman_white_haired_tone4"] = {
		names = {"woman_white_haired_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 129459},
	},
	["woman_white_haired_tone5"] = {
		names = {"woman_white_haired_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 129459},
	},
	["man_white_haired_tone1"] = {
		names = {"man_white_haired_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 129459},
	},
	["man_white_haired_tone2"] = {
		names = {"man_white_haired_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 129459},
	},
	["man_white_haired_tone3"] = {
		names = {"man_white_haired_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 129459},
	},
	["man_white_haired_tone4"] = {
		names = {"man_white_haired_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 129459},
	},
	["man_white_haired_tone5"] = {
		names = {"man_white_haired_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 129459},
	},
	["person_tone1_bald"] = {
		names = {"person_light_skin_tone_bald"},
		codepoints = {129489, 127995, 8205, 129458},
	},
	["person_tone2_bald"] = {
		names = {"person_medium_light_skin_tone_bald"},
		codepoints = {129489, 127996, 8205, 129458},
	},
	["person_tone3_bald"] = {
		names = {"person_medium_skin_tone_bald"},
		codepoints = {129489, 127997, 8205, 129458},
	},
	["person_tone4_bald"] = {
		names = {"person_medium_dark_skin_tone_bald"},
		codepoints = {129489, 127998, 8205, 129458},
	},
	["person_tone5_bald"] = {
		names = {"person_dark_skin_tone_bald"},
		codepoints = {129489, 127999, 8205, 129458},
	},
	["woman_bald_tone1"] = {
		names = {"woman_bald_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 129458},
	},
	["woman_bald_tone2"] = {
		names = {"woman_bald_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 129458},
	},
	["woman_bald_tone3"] = {
		names = {"woman_bald_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 129458},
	},
	["woman_bald_tone4"] = {
		names = {"woman_bald_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 129458},
	},
	["woman_bald_tone5"] = {
		names = {"woman_bald_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 129458},
	},
	["man_bald_tone1"] = {
		names = {"man_bald_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 129458},
	},
	["man_bald_tone2"] = {
		names = {"man_bald_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 129458},
	},
	["man_bald_tone3"] = {
		names = {"man_bald_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 129458},
	},
	["man_bald_tone4"] = {
		names = {"man_bald_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 129458},
	},
	["man_bald_tone5"] = {
		names = {"man_bald_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 129458},
	},
	["bearded_person_tone1"] = {
		names = {"bearded_person_light_skin_tone"},
		codepoints = {129492, 127995},
	},
	["bearded_person_tone2"] = {
		names = {"bearded_person_medium_light_skin_tone"},
		codepoints = {129492, 127996},
	},
	["bearded_person_tone3"] = {
		names = {"bearded_person_medium_skin_tone"},
		codepoints = {129492, 127997},
	},
	["bearded_person_tone4"] = {
		names = {"bearded_person_medium_dark_skin_tone"},
		codepoints = {129492, 127998},
	},
	["bearded_person_tone5"] = {
		names = {"bearded_person_dark_skin_tone"},
		codepoints = {129492, 127999},
	},
	["woman_tone1_beard"] = {
		names = {"woman_light_skin_tone_beard"},
		codepoints = {129492, 127995, 8205, 9792, 65039},
	},
	["woman_tone2_beard"] = {
		names = {"woman_medium_light_skin_tone_beard"},
		codepoints = {129492, 127996, 8205, 9792, 65039},
	},
	["woman_tone3_beard"] = {
		names = {"woman_medium_skin_tone_beard"},
		codepoints = {129492, 127997, 8205, 9792, 65039},
	},
	["woman_tone4_beard"] = {
		names = {"woman_medium_dark_skin_tone_beard"},
		codepoints = {129492, 127998, 8205, 9792, 65039},
	},
	["woman_tone5_beard"] = {
		names = {"woman_dark_skin_tone_beard"},
		codepoints = {129492, 127999, 8205, 9792, 65039},
	},
	["man_tone1_beard"] = {
		names = {"man_light_skin_tone_beard"},
		codepoints = {129492, 127995, 8205, 9794, 65039},
	},
	["man_tone2_beard"] = {
		names = {"man_medium_light_skin_tone_beard"},
		codepoints = {129492, 127996, 8205, 9794, 65039},
	},
	["man_tone3_beard"] = {
		names = {"man_medium_skin_tone_beard"},
		codepoints = {129492, 127997, 8205, 9794, 65039},
	},
	["man_tone4_beard"] = {
		names = {"man_medium_dark_skin_tone_beard"},
		codepoints = {129492, 127998, 8205, 9794, 65039},
	},
	["man_tone5_beard"] = {
		names = {"man_dark_skin_tone_beard"},
		codepoints = {129492, 127999, 8205, 9794, 65039},
	},
	["older_adult_tone1"] = {
		names = {"older_adult_light_skin_tone"},
		codepoints = {129491, 127995},
	},
	["older_adult_tone2"] = {
		names = {"older_adult_medium_light_skin_tone"},
		codepoints = {129491, 127996},
	},
	["older_adult_tone3"] = {
		names = {"older_adult_medium_skin_tone"},
		codepoints = {129491, 127997},
	},
	["older_adult_tone4"] = {
		names = {"older_adult_medium_dark_skin_tone"},
		codepoints = {129491, 127998},
	},
	["older_adult_tone5"] = {
		names = {"older_adult_dark_skin_tone"},
		codepoints = {129491, 127999},
	},
	["older_woman_tone1"] = {
		names = {"grandma_tone1"},
		codepoints = {128117, 127995},
	},
	["older_woman_tone2"] = {
		names = {"grandma_tone2"},
		codepoints = {128117, 127996},
	},
	["older_woman_tone3"] = {
		names = {"grandma_tone3"},
		codepoints = {128117, 127997},
	},
	["older_woman_tone4"] = {
		names = {"grandma_tone4"},
		codepoints = {128117, 127998},
	},
	["older_woman_tone5"] = {
		names = {"grandma_tone5"},
		codepoints = {128117, 127999},
	},
	["older_man_tone1"] = {
		names = {},
		codepoints = {128116, 127995},
	},
	["older_man_tone2"] = {
		names = {},
		codepoints = {128116, 127996},
	},
	["older_man_tone3"] = {
		names = {},
		codepoints = {128116, 127997},
	},
	["older_man_tone4"] = {
		names = {},
		codepoints = {128116, 127998},
	},
	["older_man_tone5"] = {
		names = {},
		codepoints = {128116, 127999},
	},
	["man_with_chinese_cap_tone1"] = {
		names = {"man_with_gua_pi_mao_tone1"},
		codepoints = {128114, 127995},
	},
	["man_with_chinese_cap_tone2"] = {
		names = {"man_with_gua_pi_mao_tone2"},
		codepoints = {128114, 127996},
	},
	["man_with_chinese_cap_tone3"] = {
		names = {"man_with_gua_pi_mao_tone3"},
		codepoints = {128114, 127997},
	},
	["man_with_chinese_cap_tone4"] = {
		names = {"man_with_gua_pi_mao_tone4"},
		codepoints = {128114, 127998},
	},
	["man_with_chinese_cap_tone5"] = {
		names = {"man_with_gua_pi_mao_tone5"},
		codepoints = {128114, 127999},
	},
	["person_wearing_turban_tone1"] = {
		names = {"man_with_turban_tone1"},
		codepoints = {128115, 127995},
	},
	["person_wearing_turban_tone2"] = {
		names = {"man_with_turban_tone2"},
		codepoints = {128115, 127996},
	},
	["person_wearing_turban_tone3"] = {
		names = {"man_with_turban_tone3"},
		codepoints = {128115, 127997},
	},
	["person_wearing_turban_tone4"] = {
		names = {"man_with_turban_tone4"},
		codepoints = {128115, 127998},
	},
	["person_wearing_turban_tone5"] = {
		names = {"man_with_turban_tone5"},
		codepoints = {128115, 127999},
	},
	["woman_wearing_turban_tone1"] = {
		names = {"woman_wearing_turban_light_skin_tone"},
		codepoints = {128115, 127995, 8205, 9792, 65039},
	},
	["woman_wearing_turban_tone2"] = {
		names = {"woman_wearing_turban_medium_light_skin_tone"},
		codepoints = {128115, 127996, 8205, 9792, 65039},
	},
	["woman_wearing_turban_tone3"] = {
		names = {"woman_wearing_turban_medium_skin_tone"},
		codepoints = {128115, 127997, 8205, 9792, 65039},
	},
	["woman_wearing_turban_tone4"] = {
		names = {"woman_wearing_turban_medium_dark_skin_tone"},
		codepoints = {128115, 127998, 8205, 9792, 65039},
	},
	["woman_wearing_turban_tone5"] = {
		names = {"woman_wearing_turban_dark_skin_tone"},
		codepoints = {128115, 127999, 8205, 9792, 65039},
	},
	["man_wearing_turban_tone1"] = {
		names = {"man_wearing_turban_light_skin_tone"},
		codepoints = {128115, 127995, 8205, 9794, 65039},
	},
	["man_wearing_turban_tone2"] = {
		names = {"man_wearing_turban_medium_light_skin_tone"},
		codepoints = {128115, 127996, 8205, 9794, 65039},
	},
	["man_wearing_turban_tone3"] = {
		names = {"man_wearing_turban_medium_skin_tone"},
		codepoints = {128115, 127997, 8205, 9794, 65039},
	},
	["man_wearing_turban_tone4"] = {
		names = {"man_wearing_turban_medium_dark_skin_tone"},
		codepoints = {128115, 127998, 8205, 9794, 65039},
	},
	["man_wearing_turban_tone5"] = {
		names = {"man_wearing_turban_dark_skin_tone"},
		codepoints = {128115, 127999, 8205, 9794, 65039},
	},
	["woman_with_headscarf_tone1"] = {
		names = {"woman_with_headscarf_light_skin_tone"},
		codepoints = {129493, 127995},
	},
	["woman_with_headscarf_tone2"] = {
		names = {"woman_with_headscarf_medium_light_skin_tone"},
		codepoints = {129493, 127996},
	},
	["woman_with_headscarf_tone3"] = {
		names = {"woman_with_headscarf_medium_skin_tone"},
		codepoints = {129493, 127997},
	},
	["woman_with_headscarf_tone4"] = {
		names = {"woman_with_headscarf_medium_dark_skin_tone"},
		codepoints = {129493, 127998},
	},
	["woman_with_headscarf_tone5"] = {
		names = {"woman_with_headscarf_dark_skin_tone"},
		codepoints = {129493, 127999},
	},
	["police_officer_tone1"] = {
		names = {"cop_tone1"},
		codepoints = {128110, 127995},
	},
	["police_officer_tone2"] = {
		names = {"cop_tone2"},
		codepoints = {128110, 127996},
	},
	["police_officer_tone3"] = {
		names = {"cop_tone3"},
		codepoints = {128110, 127997},
	},
	["police_officer_tone4"] = {
		names = {"cop_tone4"},
		codepoints = {128110, 127998},
	},
	["police_officer_tone5"] = {
		names = {"cop_tone5"},
		codepoints = {128110, 127999},
	},
	["woman_police_officer_tone1"] = {
		names = {"woman_police_officer_light_skin_tone"},
		codepoints = {128110, 127995, 8205, 9792, 65039},
	},
	["woman_police_officer_tone2"] = {
		names = {"woman_police_officer_medium_light_skin_tone"},
		codepoints = {128110, 127996, 8205, 9792, 65039},
	},
	["woman_police_officer_tone3"] = {
		names = {"woman_police_officer_medium_skin_tone"},
		codepoints = {128110, 127997, 8205, 9792, 65039},
	},
	["woman_police_officer_tone4"] = {
		names = {"woman_police_officer_medium_dark_skin_tone"},
		codepoints = {128110, 127998, 8205, 9792, 65039},
	},
	["woman_police_officer_tone5"] = {
		names = {"woman_police_officer_dark_skin_tone"},
		codepoints = {128110, 127999, 8205, 9792, 65039},
	},
	["man_police_officer_tone1"] = {
		names = {"man_police_officer_light_skin_tone"},
		codepoints = {128110, 127995, 8205, 9794, 65039},
	},
	["man_police_officer_tone2"] = {
		names = {"man_police_officer_medium_light_skin_tone"},
		codepoints = {128110, 127996, 8205, 9794, 65039},
	},
	["man_police_officer_tone3"] = {
		names = {"man_police_officer_medium_skin_tone"},
		codepoints = {128110, 127997, 8205, 9794, 65039},
	},
	["man_police_officer_tone4"] = {
		names = {"man_police_officer_medium_dark_skin_tone"},
		codepoints = {128110, 127998, 8205, 9794, 65039},
	},
	["man_police_officer_tone5"] = {
		names = {"man_police_officer_dark_skin_tone"},
		codepoints = {128110, 127999, 8205, 9794, 65039},
	},
	["construction_worker_tone1"] = {
		names = {},
		codepoints = {128119, 127995},
	},
	["construction_worker_tone2"] = {
		names = {},
		codepoints = {128119, 127996},
	},
	["construction_worker_tone3"] = {
		names = {},
		codepoints = {128119, 127997},
	},
	["construction_worker_tone4"] = {
		names = {},
		codepoints = {128119, 127998},
	},
	["construction_worker_tone5"] = {
		names = {},
		codepoints = {128119, 127999},
	},
	["woman_construction_worker_tone1"] = {
		names = {"woman_construction_worker_light_skin_tone"},
		codepoints = {128119, 127995, 8205, 9792, 65039},
	},
	["woman_construction_worker_tone2"] = {
		names = {"woman_construction_worker_medium_light_skin_tone"},
		codepoints = {128119, 127996, 8205, 9792, 65039},
	},
	["woman_construction_worker_tone3"] = {
		names = {"woman_construction_worker_medium_skin_tone"},
		codepoints = {128119, 127997, 8205, 9792, 65039},
	},
	["woman_construction_worker_tone4"] = {
		names = {"woman_construction_worker_medium_dark_skin_tone"},
		codepoints = {128119, 127998, 8205, 9792, 65039},
	},
	["woman_construction_worker_tone5"] = {
		names = {"woman_construction_worker_dark_skin_tone"},
		codepoints = {128119, 127999, 8205, 9792, 65039},
	},
	["man_construction_worker_tone1"] = {
		names = {"man_construction_worker_light_skin_tone"},
		codepoints = {128119, 127995, 8205, 9794, 65039},
	},
	["man_construction_worker_tone2"] = {
		names = {"man_construction_worker_medium_light_skin_tone"},
		codepoints = {128119, 127996, 8205, 9794, 65039},
	},
	["man_construction_worker_tone3"] = {
		names = {"man_construction_worker_medium_skin_tone"},
		codepoints = {128119, 127997, 8205, 9794, 65039},
	},
	["man_construction_worker_tone4"] = {
		names = {"man_construction_worker_medium_dark_skin_tone"},
		codepoints = {128119, 127998, 8205, 9794, 65039},
	},
	["man_construction_worker_tone5"] = {
		names = {"man_construction_worker_dark_skin_tone"},
		codepoints = {128119, 127999, 8205, 9794, 65039},
	},
	["guard_tone1"] = {
		names = {"guardsman_tone1"},
		codepoints = {128130, 127995},
	},
	["guard_tone2"] = {
		names = {"guardsman_tone2"},
		codepoints = {128130, 127996},
	},
	["guard_tone3"] = {
		names = {"guardsman_tone3"},
		codepoints = {128130, 127997},
	},
	["guard_tone4"] = {
		names = {"guardsman_tone4"},
		codepoints = {128130, 127998},
	},
	["guard_tone5"] = {
		names = {"guardsman_tone5"},
		codepoints = {128130, 127999},
	},
	["woman_guard_tone1"] = {
		names = {"woman_guard_light_skin_tone"},
		codepoints = {128130, 127995, 8205, 9792, 65039},
	},
	["woman_guard_tone2"] = {
		names = {"woman_guard_medium_light_skin_tone"},
		codepoints = {128130, 127996, 8205, 9792, 65039},
	},
	["woman_guard_tone3"] = {
		names = {"woman_guard_medium_skin_tone"},
		codepoints = {128130, 127997, 8205, 9792, 65039},
	},
	["woman_guard_tone4"] = {
		names = {"woman_guard_medium_dark_skin_tone"},
		codepoints = {128130, 127998, 8205, 9792, 65039},
	},
	["woman_guard_tone5"] = {
		names = {"woman_guard_dark_skin_tone"},
		codepoints = {128130, 127999, 8205, 9792, 65039},
	},
	["man_guard_tone1"] = {
		names = {"man_guard_light_skin_tone"},
		codepoints = {128130, 127995, 8205, 9794, 65039},
	},
	["man_guard_tone2"] = {
		names = {"man_guard_medium_light_skin_tone"},
		codepoints = {128130, 127996, 8205, 9794, 65039},
	},
	["man_guard_tone3"] = {
		names = {"man_guard_medium_skin_tone"},
		codepoints = {128130, 127997, 8205, 9794, 65039},
	},
	["man_guard_tone4"] = {
		names = {"man_guard_medium_dark_skin_tone"},
		codepoints = {128130, 127998, 8205, 9794, 65039},
	},
	["man_guard_tone5"] = {
		names = {"man_guard_dark_skin_tone"},
		codepoints = {128130, 127999, 8205, 9794, 65039},
	},
	["detective_tone1"] = {
		names = {"spy_tone1", "sleuth_or_spy_tone1"},
		codepoints = {128373, 127995},
	},
	["detective_tone2"] = {
		names = {"spy_tone2", "sleuth_or_spy_tone2"},
		codepoints = {128373, 127996},
	},
	["detective_tone3"] = {
		names = {"spy_tone3", "sleuth_or_spy_tone3"},
		codepoints = {128373, 127997},
	},
	["detective_tone4"] = {
		names = {"spy_tone4", "sleuth_or_spy_tone4"},
		codepoints = {128373, 127998},
	},
	["detective_tone5"] = {
		names = {"spy_tone5", "sleuth_or_spy_tone5"},
		codepoints = {128373, 127999},
	},
	["woman_detective_tone1"] = {
		names = {"woman_detective_light_skin_tone"},
		codepoints = {128373, 127995, 8205, 9792, 65039},
	},
	["woman_detective_tone2"] = {
		names = {"woman_detective_medium_light_skin_tone"},
		codepoints = {128373, 127996, 8205, 9792, 65039},
	},
	["woman_detective_tone3"] = {
		names = {"woman_detective_medium_skin_tone"},
		codepoints = {128373, 127997, 8205, 9792, 65039},
	},
	["woman_detective_tone4"] = {
		names = {"woman_detective_medium_dark_skin_tone"},
		codepoints = {128373, 127998, 8205, 9792, 65039},
	},
	["woman_detective_tone5"] = {
		names = {"woman_detective_dark_skin_tone"},
		codepoints = {128373, 127999, 8205, 9792, 65039},
	},
	["man_detective_tone1"] = {
		names = {"man_detective_light_skin_tone"},
		codepoints = {128373, 127995, 8205, 9794, 65039},
	},
	["man_detective_tone2"] = {
		names = {"man_detective_medium_light_skin_tone"},
		codepoints = {128373, 127996, 8205, 9794, 65039},
	},
	["man_detective_tone3"] = {
		names = {"man_detective_medium_skin_tone"},
		codepoints = {128373, 127997, 8205, 9794, 65039},
	},
	["man_detective_tone4"] = {
		names = {"man_detective_medium_dark_skin_tone"},
		codepoints = {128373, 127998, 8205, 9794, 65039},
	},
	["man_detective_tone5"] = {
		names = {"man_detective_dark_skin_tone"},
		codepoints = {128373, 127999, 8205, 9794, 65039},
	},
	["health_worker_tone1"] = {
		names = {"health_worker_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 9877, 65039},
	},
	["health_worker_tone2"] = {
		names = {"health_worker_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 9877, 65039},
	},
	["health_worker_tone3"] = {
		names = {"health_worker_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 9877, 65039},
	},
	["health_worker_tone4"] = {
		names = {"health_worker_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 9877, 65039},
	},
	["health_worker_tone5"] = {
		names = {"health_worker_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 9877, 65039},
	},
	["woman_health_worker_tone1"] = {
		names = {"woman_health_worker_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 9877, 65039},
	},
	["woman_health_worker_tone2"] = {
		names = {"woman_health_worker_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 9877, 65039},
	},
	["woman_health_worker_tone3"] = {
		names = {"woman_health_worker_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 9877, 65039},
	},
	["woman_health_worker_tone4"] = {
		names = {"woman_health_worker_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 9877, 65039},
	},
	["woman_health_worker_tone5"] = {
		names = {"woman_health_worker_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 9877, 65039},
	},
	["man_health_worker_tone1"] = {
		names = {"man_health_worker_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 9877, 65039},
	},
	["man_health_worker_tone2"] = {
		names = {"man_health_worker_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 9877, 65039},
	},
	["man_health_worker_tone3"] = {
		names = {"man_health_worker_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 9877, 65039},
	},
	["man_health_worker_tone4"] = {
		names = {"man_health_worker_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 9877, 65039},
	},
	["man_health_worker_tone5"] = {
		names = {"man_health_worker_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 9877, 65039},
	},
	["farmer_tone1"] = {
		names = {"farmer_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 127806},
	},
	["farmer_tone2"] = {
		names = {"farmer_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 127806},
	},
	["farmer_tone3"] = {
		names = {"farmer_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 127806},
	},
	["farmer_tone4"] = {
		names = {"farmer_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 127806},
	},
	["farmer_tone5"] = {
		names = {"farmer_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 127806},
	},
	["woman_farmer_tone1"] = {
		names = {"woman_farmer_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 127806},
	},
	["woman_farmer_tone2"] = {
		names = {"woman_farmer_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 127806},
	},
	["woman_farmer_tone3"] = {
		names = {"woman_farmer_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 127806},
	},
	["woman_farmer_tone4"] = {
		names = {"woman_farmer_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 127806},
	},
	["woman_farmer_tone5"] = {
		names = {"woman_farmer_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 127806},
	},
	["man_farmer_tone1"] = {
		names = {"man_farmer_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 127806},
	},
	["man_farmer_tone2"] = {
		names = {"man_farmer_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 127806},
	},
	["man_farmer_tone3"] = {
		names = {"man_farmer_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 127806},
	},
	["man_farmer_tone4"] = {
		names = {"man_farmer_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 127806},
	},
	["man_farmer_tone5"] = {
		names = {"man_farmer_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 127806},
	},
	["cook_tone1"] = {
		names = {"cook_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 127859},
	},
	["cook_tone2"] = {
		names = {"cook_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 127859},
	},
	["cook_tone3"] = {
		names = {"cook_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 127859},
	},
	["cook_tone4"] = {
		names = {"cook_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 127859},
	},
	["cook_tone5"] = {
		names = {"cook_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 127859},
	},
	["woman_cook_tone1"] = {
		names = {"woman_cook_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 127859},
	},
	["woman_cook_tone2"] = {
		names = {"woman_cook_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 127859},
	},
	["woman_cook_tone3"] = {
		names = {"woman_cook_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 127859},
	},
	["woman_cook_tone4"] = {
		names = {"woman_cook_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 127859},
	},
	["woman_cook_tone5"] = {
		names = {"woman_cook_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 127859},
	},
	["man_cook_tone1"] = {
		names = {"man_cook_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 127859},
	},
	["man_cook_tone2"] = {
		names = {"man_cook_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 127859},
	},
	["man_cook_tone3"] = {
		names = {"man_cook_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 127859},
	},
	["man_cook_tone4"] = {
		names = {"man_cook_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 127859},
	},
	["man_cook_tone5"] = {
		names = {"man_cook_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 127859},
	},
	["student_tone1"] = {
		names = {"student_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 127891},
	},
	["student_tone2"] = {
		names = {"student_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 127891},
	},
	["student_tone3"] = {
		names = {"student_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 127891},
	},
	["student_tone4"] = {
		names = {"student_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 127891},
	},
	["student_tone5"] = {
		names = {"student_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 127891},
	},
	["woman_student_tone1"] = {
		names = {"woman_student_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 127891},
	},
	["woman_student_tone2"] = {
		names = {"woman_student_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 127891},
	},
	["woman_student_tone3"] = {
		names = {"woman_student_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 127891},
	},
	["woman_student_tone4"] = {
		names = {"woman_student_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 127891},
	},
	["woman_student_tone5"] = {
		names = {"woman_student_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 127891},
	},
	["man_student_tone1"] = {
		names = {"man_student_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 127891},
	},
	["man_student_tone2"] = {
		names = {"man_student_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 127891},
	},
	["man_student_tone3"] = {
		names = {"man_student_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 127891},
	},
	["man_student_tone4"] = {
		names = {"man_student_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 127891},
	},
	["man_student_tone5"] = {
		names = {"man_student_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 127891},
	},
	["singer_tone1"] = {
		names = {"singer_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 127908},
	},
	["singer_tone2"] = {
		names = {"singer_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 127908},
	},
	["singer_tone3"] = {
		names = {"singer_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 127908},
	},
	["singer_tone4"] = {
		names = {"singer_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 127908},
	},
	["singer_tone5"] = {
		names = {"singer_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 127908},
	},
	["woman_singer_tone1"] = {
		names = {"woman_singer_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 127908},
	},
	["woman_singer_tone2"] = {
		names = {"woman_singer_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 127908},
	},
	["woman_singer_tone3"] = {
		names = {"woman_singer_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 127908},
	},
	["woman_singer_tone4"] = {
		names = {"woman_singer_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 127908},
	},
	["woman_singer_tone5"] = {
		names = {"woman_singer_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 127908},
	},
	["man_singer_tone1"] = {
		names = {"man_singer_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 127908},
	},
	["man_singer_tone2"] = {
		names = {"man_singer_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 127908},
	},
	["man_singer_tone3"] = {
		names = {"man_singer_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 127908},
	},
	["man_singer_tone4"] = {
		names = {"man_singer_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 127908},
	},
	["man_singer_tone5"] = {
		names = {"man_singer_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 127908},
	},
	["teacher_tone1"] = {
		names = {"teacher_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 127979},
	},
	["teacher_tone2"] = {
		names = {"teacher_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 127979},
	},
	["teacher_tone3"] = {
		names = {"teacher_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 127979},
	},
	["teacher_tone4"] = {
		names = {"teacher_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 127979},
	},
	["teacher_tone5"] = {
		names = {"teacher_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 127979},
	},
	["woman_teacher_tone1"] = {
		names = {"woman_teacher_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 127979},
	},
	["woman_teacher_tone2"] = {
		names = {"woman_teacher_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 127979},
	},
	["woman_teacher_tone3"] = {
		names = {"woman_teacher_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 127979},
	},
	["woman_teacher_tone4"] = {
		names = {"woman_teacher_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 127979},
	},
	["woman_teacher_tone5"] = {
		names = {"woman_teacher_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 127979},
	},
	["man_teacher_tone1"] = {
		names = {"man_teacher_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 127979},
	},
	["man_teacher_tone2"] = {
		names = {"man_teacher_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 127979},
	},
	["man_teacher_tone3"] = {
		names = {"man_teacher_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 127979},
	},
	["man_teacher_tone4"] = {
		names = {"man_teacher_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 127979},
	},
	["man_teacher_tone5"] = {
		names = {"man_teacher_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 127979},
	},
	["factory_worker_tone1"] = {
		names = {"factory_worker_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 127981},
	},
	["factory_worker_tone2"] = {
		names = {"factory_worker_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 127981},
	},
	["factory_worker_tone3"] = {
		names = {"factory_worker_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 127981},
	},
	["factory_worker_tone4"] = {
		names = {"factory_worker_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 127981},
	},
	["factory_worker_tone5"] = {
		names = {"factory_worker_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 127981},
	},
	["woman_factory_worker_tone1"] = {
		names = {"woman_factory_worker_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 127981},
	},
	["woman_factory_worker_tone2"] = {
		names = {"woman_factory_worker_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 127981},
	},
	["woman_factory_worker_tone3"] = {
		names = {"woman_factory_worker_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 127981},
	},
	["woman_factory_worker_tone4"] = {
		names = {"woman_factory_worker_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 127981},
	},
	["woman_factory_worker_tone5"] = {
		names = {"woman_factory_worker_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 127981},
	},
	["man_factory_worker_tone1"] = {
		names = {"man_factory_worker_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 127981},
	},
	["man_factory_worker_tone2"] = {
		names = {"man_factory_worker_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 127981},
	},
	["man_factory_worker_tone3"] = {
		names = {"man_factory_worker_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 127981},
	},
	["man_factory_worker_tone4"] = {
		names = {"man_factory_worker_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 127981},
	},
	["man_factory_worker_tone5"] = {
		names = {"man_factory_worker_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 127981},
	},
	["technologist_tone1"] = {
		names = {"technologist_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 128187},
	},
	["technologist_tone2"] = {
		names = {"technologist_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 128187},
	},
	["technologist_tone3"] = {
		names = {"technologist_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 128187},
	},
	["technologist_tone4"] = {
		names = {"technologist_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 128187},
	},
	["technologist_tone5"] = {
		names = {"technologist_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 128187},
	},
	["woman_technologist_tone1"] = {
		names = {"woman_technologist_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 128187},
	},
	["woman_technologist_tone2"] = {
		names = {"woman_technologist_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 128187},
	},
	["woman_technologist_tone3"] = {
		names = {"woman_technologist_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 128187},
	},
	["woman_technologist_tone4"] = {
		names = {"woman_technologist_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 128187},
	},
	["woman_technologist_tone5"] = {
		names = {"woman_technologist_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 128187},
	},
	["man_technologist_tone1"] = {
		names = {"man_technologist_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 128187},
	},
	["man_technologist_tone2"] = {
		names = {"man_technologist_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 128187},
	},
	["man_technologist_tone3"] = {
		names = {"man_technologist_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 128187},
	},
	["man_technologist_tone4"] = {
		names = {"man_technologist_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 128187},
	},
	["man_technologist_tone5"] = {
		names = {"man_technologist_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 128187},
	},
	["office_worker_tone1"] = {
		names = {"office_worker_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 128188},
	},
	["office_worker_tone2"] = {
		names = {"office_worker_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 128188},
	},
	["office_worker_tone3"] = {
		names = {"office_worker_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 128188},
	},
	["office_worker_tone4"] = {
		names = {"office_worker_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 128188},
	},
	["office_worker_tone5"] = {
		names = {"office_worker_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 128188},
	},
	["woman_office_worker_tone1"] = {
		names = {"woman_office_worker_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 128188},
	},
	["woman_office_worker_tone2"] = {
		names = {"woman_office_worker_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 128188},
	},
	["woman_office_worker_tone3"] = {
		names = {"woman_office_worker_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 128188},
	},
	["woman_office_worker_tone4"] = {
		names = {"woman_office_worker_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 128188},
	},
	["woman_office_worker_tone5"] = {
		names = {"woman_office_worker_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 128188},
	},
	["man_office_worker_tone1"] = {
		names = {"man_office_worker_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 128188},
	},
	["man_office_worker_tone2"] = {
		names = {"man_office_worker_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 128188},
	},
	["man_office_worker_tone3"] = {
		names = {"man_office_worker_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 128188},
	},
	["man_office_worker_tone4"] = {
		names = {"man_office_worker_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 128188},
	},
	["man_office_worker_tone5"] = {
		names = {"man_office_worker_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 128188},
	},
	["mechanic_tone1"] = {
		names = {"mechanic_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 128295},
	},
	["mechanic_tone2"] = {
		names = {"mechanic_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 128295},
	},
	["mechanic_tone3"] = {
		names = {"mechanic_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 128295},
	},
	["mechanic_tone4"] = {
		names = {"mechanic_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 128295},
	},
	["mechanic_tone5"] = {
		names = {"mechanic_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 128295},
	},
	["woman_mechanic_tone1"] = {
		names = {"woman_mechanic_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 128295},
	},
	["woman_mechanic_tone2"] = {
		names = {"woman_mechanic_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 128295},
	},
	["woman_mechanic_tone3"] = {
		names = {"woman_mechanic_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 128295},
	},
	["woman_mechanic_tone4"] = {
		names = {"woman_mechanic_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 128295},
	},
	["woman_mechanic_tone5"] = {
		names = {"woman_mechanic_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 128295},
	},
	["man_mechanic_tone1"] = {
		names = {"man_mechanic_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 128295},
	},
	["man_mechanic_tone2"] = {
		names = {"man_mechanic_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 128295},
	},
	["man_mechanic_tone3"] = {
		names = {"man_mechanic_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 128295},
	},
	["man_mechanic_tone4"] = {
		names = {"man_mechanic_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 128295},
	},
	["man_mechanic_tone5"] = {
		names = {"man_mechanic_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 128295},
	},
	["scientist_tone1"] = {
		names = {"scientist_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 128300},
	},
	["scientist_tone2"] = {
		names = {"scientist_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 128300},
	},
	["scientist_tone3"] = {
		names = {"scientist_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 128300},
	},
	["scientist_tone4"] = {
		names = {"scientist_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 128300},
	},
	["scientist_tone5"] = {
		names = {"scientist_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 128300},
	},
	["woman_scientist_tone1"] = {
		names = {"woman_scientist_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 128300},
	},
	["woman_scientist_tone2"] = {
		names = {"woman_scientist_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 128300},
	},
	["woman_scientist_tone3"] = {
		names = {"woman_scientist_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 128300},
	},
	["woman_scientist_tone4"] = {
		names = {"woman_scientist_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 128300},
	},
	["woman_scientist_tone5"] = {
		names = {"woman_scientist_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 128300},
	},
	["man_scientist_tone1"] = {
		names = {"man_scientist_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 128300},
	},
	["man_scientist_tone2"] = {
		names = {"man_scientist_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 128300},
	},
	["man_scientist_tone3"] = {
		names = {"man_scientist_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 128300},
	},
	["man_scientist_tone4"] = {
		names = {"man_scientist_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 128300},
	},
	["man_scientist_tone5"] = {
		names = {"man_scientist_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 128300},
	},
	["artist_tone1"] = {
		names = {"artist_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 127912},
	},
	["artist_tone2"] = {
		names = {"artist_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 127912},
	},
	["artist_tone3"] = {
		names = {"artist_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 127912},
	},
	["artist_tone4"] = {
		names = {"artist_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 127912},
	},
	["artist_tone5"] = {
		names = {"artist_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 127912},
	},
	["woman_artist_tone1"] = {
		names = {"woman_artist_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 127912},
	},
	["woman_artist_tone2"] = {
		names = {"woman_artist_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 127912},
	},
	["woman_artist_tone3"] = {
		names = {"woman_artist_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 127912},
	},
	["woman_artist_tone4"] = {
		names = {"woman_artist_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 127912},
	},
	["woman_artist_tone5"] = {
		names = {"woman_artist_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 127912},
	},
	["man_artist_tone1"] = {
		names = {"man_artist_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 127912},
	},
	["man_artist_tone2"] = {
		names = {"man_artist_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 127912},
	},
	["man_artist_tone3"] = {
		names = {"man_artist_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 127912},
	},
	["man_artist_tone4"] = {
		names = {"man_artist_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 127912},
	},
	["man_artist_tone5"] = {
		names = {"man_artist_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 127912},
	},
	["firefighter_tone1"] = {
		names = {"firefighter_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 128658},
	},
	["firefighter_tone2"] = {
		names = {"firefighter_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 128658},
	},
	["firefighter_tone3"] = {
		names = {"firefighter_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 128658},
	},
	["firefighter_tone4"] = {
		names = {"firefighter_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 128658},
	},
	["firefighter_tone5"] = {
		names = {"firefighter_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 128658},
	},
	["woman_firefighter_tone1"] = {
		names = {"woman_firefighter_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 128658},
	},
	["woman_firefighter_tone2"] = {
		names = {"woman_firefighter_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 128658},
	},
	["woman_firefighter_tone3"] = {
		names = {"woman_firefighter_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 128658},
	},
	["woman_firefighter_tone4"] = {
		names = {"woman_firefighter_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 128658},
	},
	["woman_firefighter_tone5"] = {
		names = {"woman_firefighter_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 128658},
	},
	["man_firefighter_tone1"] = {
		names = {"man_firefighter_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 128658},
	},
	["man_firefighter_tone2"] = {
		names = {"man_firefighter_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 128658},
	},
	["man_firefighter_tone3"] = {
		names = {"man_firefighter_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 128658},
	},
	["man_firefighter_tone4"] = {
		names = {"man_firefighter_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 128658},
	},
	["man_firefighter_tone5"] = {
		names = {"man_firefighter_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 128658},
	},
	["pilot_tone1"] = {
		names = {"pilot_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 9992, 65039},
	},
	["pilot_tone2"] = {
		names = {"pilot_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 9992, 65039},
	},
	["pilot_tone3"] = {
		names = {"pilot_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 9992, 65039},
	},
	["pilot_tone4"] = {
		names = {"pilot_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 9992, 65039},
	},
	["pilot_tone5"] = {
		names = {"pilot_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 9992, 65039},
	},
	["woman_pilot_tone1"] = {
		names = {"woman_pilot_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 9992, 65039},
	},
	["woman_pilot_tone2"] = {
		names = {"woman_pilot_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 9992, 65039},
	},
	["woman_pilot_tone3"] = {
		names = {"woman_pilot_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 9992, 65039},
	},
	["woman_pilot_tone4"] = {
		names = {"woman_pilot_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 9992, 65039},
	},
	["woman_pilot_tone5"] = {
		names = {"woman_pilot_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 9992, 65039},
	},
	["man_pilot_tone1"] = {
		names = {"man_pilot_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 9992, 65039},
	},
	["man_pilot_tone2"] = {
		names = {"man_pilot_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 9992, 65039},
	},
	["man_pilot_tone3"] = {
		names = {"man_pilot_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 9992, 65039},
	},
	["man_pilot_tone4"] = {
		names = {"man_pilot_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 9992, 65039},
	},
	["man_pilot_tone5"] = {
		names = {"man_pilot_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 9992, 65039},
	},
	["astronaut_tone1"] = {
		names = {"astronaut_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 128640},
	},
	["astronaut_tone2"] = {
		names = {"astronaut_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 128640},
	},
	["astronaut_tone3"] = {
		names = {"astronaut_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 128640},
	},
	["astronaut_tone4"] = {
		names = {"astronaut_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 128640},
	},
	["astronaut_tone5"] = {
		names = {"astronaut_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 128640},
	},
	["woman_astronaut_tone1"] = {
		names = {"woman_astronaut_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 128640},
	},
	["woman_astronaut_tone2"] = {
		names = {"woman_astronaut_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 128640},
	},
	["woman_astronaut_tone3"] = {
		names = {"woman_astronaut_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 128640},
	},
	["woman_astronaut_tone4"] = {
		names = {"woman_astronaut_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 128640},
	},
	["woman_astronaut_tone5"] = {
		names = {"woman_astronaut_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 128640},
	},
	["man_astronaut_tone1"] = {
		names = {"man_astronaut_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 128640},
	},
	["man_astronaut_tone2"] = {
		names = {"man_astronaut_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 128640},
	},
	["man_astronaut_tone3"] = {
		names = {"man_astronaut_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 128640},
	},
	["man_astronaut_tone4"] = {
		names = {"man_astronaut_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 128640},
	},
	["man_astronaut_tone5"] = {
		names = {"man_astronaut_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 128640},
	},
	["judge_tone1"] = {
		names = {"judge_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 9878, 65039},
	},
	["judge_tone2"] = {
		names = {"judge_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 9878, 65039},
	},
	["judge_tone3"] = {
		names = {"judge_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 9878, 65039},
	},
	["judge_tone4"] = {
		names = {"judge_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 9878, 65039},
	},
	["judge_tone5"] = {
		names = {"judge_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 9878, 65039},
	},
	["woman_judge_tone1"] = {
		names = {"woman_judge_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 9878, 65039},
	},
	["woman_judge_tone2"] = {
		names = {"woman_judge_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 9878, 65039},
	},
	["woman_judge_tone3"] = {
		names = {"woman_judge_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 9878, 65039},
	},
	["woman_judge_tone4"] = {
		names = {"woman_judge_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 9878, 65039},
	},
	["woman_judge_tone5"] = {
		names = {"woman_judge_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 9878, 65039},
	},
	["man_judge_tone1"] = {
		names = {"man_judge_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 9878, 65039},
	},
	["man_judge_tone2"] = {
		names = {"man_judge_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 9878, 65039},
	},
	["man_judge_tone3"] = {
		names = {"man_judge_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 9878, 65039},
	},
	["man_judge_tone4"] = {
		names = {"man_judge_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 9878, 65039},
	},
	["man_judge_tone5"] = {
		names = {"man_judge_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 9878, 65039},
	},
	["person_with_veil_tone1"] = {
		names = {},
		codepoints = {128112, 127995},
	},
	["person_with_veil_tone2"] = {
		names = {},
		codepoints = {128112, 127996},
	},
	["person_with_veil_tone3"] = {
		names = {},
		codepoints = {128112, 127997},
	},
	["person_with_veil_tone4"] = {
		names = {},
		codepoints = {128112, 127998},
	},
	["person_with_veil_tone5"] = {
		names = {},
		codepoints = {128112, 127999},
	},
	["woman_with_veil_tone1"] = {
		names = {"woman_with_veil_light_skin_tone"},
		codepoints = {128112, 127995, 8205, 9792, 65039},
	},
	["woman_with_veil_tone2"] = {
		names = {"woman_with_veil_medium_light_skin_tone"},
		codepoints = {128112, 127996, 8205, 9792, 65039},
	},
	["woman_with_veil_tone3"] = {
		names = {"woman_with_veil_medium_skin_tone"},
		codepoints = {128112, 127997, 8205, 9792, 65039},
	},
	["woman_with_veil_tone4"] = {
		names = {"woman_with_veil_medium_dark_skin_tone"},
		codepoints = {128112, 127998, 8205, 9792, 65039},
	},
	["woman_with_veil_tone5"] = {
		names = {"woman_with_veil_dark_skin_tone"},
		codepoints = {128112, 127999, 8205, 9792, 65039},
	},
	["man_with_veil_tone1"] = {
		names = {"man_with_veil_light_skin_tone"},
		codepoints = {128112, 127995, 8205, 9794, 65039},
	},
	["man_with_veil_tone2"] = {
		names = {"man_with_veil_medium_light_skin_tone"},
		codepoints = {128112, 127996, 8205, 9794, 65039},
	},
	["man_with_veil_tone3"] = {
		names = {"man_with_veil_medium_skin_tone"},
		codepoints = {128112, 127997, 8205, 9794, 65039},
	},
	["man_with_veil_tone4"] = {
		names = {"man_with_veil_medium_dark_skin_tone"},
		codepoints = {128112, 127998, 8205, 9794, 65039},
	},
	["man_with_veil_tone5"] = {
		names = {"man_with_veil_dark_skin_tone"},
		codepoints = {128112, 127999, 8205, 9794, 65039},
	},
	["person_in_tuxedo_tone1"] = {
		names = {"tuxedo_tone1"},
		codepoints = {129333, 127995},
	},
	["person_in_tuxedo_tone2"] = {
		names = {"tuxedo_tone2"},
		codepoints = {129333, 127996},
	},
	["person_in_tuxedo_tone3"] = {
		names = {"tuxedo_tone3"},
		codepoints = {129333, 127997},
	},
	["person_in_tuxedo_tone4"] = {
		names = {"tuxedo_tone4"},
		codepoints = {129333, 127998},
	},
	["person_in_tuxedo_tone5"] = {
		names = {"tuxedo_tone5"},
		codepoints = {129333, 127999},
	},
	["woman_in_tuxedo_tone1"] = {
		names = {"woman_in_tuxedo_light_skin_tone"},
		codepoints = {129333, 127995, 8205, 9792, 65039},
	},
	["woman_in_tuxedo_tone2"] = {
		names = {"woman_in_tuxedo_medium_light_skin_tone"},
		codepoints = {129333, 127996, 8205, 9792, 65039},
	},
	["woman_in_tuxedo_tone3"] = {
		names = {"woman_in_tuxedo_medium_skin_tone"},
		codepoints = {129333, 127997, 8205, 9792, 65039},
	},
	["woman_in_tuxedo_tone4"] = {
		names = {"woman_in_tuxedo_medium_dark_skin_tone"},
		codepoints = {129333, 127998, 8205, 9792, 65039},
	},
	["woman_in_tuxedo_tone5"] = {
		names = {"woman_in_tuxedo_dark_skin_tone"},
		codepoints = {129333, 127999, 8205, 9792, 65039},
	},
	["man_in_tuxedo_tone1"] = {
		names = {"man_in_tuxedo_light_skin_tone"},
		codepoints = {129333, 127995, 8205, 9794, 65039},
	},
	["man_in_tuxedo_tone2"] = {
		names = {"man_in_tuxedo_medium_light_skin_tone"},
		codepoints = {129333, 127996, 8205, 9794, 65039},
	},
	["man_in_tuxedo_tone3"] = {
		names = {"man_in_tuxedo_medium_skin_tone"},
		codepoints = {129333, 127997, 8205, 9794, 65039},
	},
	["man_in_tuxedo_tone4"] = {
		names = {"man_in_tuxedo_medium_dark_skin_tone"},
		codepoints = {129333, 127998, 8205, 9794, 65039},
	},
	["man_in_tuxedo_tone5"] = {
		names = {"man_in_tuxedo_dark_skin_tone"},
		codepoints = {129333, 127999, 8205, 9794, 65039},
	},
	["person_with_crown_tone1"] = {
		names = {"person_with_crown_light_skin_tone"},
		codepoints = {129733, 127995},
	},
	["person_with_crown_tone2"] = {
		names = {"person_with_crown_medium_light_skin_tone"},
		codepoints = {129733, 127996},
	},
	["person_with_crown_tone3"] = {
		names = {"person_with_crown_medium_skin_tone"},
		codepoints = {129733, 127997},
	},
	["person_with_crown_tone4"] = {
		names = {"person_with_crown_medium_dark_skin_tone"},
		codepoints = {129733, 127998},
	},
	["person_with_crown_tone5"] = {
		names = {"person_with_crown_dark_skin_tone"},
		codepoints = {129733, 127999},
	},
	["princess_tone1"] = {
		names = {},
		codepoints = {128120, 127995},
	},
	["princess_tone2"] = {
		names = {},
		codepoints = {128120, 127996},
	},
	["princess_tone3"] = {
		names = {},
		codepoints = {128120, 127997},
	},
	["princess_tone4"] = {
		names = {},
		codepoints = {128120, 127998},
	},
	["princess_tone5"] = {
		names = {},
		codepoints = {128120, 127999},
	},
	["prince_tone1"] = {
		names = {},
		codepoints = {129332, 127995},
	},
	["prince_tone2"] = {
		names = {},
		codepoints = {129332, 127996},
	},
	["prince_tone3"] = {
		names = {},
		codepoints = {129332, 127997},
	},
	["prince_tone4"] = {
		names = {},
		codepoints = {129332, 127998},
	},
	["prince_tone5"] = {
		names = {},
		codepoints = {129332, 127999},
	},
	["superhero_tone1"] = {
		names = {"superhero_light_skin_tone"},
		codepoints = {129464, 127995},
	},
	["superhero_tone2"] = {
		names = {"superhero_medium_light_skin_tone"},
		codepoints = {129464, 127996},
	},
	["superhero_tone3"] = {
		names = {"superhero_medium_skin_tone"},
		codepoints = {129464, 127997},
	},
	["superhero_tone4"] = {
		names = {"superhero_medium_dark_skin_tone"},
		codepoints = {129464, 127998},
	},
	["superhero_tone5"] = {
		names = {"superhero_dark_skin_tone"},
		codepoints = {129464, 127999},
	},
	["woman_superhero_tone1"] = {
		names = {"woman_superhero_light_skin_tone"},
		codepoints = {129464, 127995, 8205, 9792, 65039},
	},
	["woman_superhero_tone2"] = {
		names = {"woman_superhero_medium_light_skin_tone"},
		codepoints = {129464, 127996, 8205, 9792, 65039},
	},
	["woman_superhero_tone3"] = {
		names = {"woman_superhero_medium_skin_tone"},
		codepoints = {129464, 127997, 8205, 9792, 65039},
	},
	["woman_superhero_tone4"] = {
		names = {"woman_superhero_medium_dark_skin_tone"},
		codepoints = {129464, 127998, 8205, 9792, 65039},
	},
	["woman_superhero_tone5"] = {
		names = {"woman_superhero_dark_skin_tone"},
		codepoints = {129464, 127999, 8205, 9792, 65039},
	},
	["man_superhero_tone1"] = {
		names = {"man_superhero_light_skin_tone"},
		codepoints = {129464, 127995, 8205, 9794, 65039},
	},
	["man_superhero_tone2"] = {
		names = {"man_superhero_medium_light_skin_tone"},
		codepoints = {129464, 127996, 8205, 9794, 65039},
	},
	["man_superhero_tone3"] = {
		names = {"man_superhero_medium_skin_tone"},
		codepoints = {129464, 127997, 8205, 9794, 65039},
	},
	["man_superhero_tone4"] = {
		names = {"man_superhero_medium_dark_skin_tone"},
		codepoints = {129464, 127998, 8205, 9794, 65039},
	},
	["man_superhero_tone5"] = {
		names = {"man_superhero_dark_skin_tone"},
		codepoints = {129464, 127999, 8205, 9794, 65039},
	},
	["supervillain_tone1"] = {
		names = {"supervillain_light_skin_tone"},
		codepoints = {129465, 127995},
	},
	["supervillain_tone2"] = {
		names = {"supervillain_medium_light_skin_tone"},
		codepoints = {129465, 127996},
	},
	["supervillain_tone3"] = {
		names = {"supervillain_medium_skin_tone"},
		codepoints = {129465, 127997},
	},
	["supervillain_tone4"] = {
		names = {"supervillain_medium_dark_skin_tone"},
		codepoints = {129465, 127998},
	},
	["supervillain_tone5"] = {
		names = {"supervillain_dark_skin_tone"},
		codepoints = {129465, 127999},
	},
	["woman_supervillain_tone1"] = {
		names = {"woman_supervillain_light_skin_tone"},
		codepoints = {129465, 127995, 8205, 9792, 65039},
	},
	["woman_supervillain_tone2"] = {
		names = {"woman_supervillain_medium_light_skin_tone"},
		codepoints = {129465, 127996, 8205, 9792, 65039},
	},
	["woman_supervillain_tone3"] = {
		names = {"woman_supervillain_medium_skin_tone"},
		codepoints = {129465, 127997, 8205, 9792, 65039},
	},
	["woman_supervillain_tone4"] = {
		names = {"woman_supervillain_medium_dark_skin_tone"},
		codepoints = {129465, 127998, 8205, 9792, 65039},
	},
	["woman_supervillain_tone5"] = {
		names = {"woman_supervillain_dark_skin_tone"},
		codepoints = {129465, 127999, 8205, 9792, 65039},
	},
	["man_supervillain_tone1"] = {
		names = {"man_supervillain_light_skin_tone"},
		codepoints = {129465, 127995, 8205, 9794, 65039},
	},
	["man_supervillain_tone2"] = {
		names = {"man_supervillain_medium_light_skin_tone"},
		codepoints = {129465, 127996, 8205, 9794, 65039},
	},
	["man_supervillain_tone3"] = {
		names = {"man_supervillain_medium_skin_tone"},
		codepoints = {129465, 127997, 8205, 9794, 65039},
	},
	["man_supervillain_tone4"] = {
		names = {"man_supervillain_medium_dark_skin_tone"},
		codepoints = {129465, 127998, 8205, 9794, 65039},
	},
	["man_supervillain_tone5"] = {
		names = {"man_supervillain_dark_skin_tone"},
		codepoints = {129465, 127999, 8205, 9794, 65039},
	},
	["ninja_tone1"] = {
		names = {"ninja_light_skin_tone"},
		codepoints = {129399, 127995},
	},
	["ninja_tone2"] = {
		names = {"ninja_medium_light_skin_tone"},
		codepoints = {129399, 127996},
	},
	["ninja_tone3"] = {
		names = {"ninja_medium_skin_tone"},
		codepoints = {129399, 127997},
	},
	["ninja_tone4"] = {
		names = {"ninja_medium_dark_skin_tone"},
		codepoints = {129399, 127998},
	},
	["ninja_tone5"] = {
		names = {"ninja_dark_skin_tone"},
		codepoints = {129399, 127999},
	},
	["mx_claus_tone1"] = {
		names = {"mx_claus_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 127876},
	},
	["mx_claus_tone2"] = {
		names = {"mx_claus_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 127876},
	},
	["mx_claus_tone3"] = {
		names = {"mx_claus_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 127876},
	},
	["mx_claus_tone4"] = {
		names = {"mx_claus_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 127876},
	},
	["mx_claus_tone5"] = {
		names = {"mx_claus_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 127876},
	},
	["mrs_claus_tone1"] = {
		names = {"mother_christmas_tone1"},
		codepoints = {129334, 127995},
	},
	["mrs_claus_tone2"] = {
		names = {"mother_christmas_tone2"},
		codepoints = {129334, 127996},
	},
	["mrs_claus_tone3"] = {
		names = {"mother_christmas_tone3"},
		codepoints = {129334, 127997},
	},
	["mrs_claus_tone4"] = {
		names = {"mother_christmas_tone4"},
		codepoints = {129334, 127998},
	},
	["mrs_claus_tone5"] = {
		names = {"mother_christmas_tone5"},
		codepoints = {129334, 127999},
	},
	["santa_tone1"] = {
		names = {},
		codepoints = {127877, 127995},
	},
	["santa_tone2"] = {
		names = {},
		codepoints = {127877, 127996},
	},
	["santa_tone3"] = {
		names = {},
		codepoints = {127877, 127997},
	},
	["santa_tone4"] = {
		names = {},
		codepoints = {127877, 127998},
	},
	["santa_tone5"] = {
		names = {},
		codepoints = {127877, 127999},
	},
	["mage_tone1"] = {
		names = {"mage_light_skin_tone"},
		codepoints = {129497, 127995},
	},
	["mage_tone2"] = {
		names = {"mage_medium_light_skin_tone"},
		codepoints = {129497, 127996},
	},
	["mage_tone3"] = {
		names = {"mage_medium_skin_tone"},
		codepoints = {129497, 127997},
	},
	["mage_tone4"] = {
		names = {"mage_medium_dark_skin_tone"},
		codepoints = {129497, 127998},
	},
	["mage_tone5"] = {
		names = {"mage_dark_skin_tone"},
		codepoints = {129497, 127999},
	},
	["woman_mage_tone1"] = {
		names = {"woman_mage_light_skin_tone"},
		codepoints = {129497, 127995, 8205, 9792, 65039},
	},
	["woman_mage_tone2"] = {
		names = {"woman_mage_medium_light_skin_tone"},
		codepoints = {129497, 127996, 8205, 9792, 65039},
	},
	["woman_mage_tone3"] = {
		names = {"woman_mage_medium_skin_tone"},
		codepoints = {129497, 127997, 8205, 9792, 65039},
	},
	["woman_mage_tone4"] = {
		names = {"woman_mage_medium_dark_skin_tone"},
		codepoints = {129497, 127998, 8205, 9792, 65039},
	},
	["woman_mage_tone5"] = {
		names = {"woman_mage_dark_skin_tone"},
		codepoints = {129497, 127999, 8205, 9792, 65039},
	},
	["man_mage_tone1"] = {
		names = {"man_mage_light_skin_tone"},
		codepoints = {129497, 127995, 8205, 9794, 65039},
	},
	["man_mage_tone2"] = {
		names = {"man_mage_medium_light_skin_tone"},
		codepoints = {129497, 127996, 8205, 9794, 65039},
	},
	["man_mage_tone3"] = {
		names = {"man_mage_medium_skin_tone"},
		codepoints = {129497, 127997, 8205, 9794, 65039},
	},
	["man_mage_tone4"] = {
		names = {"man_mage_medium_dark_skin_tone"},
		codepoints = {129497, 127998, 8205, 9794, 65039},
	},
	["man_mage_tone5"] = {
		names = {"man_mage_dark_skin_tone"},
		codepoints = {129497, 127999, 8205, 9794, 65039},
	},
	["elf_tone1"] = {
		names = {"elf_light_skin_tone"},
		codepoints = {129501, 127995},
	},
	["elf_tone2"] = {
		names = {"elf_medium_light_skin_tone"},
		codepoints = {129501, 127996},
	},
	["elf_tone3"] = {
		names = {"elf_medium_skin_tone"},
		codepoints = {129501, 127997},
	},
	["elf_tone4"] = {
		names = {"elf_medium_dark_skin_tone"},
		codepoints = {129501, 127998},
	},
	["elf_tone5"] = {
		names = {"elf_dark_skin_tone"},
		codepoints = {129501, 127999},
	},
	["woman_elf_tone1"] = {
		names = {"woman_elf_light_skin_tone"},
		codepoints = {129501, 127995, 8205, 9792, 65039},
	},
	["woman_elf_tone2"] = {
		names = {"woman_elf_medium_light_skin_tone"},
		codepoints = {129501, 127996, 8205, 9792, 65039},
	},
	["woman_elf_tone3"] = {
		names = {"woman_elf_medium_skin_tone"},
		codepoints = {129501, 127997, 8205, 9792, 65039},
	},
	["woman_elf_tone4"] = {
		names = {"woman_elf_medium_dark_skin_tone"},
		codepoints = {129501, 127998, 8205, 9792, 65039},
	},
	["woman_elf_tone5"] = {
		names = {"woman_elf_dark_skin_tone"},
		codepoints = {129501, 127999, 8205, 9792, 65039},
	},
	["man_elf_tone1"] = {
		names = {"man_elf_light_skin_tone"},
		codepoints = {129501, 127995, 8205, 9794, 65039},
	},
	["man_elf_tone2"] = {
		names = {"man_elf_medium_light_skin_tone"},
		codepoints = {129501, 127996, 8205, 9794, 65039},
	},
	["man_elf_tone3"] = {
		names = {"man_elf_medium_skin_tone"},
		codepoints = {129501, 127997, 8205, 9794, 65039},
	},
	["man_elf_tone4"] = {
		names = {"man_elf_medium_dark_skin_tone"},
		codepoints = {129501, 127998, 8205, 9794, 65039},
	},
	["man_elf_tone5"] = {
		names = {"man_elf_dark_skin_tone"},
		codepoints = {129501, 127999, 8205, 9794, 65039},
	},
	["vampire_tone1"] = {
		names = {"vampire_light_skin_tone"},
		codepoints = {129499, 127995},
	},
	["vampire_tone2"] = {
		names = {"vampire_medium_light_skin_tone"},
		codepoints = {129499, 127996},
	},
	["vampire_tone3"] = {
		names = {"vampire_medium_skin_tone"},
		codepoints = {129499, 127997},
	},
	["vampire_tone4"] = {
		names = {"vampire_medium_dark_skin_tone"},
		codepoints = {129499, 127998},
	},
	["vampire_tone5"] = {
		names = {"vampire_dark_skin_tone"},
		codepoints = {129499, 127999},
	},
	["woman_vampire_tone1"] = {
		names = {"woman_vampire_light_skin_tone"},
		codepoints = {129499, 127995, 8205, 9792, 65039},
	},
	["woman_vampire_tone2"] = {
		names = {"woman_vampire_medium_light_skin_tone"},
		codepoints = {129499, 127996, 8205, 9792, 65039},
	},
	["woman_vampire_tone3"] = {
		names = {"woman_vampire_medium_skin_tone"},
		codepoints = {129499, 127997, 8205, 9792, 65039},
	},
	["woman_vampire_tone4"] = {
		names = {"woman_vampire_medium_dark_skin_tone"},
		codepoints = {129499, 127998, 8205, 9792, 65039},
	},
	["woman_vampire_tone5"] = {
		names = {"woman_vampire_dark_skin_tone"},
		codepoints = {129499, 127999, 8205, 9792, 65039},
	},
	["man_vampire_tone1"] = {
		names = {"man_vampire_light_skin_tone"},
		codepoints = {129499, 127995, 8205, 9794, 65039},
	},
	["man_vampire_tone2"] = {
		names = {"man_vampire_medium_light_skin_tone"},
		codepoints = {129499, 127996, 8205, 9794, 65039},
	},
	["man_vampire_tone3"] = {
		names = {"man_vampire_medium_skin_tone"},
		codepoints = {129499, 127997, 8205, 9794, 65039},
	},
	["man_vampire_tone4"] = {
		names = {"man_vampire_medium_dark_skin_tone"},
		codepoints = {129499, 127998, 8205, 9794, 65039},
	},
	["man_vampire_tone5"] = {
		names = {"man_vampire_dark_skin_tone"},
		codepoints = {129499, 127999, 8205, 9794, 65039},
	},
	["merperson_tone1"] = {
		names = {"merperson_light_skin_tone"},
		codepoints = {129500, 127995},
	},
	["merperson_tone2"] = {
		names = {"merperson_medium_light_skin_tone"},
		codepoints = {129500, 127996},
	},
	["merperson_tone3"] = {
		names = {"merperson_medium_skin_tone"},
		codepoints = {129500, 127997},
	},
	["merperson_tone4"] = {
		names = {"merperson_medium_dark_skin_tone"},
		codepoints = {129500, 127998},
	},
	["merperson_tone5"] = {
		names = {"merperson_dark_skin_tone"},
		codepoints = {129500, 127999},
	},
	["mermaid_tone1"] = {
		names = {"mermaid_light_skin_tone"},
		codepoints = {129500, 127995, 8205, 9792, 65039},
	},
	["mermaid_tone2"] = {
		names = {"mermaid_medium_light_skin_tone"},
		codepoints = {129500, 127996, 8205, 9792, 65039},
	},
	["mermaid_tone3"] = {
		names = {"mermaid_medium_skin_tone"},
		codepoints = {129500, 127997, 8205, 9792, 65039},
	},
	["mermaid_tone4"] = {
		names = {"mermaid_medium_dark_skin_tone"},
		codepoints = {129500, 127998, 8205, 9792, 65039},
	},
	["mermaid_tone5"] = {
		names = {"mermaid_dark_skin_tone"},
		codepoints = {129500, 127999, 8205, 9792, 65039},
	},
	["merman_tone1"] = {
		names = {"merman_light_skin_tone"},
		codepoints = {129500, 127995, 8205, 9794, 65039},
	},
	["merman_tone2"] = {
		names = {"merman_medium_light_skin_tone"},
		codepoints = {129500, 127996, 8205, 9794, 65039},
	},
	["merman_tone3"] = {
		names = {"merman_medium_skin_tone"},
		codepoints = {129500, 127997, 8205, 9794, 65039},
	},
	["merman_tone4"] = {
		names = {"merman_medium_dark_skin_tone"},
		codepoints = {129500, 127998, 8205, 9794, 65039},
	},
	["merman_tone5"] = {
		names = {"merman_dark_skin_tone"},
		codepoints = {129500, 127999, 8205, 9794, 65039},
	},
	["fairy_tone1"] = {
		names = {"fairy_light_skin_tone"},
		codepoints = {129498, 127995},
	},
	["fairy_tone2"] = {
		names = {"fairy_medium_light_skin_tone"},
		codepoints = {129498, 127996},
	},
	["fairy_tone3"] = {
		names = {"fairy_medium_skin_tone"},
		codepoints = {129498, 127997},
	},
	["fairy_tone4"] = {
		names = {"fairy_medium_dark_skin_tone"},
		codepoints = {129498, 127998},
	},
	["fairy_tone5"] = {
		names = {"fairy_dark_skin_tone"},
		codepoints = {129498, 127999},
	},
	["woman_fairy_tone1"] = {
		names = {"woman_fairy_light_skin_tone"},
		codepoints = {129498, 127995, 8205, 9792, 65039},
	},
	["woman_fairy_tone2"] = {
		names = {"woman_fairy_medium_light_skin_tone"},
		codepoints = {129498, 127996, 8205, 9792, 65039},
	},
	["woman_fairy_tone3"] = {
		names = {"woman_fairy_medium_skin_tone"},
		codepoints = {129498, 127997, 8205, 9792, 65039},
	},
	["woman_fairy_tone4"] = {
		names = {"woman_fairy_medium_dark_skin_tone"},
		codepoints = {129498, 127998, 8205, 9792, 65039},
	},
	["woman_fairy_tone5"] = {
		names = {"woman_fairy_dark_skin_tone"},
		codepoints = {129498, 127999, 8205, 9792, 65039},
	},
	["man_fairy_tone1"] = {
		names = {"man_fairy_light_skin_tone"},
		codepoints = {129498, 127995, 8205, 9794, 65039},
	},
	["man_fairy_tone2"] = {
		names = {"man_fairy_medium_light_skin_tone"},
		codepoints = {129498, 127996, 8205, 9794, 65039},
	},
	["man_fairy_tone3"] = {
		names = {"man_fairy_medium_skin_tone"},
		codepoints = {129498, 127997, 8205, 9794, 65039},
	},
	["man_fairy_tone4"] = {
		names = {"man_fairy_medium_dark_skin_tone"},
		codepoints = {129498, 127998, 8205, 9794, 65039},
	},
	["man_fairy_tone5"] = {
		names = {"man_fairy_dark_skin_tone"},
		codepoints = {129498, 127999, 8205, 9794, 65039},
	},
	["angel_tone1"] = {
		names = {},
		codepoints = {128124, 127995},
	},
	["angel_tone2"] = {
		names = {},
		codepoints = {128124, 127996},
	},
	["angel_tone3"] = {
		names = {},
		codepoints = {128124, 127997},
	},
	["angel_tone4"] = {
		names = {},
		codepoints = {128124, 127998},
	},
	["angel_tone5"] = {
		names = {},
		codepoints = {128124, 127999},
	},
	["pregnant_person_tone1"] = {
		names = {"pregnant_person_light_skin_tone"},
		codepoints = {129732, 127995},
	},
	["pregnant_person_tone2"] = {
		names = {"pregnant_person_medium_light_skin_tone"},
		codepoints = {129732, 127996},
	},
	["pregnant_person_tone3"] = {
		names = {"pregnant_person_medium_skin_tone"},
		codepoints = {129732, 127997},
	},
	["pregnant_person_tone4"] = {
		names = {"pregnant_person_medium_dark_skin_tone"},
		codepoints = {129732, 127998},
	},
	["pregnant_person_tone5"] = {
		names = {"pregnant_person_dark_skin_tone"},
		codepoints = {129732, 127999},
	},
	["pregnant_woman_tone1"] = {
		names = {"expecting_woman_tone1"},
		codepoints = {129328, 127995},
	},
	["pregnant_woman_tone2"] = {
		names = {"expecting_woman_tone2"},
		codepoints = {129328, 127996},
	},
	["pregnant_woman_tone3"] = {
		names = {"expecting_woman_tone3"},
		codepoints = {129328, 127997},
	},
	["pregnant_woman_tone4"] = {
		names = {"expecting_woman_tone4"},
		codepoints = {129328, 127998},
	},
	["pregnant_woman_tone5"] = {
		names = {"expecting_woman_tone5"},
		codepoints = {129328, 127999},
	},
	["pregnant_man_tone1"] = {
		names = {"pregnant_man_light_skin_tone"},
		codepoints = {129731, 127995},
	},
	["pregnant_man_tone2"] = {
		names = {"pregnant_man_medium_light_skin_tone"},
		codepoints = {129731, 127996},
	},
	["pregnant_man_tone3"] = {
		names = {"pregnant_man_medium_skin_tone"},
		codepoints = {129731, 127997},
	},
	["pregnant_man_tone4"] = {
		names = {"pregnant_man_medium_dark_skin_tone"},
		codepoints = {129731, 127998},
	},
	["pregnant_man_tone5"] = {
		names = {"pregnant_man_dark_skin_tone"},
		codepoints = {129731, 127999},
	},
	["breast_feeding_tone1"] = {
		names = {"breast_feeding_light_skin_tone"},
		codepoints = {129329, 127995},
	},
	["breast_feeding_tone2"] = {
		names = {"breast_feeding_medium_light_skin_tone"},
		codepoints = {129329, 127996},
	},
	["breast_feeding_tone3"] = {
		names = {"breast_feeding_medium_skin_tone"},
		codepoints = {129329, 127997},
	},
	["breast_feeding_tone4"] = {
		names = {"breast_feeding_medium_dark_skin_tone"},
		codepoints = {129329, 127998},
	},
	["breast_feeding_tone5"] = {
		names = {"breast_feeding_dark_skin_tone"},
		codepoints = {129329, 127999},
	},
	["person_feeding_baby_tone1"] = {
		names = {"person_feeding_baby_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 127868},
	},
	["person_feeding_baby_tone2"] = {
		names = {"person_feeding_baby_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 127868},
	},
	["person_feeding_baby_tone3"] = {
		names = {"person_feeding_baby_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 127868},
	},
	["person_feeding_baby_tone4"] = {
		names = {"person_feeding_baby_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 127868},
	},
	["person_feeding_baby_tone5"] = {
		names = {"person_feeding_baby_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 127868},
	},
	["woman_feeding_baby_tone1"] = {
		names = {"woman_feeding_baby_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 127868},
	},
	["woman_feeding_baby_tone2"] = {
		names = {"woman_feeding_baby_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 127868},
	},
	["woman_feeding_baby_tone3"] = {
		names = {"woman_feeding_baby_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 127868},
	},
	["woman_feeding_baby_tone4"] = {
		names = {"woman_feeding_baby_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 127868},
	},
	["woman_feeding_baby_tone5"] = {
		names = {"woman_feeding_baby_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 127868},
	},
	["man_feeding_baby_tone1"] = {
		names = {"man_feeding_baby_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 127868},
	},
	["man_feeding_baby_tone2"] = {
		names = {"man_feeding_baby_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 127868},
	},
	["man_feeding_baby_tone3"] = {
		names = {"man_feeding_baby_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 127868},
	},
	["man_feeding_baby_tone4"] = {
		names = {"man_feeding_baby_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 127868},
	},
	["man_feeding_baby_tone5"] = {
		names = {"man_feeding_baby_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 127868},
	},
	["person_bowing_tone1"] = {
		names = {"bow_tone1"},
		codepoints = {128583, 127995},
	},
	["person_bowing_tone2"] = {
		names = {"bow_tone2"},
		codepoints = {128583, 127996},
	},
	["person_bowing_tone3"] = {
		names = {"bow_tone3"},
		codepoints = {128583, 127997},
	},
	["person_bowing_tone4"] = {
		names = {"bow_tone4"},
		codepoints = {128583, 127998},
	},
	["person_bowing_tone5"] = {
		names = {"bow_tone5"},
		codepoints = {128583, 127999},
	},
	["woman_bowing_tone1"] = {
		names = {"woman_bowing_light_skin_tone"},
		codepoints = {128583, 127995, 8205, 9792, 65039},
	},
	["woman_bowing_tone2"] = {
		names = {"woman_bowing_medium_light_skin_tone"},
		codepoints = {128583, 127996, 8205, 9792, 65039},
	},
	["woman_bowing_tone3"] = {
		names = {"woman_bowing_medium_skin_tone"},
		codepoints = {128583, 127997, 8205, 9792, 65039},
	},
	["woman_bowing_tone4"] = {
		names = {"woman_bowing_medium_dark_skin_tone"},
		codepoints = {128583, 127998, 8205, 9792, 65039},
	},
	["woman_bowing_tone5"] = {
		names = {"woman_bowing_dark_skin_tone"},
		codepoints = {128583, 127999, 8205, 9792, 65039},
	},
	["man_bowing_tone1"] = {
		names = {"man_bowing_light_skin_tone"},
		codepoints = {128583, 127995, 8205, 9794, 65039},
	},
	["man_bowing_tone2"] = {
		names = {"man_bowing_medium_light_skin_tone"},
		codepoints = {128583, 127996, 8205, 9794, 65039},
	},
	["man_bowing_tone3"] = {
		names = {"man_bowing_medium_skin_tone"},
		codepoints = {128583, 127997, 8205, 9794, 65039},
	},
	["man_bowing_tone4"] = {
		names = {"man_bowing_medium_dark_skin_tone"},
		codepoints = {128583, 127998, 8205, 9794, 65039},
	},
	["man_bowing_tone5"] = {
		names = {"man_bowing_dark_skin_tone"},
		codepoints = {128583, 127999, 8205, 9794, 65039},
	},
	["person_tipping_hand_tone1"] = {
		names = {"information_desk_person_tone1"},
		codepoints = {128129, 127995},
	},
	["person_tipping_hand_tone2"] = {
		names = {"information_desk_person_tone2"},
		codepoints = {128129, 127996},
	},
	["person_tipping_hand_tone3"] = {
		names = {"information_desk_person_tone3"},
		codepoints = {128129, 127997},
	},
	["person_tipping_hand_tone4"] = {
		names = {"information_desk_person_tone4"},
		codepoints = {128129, 127998},
	},
	["person_tipping_hand_tone5"] = {
		names = {"information_desk_person_tone5"},
		codepoints = {128129, 127999},
	},
	["woman_tipping_hand_tone1"] = {
		names = {"woman_tipping_hand_light_skin_tone"},
		codepoints = {128129, 127995, 8205, 9792, 65039},
	},
	["woman_tipping_hand_tone2"] = {
		names = {"woman_tipping_hand_medium_light_skin_tone"},
		codepoints = {128129, 127996, 8205, 9792, 65039},
	},
	["woman_tipping_hand_tone3"] = {
		names = {"woman_tipping_hand_medium_skin_tone"},
		codepoints = {128129, 127997, 8205, 9792, 65039},
	},
	["woman_tipping_hand_tone4"] = {
		names = {"woman_tipping_hand_medium_dark_skin_tone"},
		codepoints = {128129, 127998, 8205, 9792, 65039},
	},
	["woman_tipping_hand_tone5"] = {
		names = {"woman_tipping_hand_dark_skin_tone"},
		codepoints = {128129, 127999, 8205, 9792, 65039},
	},
	["man_tipping_hand_tone1"] = {
		names = {"man_tipping_hand_light_skin_tone"},
		codepoints = {128129, 127995, 8205, 9794, 65039},
	},
	["man_tipping_hand_tone2"] = {
		names = {"man_tipping_hand_medium_light_skin_tone"},
		codepoints = {128129, 127996, 8205, 9794, 65039},
	},
	["man_tipping_hand_tone3"] = {
		names = {"man_tipping_hand_medium_skin_tone"},
		codepoints = {128129, 127997, 8205, 9794, 65039},
	},
	["man_tipping_hand_tone4"] = {
		names = {"man_tipping_hand_medium_dark_skin_tone"},
		codepoints = {128129, 127998, 8205, 9794, 65039},
	},
	["man_tipping_hand_tone5"] = {
		names = {"man_tipping_hand_dark_skin_tone"},
		codepoints = {128129, 127999, 8205, 9794, 65039},
	},
	["person_gesturing_no_tone1"] = {
		names = {"no_good_tone1"},
		codepoints = {128581, 127995},
	},
	["person_gesturing_no_tone2"] = {
		names = {"no_good_tone2"},
		codepoints = {128581, 127996},
	},
	["person_gesturing_no_tone3"] = {
		names = {"no_good_tone3"},
		codepoints = {128581, 127997},
	},
	["person_gesturing_no_tone4"] = {
		names = {"no_good_tone4"},
		codepoints = {128581, 127998},
	},
	["person_gesturing_no_tone5"] = {
		names = {"no_good_tone5"},
		codepoints = {128581, 127999},
	},
	["woman_gesturing_no_tone1"] = {
		names = {"woman_gesturing_no_light_skin_tone"},
		codepoints = {128581, 127995, 8205, 9792, 65039},
	},
	["woman_gesturing_no_tone2"] = {
		names = {"woman_gesturing_no_medium_light_skin_tone"},
		codepoints = {128581, 127996, 8205, 9792, 65039},
	},
	["woman_gesturing_no_tone3"] = {
		names = {"woman_gesturing_no_medium_skin_tone"},
		codepoints = {128581, 127997, 8205, 9792, 65039},
	},
	["woman_gesturing_no_tone4"] = {
		names = {"woman_gesturing_no_medium_dark_skin_tone"},
		codepoints = {128581, 127998, 8205, 9792, 65039},
	},
	["woman_gesturing_no_tone5"] = {
		names = {"woman_gesturing_no_dark_skin_tone"},
		codepoints = {128581, 127999, 8205, 9792, 65039},
	},
	["man_gesturing_no_tone1"] = {
		names = {"man_gesturing_no_light_skin_tone"},
		codepoints = {128581, 127995, 8205, 9794, 65039},
	},
	["man_gesturing_no_tone2"] = {
		names = {"man_gesturing_no_medium_light_skin_tone"},
		codepoints = {128581, 127996, 8205, 9794, 65039},
	},
	["man_gesturing_no_tone3"] = {
		names = {"man_gesturing_no_medium_skin_tone"},
		codepoints = {128581, 127997, 8205, 9794, 65039},
	},
	["man_gesturing_no_tone4"] = {
		names = {"man_gesturing_no_medium_dark_skin_tone"},
		codepoints = {128581, 127998, 8205, 9794, 65039},
	},
	["man_gesturing_no_tone5"] = {
		names = {"man_gesturing_no_dark_skin_tone"},
		codepoints = {128581, 127999, 8205, 9794, 65039},
	},
	["person_gesturing_ok_tone1"] = {
		names = {},
		codepoints = {128582, 127995},
	},
	["person_gesturing_ok_tone2"] = {
		names = {},
		codepoints = {128582, 127996},
	},
	["person_gesturing_ok_tone3"] = {
		names = {},
		codepoints = {128582, 127997},
	},
	["person_gesturing_ok_tone4"] = {
		names = {},
		codepoints = {128582, 127998},
	},
	["person_gesturing_ok_tone5"] = {
		names = {},
		codepoints = {128582, 127999},
	},
	["woman_gesturing_ok_tone1"] = {
		names = {"woman_gesturing_ok_light_skin_tone"},
		codepoints = {128582, 127995, 8205, 9792, 65039},
	},
	["woman_gesturing_ok_tone2"] = {
		names = {"woman_gesturing_ok_medium_light_skin_tone"},
		codepoints = {128582, 127996, 8205, 9792, 65039},
	},
	["woman_gesturing_ok_tone3"] = {
		names = {"woman_gesturing_ok_medium_skin_tone"},
		codepoints = {128582, 127997, 8205, 9792, 65039},
	},
	["woman_gesturing_ok_tone4"] = {
		names = {"woman_gesturing_ok_medium_dark_skin_tone"},
		codepoints = {128582, 127998, 8205, 9792, 65039},
	},
	["woman_gesturing_ok_tone5"] = {
		names = {"woman_gesturing_ok_dark_skin_tone"},
		codepoints = {128582, 127999, 8205, 9792, 65039},
	},
	["man_gesturing_ok_tone1"] = {
		names = {"man_gesturing_ok_light_skin_tone"},
		codepoints = {128582, 127995, 8205, 9794, 65039},
	},
	["man_gesturing_ok_tone2"] = {
		names = {"man_gesturing_ok_medium_light_skin_tone"},
		codepoints = {128582, 127996, 8205, 9794, 65039},
	},
	["man_gesturing_ok_tone3"] = {
		names = {"man_gesturing_ok_medium_skin_tone"},
		codepoints = {128582, 127997, 8205, 9794, 65039},
	},
	["man_gesturing_ok_tone4"] = {
		names = {"man_gesturing_ok_medium_dark_skin_tone"},
		codepoints = {128582, 127998, 8205, 9794, 65039},
	},
	["man_gesturing_ok_tone5"] = {
		names = {"man_gesturing_ok_dark_skin_tone"},
		codepoints = {128582, 127999, 8205, 9794, 65039},
	},
	["person_raising_hand_tone1"] = {
		names = {"raising_hand_tone1"},
		codepoints = {128587, 127995},
	},
	["person_raising_hand_tone2"] = {
		names = {"raising_hand_tone2"},
		codepoints = {128587, 127996},
	},
	["person_raising_hand_tone3"] = {
		names = {"raising_hand_tone3"},
		codepoints = {128587, 127997},
	},
	["person_raising_hand_tone4"] = {
		names = {"raising_hand_tone4"},
		codepoints = {128587, 127998},
	},
	["person_raising_hand_tone5"] = {
		names = {"raising_hand_tone5"},
		codepoints = {128587, 127999},
	},
	["woman_raising_hand_tone1"] = {
		names = {"woman_raising_hand_light_skin_tone"},
		codepoints = {128587, 127995, 8205, 9792, 65039},
	},
	["woman_raising_hand_tone2"] = {
		names = {"woman_raising_hand_medium_light_skin_tone"},
		codepoints = {128587, 127996, 8205, 9792, 65039},
	},
	["woman_raising_hand_tone3"] = {
		names = {"woman_raising_hand_medium_skin_tone"},
		codepoints = {128587, 127997, 8205, 9792, 65039},
	},
	["woman_raising_hand_tone4"] = {
		names = {"woman_raising_hand_medium_dark_skin_tone"},
		codepoints = {128587, 127998, 8205, 9792, 65039},
	},
	["woman_raising_hand_tone5"] = {
		names = {"woman_raising_hand_dark_skin_tone"},
		codepoints = {128587, 127999, 8205, 9792, 65039},
	},
	["man_raising_hand_tone1"] = {
		names = {"man_raising_hand_light_skin_tone"},
		codepoints = {128587, 127995, 8205, 9794, 65039},
	},
	["man_raising_hand_tone2"] = {
		names = {"man_raising_hand_medium_light_skin_tone"},
		codepoints = {128587, 127996, 8205, 9794, 65039},
	},
	["man_raising_hand_tone3"] = {
		names = {"man_raising_hand_medium_skin_tone"},
		codepoints = {128587, 127997, 8205, 9794, 65039},
	},
	["man_raising_hand_tone4"] = {
		names = {"man_raising_hand_medium_dark_skin_tone"},
		codepoints = {128587, 127998, 8205, 9794, 65039},
	},
	["man_raising_hand_tone5"] = {
		names = {"man_raising_hand_dark_skin_tone"},
		codepoints = {128587, 127999, 8205, 9794, 65039},
	},
	["deaf_person_tone1"] = {
		names = {"deaf_person_light_skin_tone"},
		codepoints = {129487, 127995},
	},
	["deaf_person_tone2"] = {
		names = {"deaf_person_medium_light_skin_tone"},
		codepoints = {129487, 127996},
	},
	["deaf_person_tone3"] = {
		names = {"deaf_person_medium_skin_tone"},
		codepoints = {129487, 127997},
	},
	["deaf_person_tone4"] = {
		names = {"deaf_person_medium_dark_skin_tone"},
		codepoints = {129487, 127998},
	},
	["deaf_person_tone5"] = {
		names = {"deaf_person_dark_skin_tone"},
		codepoints = {129487, 127999},
	},
	["deaf_woman_tone1"] = {
		names = {"deaf_woman_light_skin_tone"},
		codepoints = {129487, 127995, 8205, 9792, 65039},
	},
	["deaf_woman_tone2"] = {
		names = {"deaf_woman_medium_light_skin_tone"},
		codepoints = {129487, 127996, 8205, 9792, 65039},
	},
	["deaf_woman_tone3"] = {
		names = {"deaf_woman_medium_skin_tone"},
		codepoints = {129487, 127997, 8205, 9792, 65039},
	},
	["deaf_woman_tone4"] = {
		names = {"deaf_woman_medium_dark_skin_tone"},
		codepoints = {129487, 127998, 8205, 9792, 65039},
	},
	["deaf_woman_tone5"] = {
		names = {"deaf_woman_dark_skin_tone"},
		codepoints = {129487, 127999, 8205, 9792, 65039},
	},
	["deaf_man_tone1"] = {
		names = {"deaf_man_light_skin_tone"},
		codepoints = {129487, 127995, 8205, 9794, 65039},
	},
	["deaf_man_tone2"] = {
		names = {"deaf_man_medium_light_skin_tone"},
		codepoints = {129487, 127996, 8205, 9794, 65039},
	},
	["deaf_man_tone3"] = {
		names = {"deaf_man_medium_skin_tone"},
		codepoints = {129487, 127997, 8205, 9794, 65039},
	},
	["deaf_man_tone4"] = {
		names = {"deaf_man_medium_dark_skin_tone"},
		codepoints = {129487, 127998, 8205, 9794, 65039},
	},
	["deaf_man_tone5"] = {
		names = {"deaf_man_dark_skin_tone"},
		codepoints = {129487, 127999, 8205, 9794, 65039},
	},
	["person_facepalming_tone1"] = {
		names = {"face_palm_tone1", "facepalm_tone1"},
		codepoints = {129318, 127995},
	},
	["person_facepalming_tone2"] = {
		names = {"face_palm_tone2", "facepalm_tone2"},
		codepoints = {129318, 127996},
	},
	["person_facepalming_tone3"] = {
		names = {"face_palm_tone3", "facepalm_tone3"},
		codepoints = {129318, 127997},
	},
	["person_facepalming_tone4"] = {
		names = {"face_palm_tone4", "facepalm_tone4"},
		codepoints = {129318, 127998},
	},
	["person_facepalming_tone5"] = {
		names = {"face_palm_tone5", "facepalm_tone5"},
		codepoints = {129318, 127999},
	},
	["woman_facepalming_tone1"] = {
		names = {"woman_facepalming_light_skin_tone"},
		codepoints = {129318, 127995, 8205, 9792, 65039},
	},
	["woman_facepalming_tone2"] = {
		names = {"woman_facepalming_medium_light_skin_tone"},
		codepoints = {129318, 127996, 8205, 9792, 65039},
	},
	["woman_facepalming_tone3"] = {
		names = {"woman_facepalming_medium_skin_tone"},
		codepoints = {129318, 127997, 8205, 9792, 65039},
	},
	["woman_facepalming_tone4"] = {
		names = {"woman_facepalming_medium_dark_skin_tone"},
		codepoints = {129318, 127998, 8205, 9792, 65039},
	},
	["woman_facepalming_tone5"] = {
		names = {"woman_facepalming_dark_skin_tone"},
		codepoints = {129318, 127999, 8205, 9792, 65039},
	},
	["man_facepalming_tone1"] = {
		names = {"man_facepalming_light_skin_tone"},
		codepoints = {129318, 127995, 8205, 9794, 65039},
	},
	["man_facepalming_tone2"] = {
		names = {"man_facepalming_medium_light_skin_tone"},
		codepoints = {129318, 127996, 8205, 9794, 65039},
	},
	["man_facepalming_tone3"] = {
		names = {"man_facepalming_medium_skin_tone"},
		codepoints = {129318, 127997, 8205, 9794, 65039},
	},
	["man_facepalming_tone4"] = {
		names = {"man_facepalming_medium_dark_skin_tone"},
		codepoints = {129318, 127998, 8205, 9794, 65039},
	},
	["man_facepalming_tone5"] = {
		names = {"man_facepalming_dark_skin_tone"},
		codepoints = {129318, 127999, 8205, 9794, 65039},
	},
	["person_shrugging_tone1"] = {
		names = {"shrug_tone1"},
		codepoints = {129335, 127995},
	},
	["person_shrugging_tone2"] = {
		names = {"shrug_tone2"},
		codepoints = {129335, 127996},
	},
	["person_shrugging_tone3"] = {
		names = {"shrug_tone3"},
		codepoints = {129335, 127997},
	},
	["person_shrugging_tone4"] = {
		names = {"shrug_tone4"},
		codepoints = {129335, 127998},
	},
	["person_shrugging_tone5"] = {
		names = {"shrug_tone5"},
		codepoints = {129335, 127999},
	},
	["woman_shrugging_tone1"] = {
		names = {"woman_shrugging_light_skin_tone"},
		codepoints = {129335, 127995, 8205, 9792, 65039},
	},
	["woman_shrugging_tone2"] = {
		names = {"woman_shrugging_medium_light_skin_tone"},
		codepoints = {129335, 127996, 8205, 9792, 65039},
	},
	["woman_shrugging_tone3"] = {
		names = {"woman_shrugging_medium_skin_tone"},
		codepoints = {129335, 127997, 8205, 9792, 65039},
	},
	["woman_shrugging_tone4"] = {
		names = {"woman_shrugging_medium_dark_skin_tone"},
		codepoints = {129335, 127998, 8205, 9792, 65039},
	},
	["woman_shrugging_tone5"] = {
		names = {"woman_shrugging_dark_skin_tone"},
		codepoints = {129335, 127999, 8205, 9792, 65039},
	},
	["man_shrugging_tone1"] = {
		names = {"man_shrugging_light_skin_tone"},
		codepoints = {129335, 127995, 8205, 9794, 65039},
	},
	["man_shrugging_tone2"] = {
		names = {"man_shrugging_medium_light_skin_tone"},
		codepoints = {129335, 127996, 8205, 9794, 65039},
	},
	["man_shrugging_tone3"] = {
		names = {"man_shrugging_medium_skin_tone"},
		codepoints = {129335, 127997, 8205, 9794, 65039},
	},
	["man_shrugging_tone4"] = {
		names = {"man_shrugging_medium_dark_skin_tone"},
		codepoints = {129335, 127998, 8205, 9794, 65039},
	},
	["man_shrugging_tone5"] = {
		names = {"man_shrugging_dark_skin_tone"},
		codepoints = {129335, 127999, 8205, 9794, 65039},
	},
	["person_pouting_tone1"] = {
		names = {"person_with_pouting_face_tone1"},
		codepoints = {128590, 127995},
	},
	["person_pouting_tone2"] = {
		names = {"person_with_pouting_face_tone2"},
		codepoints = {128590, 127996},
	},
	["person_pouting_tone3"] = {
		names = {"person_with_pouting_face_tone3"},
		codepoints = {128590, 127997},
	},
	["person_pouting_tone4"] = {
		names = {"person_with_pouting_face_tone4"},
		codepoints = {128590, 127998},
	},
	["person_pouting_tone5"] = {
		names = {"person_with_pouting_face_tone5"},
		codepoints = {128590, 127999},
	},
	["woman_pouting_tone1"] = {
		names = {"woman_pouting_light_skin_tone"},
		codepoints = {128590, 127995, 8205, 9792, 65039},
	},
	["woman_pouting_tone2"] = {
		names = {"woman_pouting_medium_light_skin_tone"},
		codepoints = {128590, 127996, 8205, 9792, 65039},
	},
	["woman_pouting_tone3"] = {
		names = {"woman_pouting_medium_skin_tone"},
		codepoints = {128590, 127997, 8205, 9792, 65039},
	},
	["woman_pouting_tone4"] = {
		names = {"woman_pouting_medium_dark_skin_tone"},
		codepoints = {128590, 127998, 8205, 9792, 65039},
	},
	["woman_pouting_tone5"] = {
		names = {"woman_pouting_dark_skin_tone"},
		codepoints = {128590, 127999, 8205, 9792, 65039},
	},
	["man_pouting_tone1"] = {
		names = {"man_pouting_light_skin_tone"},
		codepoints = {128590, 127995, 8205, 9794, 65039},
	},
	["man_pouting_tone2"] = {
		names = {"man_pouting_medium_light_skin_tone"},
		codepoints = {128590, 127996, 8205, 9794, 65039},
	},
	["man_pouting_tone3"] = {
		names = {"man_pouting_medium_skin_tone"},
		codepoints = {128590, 127997, 8205, 9794, 65039},
	},
	["man_pouting_tone4"] = {
		names = {"man_pouting_medium_dark_skin_tone"},
		codepoints = {128590, 127998, 8205, 9794, 65039},
	},
	["man_pouting_tone5"] = {
		names = {"man_pouting_dark_skin_tone"},
		codepoints = {128590, 127999, 8205, 9794, 65039},
	},
	["person_frowning_tone1"] = {
		names = {},
		codepoints = {128589, 127995},
	},
	["person_frowning_tone2"] = {
		names = {},
		codepoints = {128589, 127996},
	},
	["person_frowning_tone3"] = {
		names = {},
		codepoints = {128589, 127997},
	},
	["person_frowning_tone4"] = {
		names = {},
		codepoints = {128589, 127998},
	},
	["person_frowning_tone5"] = {
		names = {},
		codepoints = {128589, 127999},
	},
	["woman_frowning_tone1"] = {
		names = {"woman_frowning_light_skin_tone"},
		codepoints = {128589, 127995, 8205, 9792, 65039},
	},
	["woman_frowning_tone2"] = {
		names = {"woman_frowning_medium_light_skin_tone"},
		codepoints = {128589, 127996, 8205, 9792, 65039},
	},
	["woman_frowning_tone3"] = {
		names = {"woman_frowning_medium_skin_tone"},
		codepoints = {128589, 127997, 8205, 9792, 65039},
	},
	["woman_frowning_tone4"] = {
		names = {"woman_frowning_medium_dark_skin_tone"},
		codepoints = {128589, 127998, 8205, 9792, 65039},
	},
	["woman_frowning_tone5"] = {
		names = {"woman_frowning_dark_skin_tone"},
		codepoints = {128589, 127999, 8205, 9792, 65039},
	},
	["man_frowning_tone1"] = {
		names = {"man_frowning_light_skin_tone"},
		codepoints = {128589, 127995, 8205, 9794, 65039},
	},
	["man_frowning_tone2"] = {
		names = {"man_frowning_medium_light_skin_tone"},
		codepoints = {128589, 127996, 8205, 9794, 65039},
	},
	["man_frowning_tone3"] = {
		names = {"man_frowning_medium_skin_tone"},
		codepoints = {128589, 127997, 8205, 9794, 65039},
	},
	["man_frowning_tone4"] = {
		names = {"man_frowning_medium_dark_skin_tone"},
		codepoints = {128589, 127998, 8205, 9794, 65039},
	},
	["man_frowning_tone5"] = {
		names = {"man_frowning_dark_skin_tone"},
		codepoints = {128589, 127999, 8205, 9794, 65039},
	},
	["person_getting_haircut_tone1"] = {
		names = {"haircut_tone1"},
		codepoints = {128135, 127995},
	},
	["person_getting_haircut_tone2"] = {
		names = {"haircut_tone2"},
		codepoints = {128135, 127996},
	},
	["person_getting_haircut_tone3"] = {
		names = {"haircut_tone3"},
		codepoints = {128135, 127997},
	},
	["person_getting_haircut_tone4"] = {
		names = {"haircut_tone4"},
		codepoints = {128135, 127998},
	},
	["person_getting_haircut_tone5"] = {
		names = {"haircut_tone5"},
		codepoints = {128135, 127999},
	},
	["woman_getting_haircut_tone1"] = {
		names = {"woman_getting_haircut_light_skin_tone"},
		codepoints = {128135, 127995, 8205, 9792, 65039},
	},
	["woman_getting_haircut_tone2"] = {
		names = {"woman_getting_haircut_medium_light_skin_tone"},
		codepoints = {128135, 127996, 8205, 9792, 65039},
	},
	["woman_getting_haircut_tone3"] = {
		names = {"woman_getting_haircut_medium_skin_tone"},
		codepoints = {128135, 127997, 8205, 9792, 65039},
	},
	["woman_getting_haircut_tone4"] = {
		names = {"woman_getting_haircut_medium_dark_skin_tone"},
		codepoints = {128135, 127998, 8205, 9792, 65039},
	},
	["woman_getting_haircut_tone5"] = {
		names = {"woman_getting_haircut_dark_skin_tone"},
		codepoints = {128135, 127999, 8205, 9792, 65039},
	},
	["man_getting_haircut_tone1"] = {
		names = {"man_getting_haircut_light_skin_tone"},
		codepoints = {128135, 127995, 8205, 9794, 65039},
	},
	["man_getting_haircut_tone2"] = {
		names = {"man_getting_haircut_medium_light_skin_tone"},
		codepoints = {128135, 127996, 8205, 9794, 65039},
	},
	["man_getting_haircut_tone3"] = {
		names = {"man_getting_haircut_medium_skin_tone"},
		codepoints = {128135, 127997, 8205, 9794, 65039},
	},
	["man_getting_haircut_tone4"] = {
		names = {"man_getting_haircut_medium_dark_skin_tone"},
		codepoints = {128135, 127998, 8205, 9794, 65039},
	},
	["man_getting_haircut_tone5"] = {
		names = {"man_getting_haircut_dark_skin_tone"},
		codepoints = {128135, 127999, 8205, 9794, 65039},
	},
	["person_getting_massage_tone1"] = {
		names = {"massage_tone1"},
		codepoints = {128134, 127995},
	},
	["person_getting_massage_tone2"] = {
		names = {"massage_tone2"},
		codepoints = {128134, 127996},
	},
	["person_getting_massage_tone3"] = {
		names = {"massage_tone3"},
		codepoints = {128134, 127997},
	},
	["person_getting_massage_tone4"] = {
		names = {"massage_tone4"},
		codepoints = {128134, 127998},
	},
	["person_getting_massage_tone5"] = {
		names = {"massage_tone5"},
		codepoints = {128134, 127999},
	},
	["woman_getting_face_massage_tone1"] = {
		names = {"woman_getting_face_massage_light_skin_tone"},
		codepoints = {128134, 127995, 8205, 9792, 65039},
	},
	["woman_getting_face_massage_tone2"] = {
		names = {"woman_getting_face_massage_medium_light_skin_tone"},
		codepoints = {128134, 127996, 8205, 9792, 65039},
	},
	["woman_getting_face_massage_tone3"] = {
		names = {"woman_getting_face_massage_medium_skin_tone"},
		codepoints = {128134, 127997, 8205, 9792, 65039},
	},
	["woman_getting_face_massage_tone4"] = {
		names = {"woman_getting_face_massage_medium_dark_skin_tone"},
		codepoints = {128134, 127998, 8205, 9792, 65039},
	},
	["woman_getting_face_massage_tone5"] = {
		names = {"woman_getting_face_massage_dark_skin_tone"},
		codepoints = {128134, 127999, 8205, 9792, 65039},
	},
	["man_getting_face_massage_tone1"] = {
		names = {"man_getting_face_massage_light_skin_tone"},
		codepoints = {128134, 127995, 8205, 9794, 65039},
	},
	["man_getting_face_massage_tone2"] = {
		names = {"man_getting_face_massage_medium_light_skin_tone"},
		codepoints = {128134, 127996, 8205, 9794, 65039},
	},
	["man_getting_face_massage_tone3"] = {
		names = {"man_getting_face_massage_medium_skin_tone"},
		codepoints = {128134, 127997, 8205, 9794, 65039},
	},
	["man_getting_face_massage_tone4"] = {
		names = {"man_getting_face_massage_medium_dark_skin_tone"},
		codepoints = {128134, 127998, 8205, 9794, 65039},
	},
	["man_getting_face_massage_tone5"] = {
		names = {"man_getting_face_massage_dark_skin_tone"},
		codepoints = {128134, 127999, 8205, 9794, 65039},
	},
	["person_in_steamy_room_tone1"] = {
		names = {"person_in_steamy_room_light_skin_tone"},
		codepoints = {129494, 127995},
	},
	["person_in_steamy_room_tone2"] = {
		names = {"person_in_steamy_room_medium_light_skin_tone"},
		codepoints = {129494, 127996},
	},
	["person_in_steamy_room_tone3"] = {
		names = {"person_in_steamy_room_medium_skin_tone"},
		codepoints = {129494, 127997},
	},
	["person_in_steamy_room_tone4"] = {
		names = {"person_in_steamy_room_medium_dark_skin_tone"},
		codepoints = {129494, 127998},
	},
	["person_in_steamy_room_tone5"] = {
		names = {"person_in_steamy_room_dark_skin_tone"},
		codepoints = {129494, 127999},
	},
	["woman_in_steamy_room_tone1"] = {
		names = {"woman_in_steamy_room_light_skin_tone"},
		codepoints = {129494, 127995, 8205, 9792, 65039},
	},
	["woman_in_steamy_room_tone2"] = {
		names = {"woman_in_steamy_room_medium_light_skin_tone"},
		codepoints = {129494, 127996, 8205, 9792, 65039},
	},
	["woman_in_steamy_room_tone3"] = {
		names = {"woman_in_steamy_room_medium_skin_tone"},
		codepoints = {129494, 127997, 8205, 9792, 65039},
	},
	["woman_in_steamy_room_tone4"] = {
		names = {"woman_in_steamy_room_medium_dark_skin_tone"},
		codepoints = {129494, 127998, 8205, 9792, 65039},
	},
	["woman_in_steamy_room_tone5"] = {
		names = {"woman_in_steamy_room_dark_skin_tone"},
		codepoints = {129494, 127999, 8205, 9792, 65039},
	},
	["man_in_steamy_room_tone1"] = {
		names = {"man_in_steamy_room_light_skin_tone"},
		codepoints = {129494, 127995, 8205, 9794, 65039},
	},
	["man_in_steamy_room_tone2"] = {
		names = {"man_in_steamy_room_medium_light_skin_tone"},
		codepoints = {129494, 127996, 8205, 9794, 65039},
	},
	["man_in_steamy_room_tone3"] = {
		names = {"man_in_steamy_room_medium_skin_tone"},
		codepoints = {129494, 127997, 8205, 9794, 65039},
	},
	["man_in_steamy_room_tone4"] = {
		names = {"man_in_steamy_room_medium_dark_skin_tone"},
		codepoints = {129494, 127998, 8205, 9794, 65039},
	},
	["man_in_steamy_room_tone5"] = {
		names = {"man_in_steamy_room_dark_skin_tone"},
		codepoints = {129494, 127999, 8205, 9794, 65039},
	},
	["nail_care_tone1"] = {
		names = {},
		codepoints = {128133, 127995},
	},
	["nail_care_tone2"] = {
		names = {},
		codepoints = {128133, 127996},
	},
	["nail_care_tone3"] = {
		names = {},
		codepoints = {128133, 127997},
	},
	["nail_care_tone4"] = {
		names = {},
		codepoints = {128133, 127998},
	},
	["nail_care_tone5"] = {
		names = {},
		codepoints = {128133, 127999},
	},
	["selfie_tone1"] = {
		names = {},
		codepoints = {129331, 127995},
	},
	["selfie_tone2"] = {
		names = {},
		codepoints = {129331, 127996},
	},
	["selfie_tone3"] = {
		names = {},
		codepoints = {129331, 127997},
	},
	["selfie_tone4"] = {
		names = {},
		codepoints = {129331, 127998},
	},
	["selfie_tone5"] = {
		names = {},
		codepoints = {129331, 127999},
	},
	["dancer_tone1"] = {
		names = {},
		codepoints = {128131, 127995},
	},
	["dancer_tone2"] = {
		names = {},
		codepoints = {128131, 127996},
	},
	["dancer_tone3"] = {
		names = {},
		codepoints = {128131, 127997},
	},
	["dancer_tone4"] = {
		names = {},
		codepoints = {128131, 127998},
	},
	["dancer_tone5"] = {
		names = {},
		codepoints = {128131, 127999},
	},
	["man_dancing_tone1"] = {
		names = {"male_dancer_tone1"},
		codepoints = {128378, 127995},
	},
	["man_dancing_tone2"] = {
		names = {"male_dancer_tone2"},
		codepoints = {128378, 127996},
	},
	["man_dancing_tone3"] = {
		names = {"male_dancer_tone3"},
		codepoints = {128378, 127997},
	},
	["man_dancing_tone5"] = {
		names = {"male_dancer_tone5"},
		codepoints = {128378, 127999},
	},
	["man_dancing_tone4"] = {
		names = {"male_dancer_tone4"},
		codepoints = {128378, 127998},
	},
	["ballet_dancer_tone1"] = {
		names = {"ballet_dancer_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 129648},
	},
	["ballet_dancer_tone2"] = {
		names = {"ballet_dancer_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 129648},
	},
	["ballet_dancer_tone3"] = {
		names = {"ballet_dancer_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 129648},
	},
	["ballet_dancer_tone4"] = {
		names = {"ballet_dancer_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 129648},
	},
	["ballet_dancer_tone5"] = {
		names = {"ballet_dancer_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 129648},
	},
	["people_with_bunny_ears_tone1"] = {
		names = {"people_with_bunny_ears_light_skin_tone"},
		codepoints = {128111, 127995},
	},
	["people_with_bunny_ears_tone1_tone2"] = {
		names = {"people_with_bunny_ears_light_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 128048, 8205, 129489, 127996},
	},
	["people_with_bunny_ears_tone1_tone3"] = {
		names = {"people_with_bunny_ears_light_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127995, 8205, 128048, 8205, 129489, 127997},
	},
	["people_with_bunny_ears_tone1_tone4"] = {
		names = {"people_with_bunny_ears_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127995, 8205, 128048, 8205, 129489, 127998},
	},
	["people_with_bunny_ears_tone1_tone5"] = {
		names = {"people_with_bunny_ears_light_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127995, 8205, 128048, 8205, 129489, 127999},
	},
	["people_with_bunny_ears_tone2_tone1"] = {
		names = {"people_with_bunny_ears_medium_light_skin_tone_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 128048, 8205, 129489, 127995},
	},
	["people_with_bunny_ears_tone2"] = {
		names = {"people_with_bunny_ears_medium_light_skin_tone"},
		codepoints = {128111, 127996},
	},
	["people_with_bunny_ears_tone2_tone3"] = {
		names = {"people_with_bunny_ears_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127996, 8205, 128048, 8205, 129489, 127997},
	},
	["people_with_bunny_ears_tone2_tone4"] = {
		names = {"people_with_bunny_ears_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127996, 8205, 128048, 8205, 129489, 127998},
	},
	["people_with_bunny_ears_tone2_tone5"] = {
		names = {"people_with_bunny_ears_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127996, 8205, 128048, 8205, 129489, 127999},
	},
	["people_with_bunny_ears_tone3_tone1"] = {
		names = {"people_with_bunny_ears_medium_skin_tone_light_skin_tone"},
		codepoints = {129489, 127997, 8205, 128048, 8205, 129489, 127995},
	},
	["people_with_bunny_ears_tone3_tone2"] = {
		names = {"people_with_bunny_ears_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127997, 8205, 128048, 8205, 129489, 127996},
	},
	["people_with_bunny_ears_tone3"] = {
		names = {"people_with_bunny_ears_medium_skin_tone"},
		codepoints = {128111, 127997},
	},
	["people_with_bunny_ears_tone3_tone4"] = {
		names = {"people_with_bunny_ears_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127997, 8205, 128048, 8205, 129489, 127998},
	},
	["people_with_bunny_ears_tone3_tone5"] = {
		names = {"people_with_bunny_ears_medium_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127997, 8205, 128048, 8205, 129489, 127999},
	},
	["people_with_bunny_ears_tone4_tone1"] = {
		names = {"people_with_bunny_ears_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {129489, 127998, 8205, 128048, 8205, 129489, 127995},
	},
	["people_with_bunny_ears_tone4_tone2"] = {
		names = {"people_with_bunny_ears_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127998, 8205, 128048, 8205, 129489, 127996},
	},
	["people_with_bunny_ears_tone4_tone3"] = {
		names = {"people_with_bunny_ears_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127998, 8205, 128048, 8205, 129489, 127997},
	},
	["people_with_bunny_ears_tone4"] = {
		names = {"people_with_bunny_ears_medium_dark_skin_tone"},
		codepoints = {128111, 127998},
	},
	["people_with_bunny_ears_tone4_tone5"] = {
		names = {"people_with_bunny_ears_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 128048, 8205, 129489, 127999},
	},
	["people_with_bunny_ears_tone5_tone1"] = {
		names = {"people_with_bunny_ears_dark_skin_tone_light_skin_tone"},
		codepoints = {129489, 127999, 8205, 128048, 8205, 129489, 127995},
	},
	["people_with_bunny_ears_tone5_tone2"] = {
		names = {"people_with_bunny_ears_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127999, 8205, 128048, 8205, 129489, 127996},
	},
	["people_with_bunny_ears_tone5_tone3"] = {
		names = {"people_with_bunny_ears_dark_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127999, 8205, 128048, 8205, 129489, 127997},
	},
	["people_with_bunny_ears_tone5_tone4"] = {
		names = {"people_with_bunny_ears_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 128048, 8205, 129489, 127998},
	},
	["people_with_bunny_ears_tone5"] = {
		names = {"people_with_bunny_ears_dark_skin_tone"},
		codepoints = {128111, 127999},
	},
	["women_with_bunny_ears_tone1"] = {
		names = {"women_with_bunny_ears_light_skin_tone"},
		codepoints = {128111, 127995, 8205, 9792, 65039},
	},
	["women_with_bunny_ears_tone1_tone2"] = {
		names = {"women_with_bunny_ears_light_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 128048, 8205, 128105, 127996},
	},
	["women_with_bunny_ears_tone1_tone3"] = {
		names = {"women_with_bunny_ears_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127995, 8205, 128048, 8205, 128105, 127997},
	},
	["women_with_bunny_ears_tone1_tone4"] = {
		names = {"women_with_bunny_ears_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 128048, 8205, 128105, 127998},
	},
	["women_with_bunny_ears_tone1_tone5"] = {
		names = {"women_with_bunny_ears_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 128048, 8205, 128105, 127999},
	},
	["women_with_bunny_ears_tone2_tone1"] = {
		names = {"women_with_bunny_ears_medium_light_skin_tone_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 128048, 8205, 128105, 127995},
	},
	["women_with_bunny_ears_tone2"] = {
		names = {"women_with_bunny_ears_medium_light_skin_tone"},
		codepoints = {128111, 127996, 8205, 9792, 65039},
	},
	["women_with_bunny_ears_tone2_tone3"] = {
		names = {"women_with_bunny_ears_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127996, 8205, 128048, 8205, 128105, 127997},
	},
	["women_with_bunny_ears_tone2_tone4"] = {
		names = {"women_with_bunny_ears_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 128048, 8205, 128105, 127998},
	},
	["women_with_bunny_ears_tone2_tone5"] = {
		names = {"women_with_bunny_ears_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 128048, 8205, 128105, 127999},
	},
	["women_with_bunny_ears_tone3_tone1"] = {
		names = {"women_with_bunny_ears_medium_skin_tone_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 128048, 8205, 128105, 127995},
	},
	["women_with_bunny_ears_tone3_tone2"] = {
		names = {"women_with_bunny_ears_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 128048, 8205, 128105, 127996},
	},
	["women_with_bunny_ears_tone3"] = {
		names = {"women_with_bunny_ears_medium_skin_tone"},
		codepoints = {128111, 127997, 8205, 9792, 65039},
	},
	["women_with_bunny_ears_tone3_tone4"] = {
		names = {"women_with_bunny_ears_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 128048, 8205, 128105, 127998},
	},
	["women_with_bunny_ears_tone3_tone5"] = {
		names = {"women_with_bunny_ears_medium_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 128048, 8205, 128105, 127999},
	},
	["women_with_bunny_ears_tone4_tone1"] = {
		names = {"women_with_bunny_ears_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 128048, 8205, 128105, 127995},
	},
	["women_with_bunny_ears_tone4_tone2"] = {
		names = {"women_with_bunny_ears_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 128048, 8205, 128105, 127996},
	},
	["women_with_bunny_ears_tone4_tone3"] = {
		names = {"women_with_bunny_ears_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127998, 8205, 128048, 8205, 128105, 127997},
	},
	["women_with_bunny_ears_tone4"] = {
		names = {"women_with_bunny_ears_medium_dark_skin_tone"},
		codepoints = {128111, 127998, 8205, 9792, 65039},
	},
	["women_with_bunny_ears_tone4_tone5"] = {
		names = {"women_with_bunny_ears_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 128048, 8205, 128105, 127999},
	},
	["women_with_bunny_ears_tone5_tone1"] = {
		names = {"women_with_bunny_ears_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 128048, 8205, 128105, 127995},
	},
	["women_with_bunny_ears_tone5_tone2"] = {
		names = {"women_with_bunny_ears_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 128048, 8205, 128105, 127996},
	},
	["women_with_bunny_ears_tone5_tone3"] = {
		names = {"women_with_bunny_ears_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127999, 8205, 128048, 8205, 128105, 127997},
	},
	["women_with_bunny_ears_tone5_tone4"] = {
		names = {"women_with_bunny_ears_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 128048, 8205, 128105, 127998},
	},
	["women_with_bunny_ears_tone5"] = {
		names = {"women_with_bunny_ears_dark_skin_tone"},
		codepoints = {128111, 127999, 8205, 9792, 65039},
	},
	["men_with_bunny_ears_tone1"] = {
		names = {"men_with_bunny_ears_light_skin_tone"},
		codepoints = {128111, 127995, 8205, 9794, 65039},
	},
	["men_with_bunny_ears_tone1_tone2"] = {
		names = {"men_with_bunny_ears_light_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 128048, 8205, 128104, 127996},
	},
	["men_with_bunny_ears_tone1_tone3"] = {
		names = {"men_with_bunny_ears_light_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127995, 8205, 128048, 8205, 128104, 127997},
	},
	["men_with_bunny_ears_tone1_tone4"] = {
		names = {"men_with_bunny_ears_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127995, 8205, 128048, 8205, 128104, 127998},
	},
	["men_with_bunny_ears_tone1_tone5"] = {
		names = {"men_with_bunny_ears_light_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127995, 8205, 128048, 8205, 128104, 127999},
	},
	["men_with_bunny_ears_tone2_tone1"] = {
		names = {"men_with_bunny_ears_medium_light_skin_tone_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 128048, 8205, 128104, 127995},
	},
	["men_with_bunny_ears_tone2"] = {
		names = {"men_with_bunny_ears_medium_light_skin_tone"},
		codepoints = {128111, 127996, 8205, 9794, 65039},
	},
	["men_with_bunny_ears_tone2_tone3"] = {
		names = {"men_with_bunny_ears_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127996, 8205, 128048, 8205, 128104, 127997},
	},
	["men_with_bunny_ears_tone2_tone4"] = {
		names = {"men_with_bunny_ears_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127996, 8205, 128048, 8205, 128104, 127998},
	},
	["men_with_bunny_ears_tone2_tone5"] = {
		names = {"men_with_bunny_ears_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127996, 8205, 128048, 8205, 128104, 127999},
	},
	["men_with_bunny_ears_tone3_tone1"] = {
		names = {"men_with_bunny_ears_medium_skin_tone_light_skin_tone"},
		codepoints = {128104, 127997, 8205, 128048, 8205, 128104, 127995},
	},
	["men_with_bunny_ears_tone3_tone2"] = {
		names = {"men_with_bunny_ears_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127997, 8205, 128048, 8205, 128104, 127996},
	},
	["men_with_bunny_ears_tone3"] = {
		names = {"men_with_bunny_ears_medium_skin_tone"},
		codepoints = {128111, 127997, 8205, 9794, 65039},
	},
	["men_with_bunny_ears_tone3_tone4"] = {
		names = {"men_with_bunny_ears_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127997, 8205, 128048, 8205, 128104, 127998},
	},
	["men_with_bunny_ears_tone3_tone5"] = {
		names = {"men_with_bunny_ears_medium_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127997, 8205, 128048, 8205, 128104, 127999},
	},
	["men_with_bunny_ears_tone4_tone1"] = {
		names = {"men_with_bunny_ears_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {128104, 127998, 8205, 128048, 8205, 128104, 127995},
	},
	["men_with_bunny_ears_tone4_tone2"] = {
		names = {"men_with_bunny_ears_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127998, 8205, 128048, 8205, 128104, 127996},
	},
	["men_with_bunny_ears_tone4_tone3"] = {
		names = {"men_with_bunny_ears_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127998, 8205, 128048, 8205, 128104, 127997},
	},
	["men_with_bunny_ears_tone4"] = {
		names = {"men_with_bunny_ears_medium_dark_skin_tone"},
		codepoints = {128111, 127998, 8205, 9794, 65039},
	},
	["men_with_bunny_ears_tone4_tone5"] = {
		names = {"men_with_bunny_ears_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 128048, 8205, 128104, 127999},
	},
	["men_with_bunny_ears_tone5_tone1"] = {
		names = {"men_with_bunny_ears_dark_skin_tone_light_skin_tone"},
		codepoints = {128104, 127999, 8205, 128048, 8205, 128104, 127995},
	},
	["men_with_bunny_ears_tone5_tone2"] = {
		names = {"men_with_bunny_ears_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127999, 8205, 128048, 8205, 128104, 127996},
	},
	["men_with_bunny_ears_tone5_tone3"] = {
		names = {"men_with_bunny_ears_dark_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127999, 8205, 128048, 8205, 128104, 127997},
	},
	["men_with_bunny_ears_tone5_tone4"] = {
		names = {"men_with_bunny_ears_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 128048, 8205, 128104, 127998},
	},
	["men_with_bunny_ears_tone5"] = {
		names = {"men_with_bunny_ears_dark_skin_tone"},
		codepoints = {128111, 127999, 8205, 9794, 65039},
	},
	["levitate_tone1"] = {
		names = {"man_in_business_suit_levitating_tone1", "man_in_business_suit_levitating_light_skin_tone"},
		codepoints = {128372, 127995},
	},
	["levitate_tone2"] = {
		names = {"man_in_business_suit_levitating_tone2", "man_in_business_suit_levitating_medium_light_skin_tone"},
		codepoints = {128372, 127996},
	},
	["levitate_tone3"] = {
		names = {"man_in_business_suit_levitating_tone3", "man_in_business_suit_levitating_medium_skin_tone"},
		codepoints = {128372, 127997},
	},
	["levitate_tone4"] = {
		names = {"man_in_business_suit_levitating_tone4", "man_in_business_suit_levitating_medium_dark_skin_tone"},
		codepoints = {128372, 127998},
	},
	["levitate_tone5"] = {
		names = {"man_in_business_suit_levitating_tone5", "man_in_business_suit_levitating_dark_skin_tone"},
		codepoints = {128372, 127999},
	},
	["person_in_manual_wheelchair_tone1"] = {
		names = {"person_in_manual_wheelchair_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 129469},
	},
	["person_in_manual_wheelchair_tone2"] = {
		names = {"person_in_manual_wheelchair_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 129469},
	},
	["person_in_manual_wheelchair_tone3"] = {
		names = {"person_in_manual_wheelchair_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 129469},
	},
	["person_in_manual_wheelchair_tone4"] = {
		names = {"person_in_manual_wheelchair_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 129469},
	},
	["person_in_manual_wheelchair_tone5"] = {
		names = {"person_in_manual_wheelchair_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 129469},
	},
	["woman_in_manual_wheelchair_tone1"] = {
		names = {"woman_in_manual_wheelchair_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 129469},
	},
	["woman_in_manual_wheelchair_tone2"] = {
		names = {"woman_in_manual_wheelchair_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 129469},
	},
	["woman_in_manual_wheelchair_tone3"] = {
		names = {"woman_in_manual_wheelchair_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 129469},
	},
	["woman_in_manual_wheelchair_tone4"] = {
		names = {"woman_in_manual_wheelchair_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 129469},
	},
	["woman_in_manual_wheelchair_tone5"] = {
		names = {"woman_in_manual_wheelchair_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 129469},
	},
	["man_in_manual_wheelchair_tone1"] = {
		names = {"man_in_manual_wheelchair_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 129469},
	},
	["man_in_manual_wheelchair_tone2"] = {
		names = {"man_in_manual_wheelchair_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 129469},
	},
	["man_in_manual_wheelchair_tone3"] = {
		names = {"man_in_manual_wheelchair_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 129469},
	},
	["man_in_manual_wheelchair_tone4"] = {
		names = {"man_in_manual_wheelchair_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 129469},
	},
	["man_in_manual_wheelchair_tone5"] = {
		names = {"man_in_manual_wheelchair_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 129469},
	},
	["person_in_manual_wheelchair_facing_right_tone1"] = {
		names = {"person_in_manual_wheelchair_facing_right_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 129469, 8205, 10145, 65039},
	},
	["person_in_manual_wheelchair_facing_right_tone2"] = {
		names = {"person_in_manual_wheelchair_facing_right_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 129469, 8205, 10145, 65039},
	},
	["person_in_manual_wheelchair_facing_right_tone3"] = {
		names = {"person_in_manual_wheelchair_facing_right_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 129469, 8205, 10145, 65039},
	},
	["person_in_manual_wheelchair_facing_right_tone4"] = {
		names = {"person_in_manual_wheelchair_facing_right_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 129469, 8205, 10145, 65039},
	},
	["person_in_manual_wheelchair_facing_right_tone5"] = {
		names = {"person_in_manual_wheelchair_facing_right_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 129469, 8205, 10145, 65039},
	},
	["woman_in_manual_wheelchair_facing_right_tone1"] = {
		names = {"woman_in_manual_wheelchair_facing_right_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 129469, 8205, 10145, 65039},
	},
	["woman_in_manual_wheelchair_facing_right_tone2"] = {
		names = {"woman_in_manual_wheelchair_facing_right_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 129469, 8205, 10145, 65039},
	},
	["woman_in_manual_wheelchair_facing_right_tone3"] = {
		names = {"woman_in_manual_wheelchair_facing_right_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 129469, 8205, 10145, 65039},
	},
	["woman_in_manual_wheelchair_facing_right_tone4"] = {
		names = {"woman_in_manual_wheelchair_facing_right_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 129469, 8205, 10145, 65039},
	},
	["woman_in_manual_wheelchair_facing_right_tone5"] = {
		names = {"woman_in_manual_wheelchair_facing_right_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 129469, 8205, 10145, 65039},
	},
	["man_in_manual_wheelchair_facing_right_tone2"] = {
		names = {"man_in_manual_wheelchair_facing_right_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 129469, 8205, 10145, 65039},
	},
	["man_in_manual_wheelchair_facing_right_tone1"] = {
		names = {"man_in_manual_wheelchair_facing_right_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 129469, 8205, 10145, 65039},
	},
	["man_in_manual_wheelchair_facing_right_tone3"] = {
		names = {"man_in_manual_wheelchair_facing_right_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 129469, 8205, 10145, 65039},
	},
	["man_in_manual_wheelchair_facing_right_tone4"] = {
		names = {"man_in_manual_wheelchair_facing_right_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 129469, 8205, 10145, 65039},
	},
	["man_in_manual_wheelchair_facing_right_tone5"] = {
		names = {"man_in_manual_wheelchair_facing_right_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 129469, 8205, 10145, 65039},
	},
	["person_in_motorized_wheelchair_tone1"] = {
		names = {"person_in_motorized_wheelchair_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 129468},
	},
	["person_in_motorized_wheelchair_tone2"] = {
		names = {"person_in_motorized_wheelchair_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 129468},
	},
	["person_in_motorized_wheelchair_tone3"] = {
		names = {"person_in_motorized_wheelchair_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 129468},
	},
	["person_in_motorized_wheelchair_tone4"] = {
		names = {"person_in_motorized_wheelchair_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 129468},
	},
	["person_in_motorized_wheelchair_tone5"] = {
		names = {"person_in_motorized_wheelchair_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 129468},
	},
	["woman_in_motorized_wheelchair_tone1"] = {
		names = {"woman_in_motorized_wheelchair_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 129468},
	},
	["woman_in_motorized_wheelchair_tone2"] = {
		names = {"woman_in_motorized_wheelchair_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 129468},
	},
	["woman_in_motorized_wheelchair_tone3"] = {
		names = {"woman_in_motorized_wheelchair_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 129468},
	},
	["woman_in_motorized_wheelchair_tone4"] = {
		names = {"woman_in_motorized_wheelchair_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 129468},
	},
	["woman_in_motorized_wheelchair_tone5"] = {
		names = {"woman_in_motorized_wheelchair_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 129468},
	},
	["man_in_motorized_wheelchair_tone1"] = {
		names = {"man_in_motorized_wheelchair_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 129468},
	},
	["man_in_motorized_wheelchair_tone2"] = {
		names = {"man_in_motorized_wheelchair_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 129468},
	},
	["man_in_motorized_wheelchair_tone3"] = {
		names = {"man_in_motorized_wheelchair_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 129468},
	},
	["man_in_motorized_wheelchair_tone4"] = {
		names = {"man_in_motorized_wheelchair_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 129468},
	},
	["man_in_motorized_wheelchair_tone5"] = {
		names = {"man_in_motorized_wheelchair_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 129468},
	},
	["person_in_motorized_wheelchair_facing_right_tone1"] = {
		names = {"person_in_motorized_wheelchair_facing_right_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 129468, 8205, 10145, 65039},
	},
	["person_in_motorized_wheelchair_facing_right_tone2"] = {
		names = {"person_in_motorized_wheelchair_facing_right_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 129468, 8205, 10145, 65039},
	},
	["person_in_motorized_wheelchair_facing_right_tone3"] = {
		names = {"person_in_motorized_wheelchair_facing_right_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 129468, 8205, 10145, 65039},
	},
	["person_in_motorized_wheelchair_facing_right_tone4"] = {
		names = {"person_in_motorized_wheelchair_facing_right_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 129468, 8205, 10145, 65039},
	},
	["person_in_motorized_wheelchair_facing_right_tone5"] = {
		names = {"person_in_motorized_wheelchair_facing_right_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 129468, 8205, 10145, 65039},
	},
	["woman_in_motorized_wheelchair_facing_right_tone1"] = {
		names = {"woman_in_motorized_wheelchair_facing_right_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 129468, 8205, 10145, 65039},
	},
	["woman_in_motorized_wheelchair_facing_right_tone2"] = {
		names = {"woman_in_motorized_wheelchair_facing_right_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 129468, 8205, 10145, 65039},
	},
	["woman_in_motorized_wheelchair_facing_right_tone3"] = {
		names = {"woman_in_motorized_wheelchair_facing_right_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 129468, 8205, 10145, 65039},
	},
	["woman_in_motorized_wheelchair_facing_right_tone4"] = {
		names = {"woman_in_motorized_wheelchair_facing_right_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 129468, 8205, 10145, 65039},
	},
	["woman_in_motorized_wheelchair_facing_right_tone5"] = {
		names = {"woman_in_motorized_wheelchair_facing_right_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 129468, 8205, 10145, 65039},
	},
	["man_in_motorized_wheelchair_facing_right_tone1"] = {
		names = {"man_in_motorized_wheelchair_facing_right_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 129468, 8205, 10145, 65039},
	},
	["man_in_motorized_wheelchair_facing_right_tone2"] = {
		names = {"man_in_motorized_wheelchair_facing_right_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 129468, 8205, 10145, 65039},
	},
	["man_in_motorized_wheelchair_facing_right_tone3"] = {
		names = {"man_in_motorized_wheelchair_facing_right_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 129468, 8205, 10145, 65039},
	},
	["man_in_motorized_wheelchair_facing_right_tone4"] = {
		names = {"man_in_motorized_wheelchair_facing_right_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 129468, 8205, 10145, 65039},
	},
	["man_in_motorized_wheelchair_facing_right_tone5"] = {
		names = {"man_in_motorized_wheelchair_facing_right_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 129468, 8205, 10145, 65039},
	},
	["person_walking_tone1"] = {
		names = {"walking_tone1"},
		codepoints = {128694, 127995},
	},
	["person_walking_tone2"] = {
		names = {"walking_tone2"},
		codepoints = {128694, 127996},
	},
	["person_walking_tone3"] = {
		names = {"walking_tone3"},
		codepoints = {128694, 127997},
	},
	["person_walking_tone4"] = {
		names = {"walking_tone4"},
		codepoints = {128694, 127998},
	},
	["person_walking_tone5"] = {
		names = {"walking_tone5"},
		codepoints = {128694, 127999},
	},
	["woman_walking_tone1"] = {
		names = {"woman_walking_light_skin_tone"},
		codepoints = {128694, 127995, 8205, 9792, 65039},
	},
	["woman_walking_tone2"] = {
		names = {"woman_walking_medium_light_skin_tone"},
		codepoints = {128694, 127996, 8205, 9792, 65039},
	},
	["woman_walking_tone3"] = {
		names = {"woman_walking_medium_skin_tone"},
		codepoints = {128694, 127997, 8205, 9792, 65039},
	},
	["woman_walking_tone4"] = {
		names = {"woman_walking_medium_dark_skin_tone"},
		codepoints = {128694, 127998, 8205, 9792, 65039},
	},
	["woman_walking_tone5"] = {
		names = {"woman_walking_dark_skin_tone"},
		codepoints = {128694, 127999, 8205, 9792, 65039},
	},
	["man_walking_tone1"] = {
		names = {"man_walking_light_skin_tone"},
		codepoints = {128694, 127995, 8205, 9794, 65039},
	},
	["man_walking_tone2"] = {
		names = {"man_walking_medium_light_skin_tone"},
		codepoints = {128694, 127996, 8205, 9794, 65039},
	},
	["man_walking_tone3"] = {
		names = {"man_walking_medium_skin_tone"},
		codepoints = {128694, 127997, 8205, 9794, 65039},
	},
	["man_walking_tone4"] = {
		names = {"man_walking_medium_dark_skin_tone"},
		codepoints = {128694, 127998, 8205, 9794, 65039},
	},
	["man_walking_tone5"] = {
		names = {"man_walking_dark_skin_tone"},
		codepoints = {128694, 127999, 8205, 9794, 65039},
	},
	["person_walking_facing_right_tone1"] = {
		names = {"person_walking_facing_right_light_skin_tone"},
		codepoints = {128694, 127995, 8205, 10145, 65039},
	},
	["person_walking_facing_right_tone2"] = {
		names = {"person_walking_facing_right_medium_light_skin_tone"},
		codepoints = {128694, 127996, 8205, 10145, 65039},
	},
	["person_walking_facing_right_tone3"] = {
		names = {"person_walking_facing_right_medium_skin_tone"},
		codepoints = {128694, 127997, 8205, 10145, 65039},
	},
	["person_walking_facing_right_tone4"] = {
		names = {"person_walking_facing_right_medium_dark_skin_tone"},
		codepoints = {128694, 127998, 8205, 10145, 65039},
	},
	["person_walking_facing_right_tone5"] = {
		names = {"person_walking_facing_right_dark_skin_tone"},
		codepoints = {128694, 127999, 8205, 10145, 65039},
	},
	["woman_walking_facing_right_tone1"] = {
		names = {"woman_walking_facing_right_light_skin_tone"},
		codepoints = {128694, 127995, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["woman_walking_facing_right_tone2"] = {
		names = {"woman_walking_facing_right_medium_light_skin_tone"},
		codepoints = {128694, 127996, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["woman_walking_facing_right_tone3"] = {
		names = {"woman_walking_facing_right_medium_skin_tone"},
		codepoints = {128694, 127997, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["woman_walking_facing_right_tone4"] = {
		names = {"woman_walking_facing_right_medium_dark_skin_tone"},
		codepoints = {128694, 127998, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["woman_walking_facing_right_tone5"] = {
		names = {"woman_walking_facing_right_dark_skin_tone"},
		codepoints = {128694, 127999, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["man_walking_facing_right_tone1"] = {
		names = {"man_walking_facing_right_light_skin_tone"},
		codepoints = {128694, 127995, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["man_walking_facing_right_tone2"] = {
		names = {"man_walking_facing_right_medium_light_skin_tone"},
		codepoints = {128694, 127996, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["man_walking_facing_right_tone3"] = {
		names = {"man_walking_facing_right_medium_skin_tone"},
		codepoints = {128694, 127997, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["man_walking_facing_right_tone4"] = {
		names = {"man_walking_facing_right_medium_dark_skin_tone"},
		codepoints = {128694, 127998, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["man_walking_facing_right_tone5"] = {
		names = {"man_walking_facing_right_dark_skin_tone"},
		codepoints = {128694, 127999, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["person_with_probing_cane_tone1"] = {
		names = {"person_with_probing_cane_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 129455},
	},
	["person_with_probing_cane_tone2"] = {
		names = {"person_with_probing_cane_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 129455},
	},
	["person_with_probing_cane_tone3"] = {
		names = {"person_with_probing_cane_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 129455},
	},
	["person_with_probing_cane_tone4"] = {
		names = {"person_with_probing_cane_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 129455},
	},
	["person_with_probing_cane_tone5"] = {
		names = {"person_with_probing_cane_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 129455},
	},
	["woman_with_probing_cane_tone1"] = {
		names = {"woman_with_probing_cane_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 129455},
	},
	["woman_with_probing_cane_tone2"] = {
		names = {"woman_with_probing_cane_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 129455},
	},
	["woman_with_probing_cane_tone3"] = {
		names = {"woman_with_probing_cane_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 129455},
	},
	["woman_with_probing_cane_tone4"] = {
		names = {"woman_with_probing_cane_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 129455},
	},
	["woman_with_probing_cane_tone5"] = {
		names = {"woman_with_probing_cane_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 129455},
	},
	["man_with_probing_cane_tone1"] = {
		names = {"man_with_probing_cane_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 129455},
	},
	["man_with_probing_cane_tone2"] = {
		names = {"man_with_probing_cane_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 129455},
	},
	["man_with_probing_cane_tone3"] = {
		names = {"man_with_probing_cane_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 129455},
	},
	["man_with_probing_cane_tone4"] = {
		names = {"man_with_probing_cane_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 129455},
	},
	["man_with_probing_cane_tone5"] = {
		names = {"man_with_probing_cane_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 129455},
	},
	["person_with_white_cane_facing_right_tone1"] = {
		names = {"person_with_white_cane_facing_right_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 129455, 8205, 10145, 65039},
	},
	["person_with_white_cane_facing_right_tone2"] = {
		names = {"person_with_white_cane_facing_right_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 129455, 8205, 10145, 65039},
	},
	["person_with_white_cane_facing_right_tone3"] = {
		names = {"person_with_white_cane_facing_right_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 129455, 8205, 10145, 65039},
	},
	["person_with_white_cane_facing_right_tone4"] = {
		names = {"person_with_white_cane_facing_right_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 129455, 8205, 10145, 65039},
	},
	["person_with_white_cane_facing_right_tone5"] = {
		names = {"person_with_white_cane_facing_right_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 129455, 8205, 10145, 65039},
	},
	["woman_with_white_cane_facing_right_tone1"] = {
		names = {"woman_with_white_cane_facing_right_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 129455, 8205, 10145, 65039},
	},
	["woman_with_white_cane_facing_right_tone2"] = {
		names = {"woman_with_white_cane_facing_right_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 129455, 8205, 10145, 65039},
	},
	["woman_with_white_cane_facing_right_tone3"] = {
		names = {"woman_with_white_cane_facing_right_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 129455, 8205, 10145, 65039},
	},
	["woman_with_white_cane_facing_right_tone4"] = {
		names = {"woman_with_white_cane_facing_right_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 129455, 8205, 10145, 65039},
	},
	["woman_with_white_cane_facing_right_tone5"] = {
		names = {"woman_with_white_cane_facing_right_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 129455, 8205, 10145, 65039},
	},
	["man_with_white_cane_facing_right_tone1"] = {
		names = {"man_with_white_cane_facing_right_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 129455, 8205, 10145, 65039},
	},
	["man_with_white_cane_facing_right_tone2"] = {
		names = {"man_with_white_cane_facing_right_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 129455, 8205, 10145, 65039},
	},
	["man_with_white_cane_facing_right_tone3"] = {
		names = {"man_with_white_cane_facing_right_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 129455, 8205, 10145, 65039},
	},
	["man_with_white_cane_facing_right_tone4"] = {
		names = {"man_with_white_cane_facing_right_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 129455, 8205, 10145, 65039},
	},
	["man_with_white_cane_facing_right_tone5"] = {
		names = {"man_with_white_cane_facing_right_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 129455, 8205, 10145, 65039},
	},
	["person_kneeling_tone1"] = {
		names = {"person_kneeling_light_skin_tone"},
		codepoints = {129486, 127995},
	},
	["person_kneeling_tone2"] = {
		names = {"person_kneeling_medium_light_skin_tone"},
		codepoints = {129486, 127996},
	},
	["person_kneeling_tone3"] = {
		names = {"person_kneeling_medium_skin_tone"},
		codepoints = {129486, 127997},
	},
	["person_kneeling_tone4"] = {
		names = {"person_kneeling_medium_dark_skin_tone"},
		codepoints = {129486, 127998},
	},
	["person_kneeling_tone5"] = {
		names = {"person_kneeling_dark_skin_tone"},
		codepoints = {129486, 127999},
	},
	["woman_kneeling_tone1"] = {
		names = {"woman_kneeling_light_skin_tone"},
		codepoints = {129486, 127995, 8205, 9792, 65039},
	},
	["woman_kneeling_tone2"] = {
		names = {"woman_kneeling_medium_light_skin_tone"},
		codepoints = {129486, 127996, 8205, 9792, 65039},
	},
	["woman_kneeling_tone3"] = {
		names = {"woman_kneeling_medium_skin_tone"},
		codepoints = {129486, 127997, 8205, 9792, 65039},
	},
	["woman_kneeling_tone4"] = {
		names = {"woman_kneeling_medium_dark_skin_tone"},
		codepoints = {129486, 127998, 8205, 9792, 65039},
	},
	["woman_kneeling_tone5"] = {
		names = {"woman_kneeling_dark_skin_tone"},
		codepoints = {129486, 127999, 8205, 9792, 65039},
	},
	["man_kneeling_tone1"] = {
		names = {"man_kneeling_light_skin_tone"},
		codepoints = {129486, 127995, 8205, 9794, 65039},
	},
	["man_kneeling_tone2"] = {
		names = {"man_kneeling_medium_light_skin_tone"},
		codepoints = {129486, 127996, 8205, 9794, 65039},
	},
	["man_kneeling_tone3"] = {
		names = {"man_kneeling_medium_skin_tone"},
		codepoints = {129486, 127997, 8205, 9794, 65039},
	},
	["man_kneeling_tone4"] = {
		names = {"man_kneeling_medium_dark_skin_tone"},
		codepoints = {129486, 127998, 8205, 9794, 65039},
	},
	["man_kneeling_tone5"] = {
		names = {"man_kneeling_dark_skin_tone"},
		codepoints = {129486, 127999, 8205, 9794, 65039},
	},
	["person_kneeling_facing_right_tone1"] = {
		names = {"person_kneeling_facing_right_light_skin_tone"},
		codepoints = {129486, 127995, 8205, 10145, 65039},
	},
	["person_kneeling_facing_right_tone2"] = {
		names = {"person_kneeling_facing_right_medium_light_skin_tone"},
		codepoints = {129486, 127996, 8205, 10145, 65039},
	},
	["person_kneeling_facing_right_tone3"] = {
		names = {"person_kneeling_facing_right_medium_skin_tone"},
		codepoints = {129486, 127997, 8205, 10145, 65039},
	},
	["person_kneeling_facing_right_tone4"] = {
		names = {"person_kneeling_facing_right_medium_dark_skin_tone"},
		codepoints = {129486, 127998, 8205, 10145, 65039},
	},
	["person_kneeling_facing_right_tone5"] = {
		names = {"person_kneeling_facing_right_dark_skin_tone"},
		codepoints = {129486, 127999, 8205, 10145, 65039},
	},
	["woman_kneeling_facing_right_tone1"] = {
		names = {"woman_kneeling_facing_right_light_skin_tone"},
		codepoints = {129486, 127995, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["woman_kneeling_facing_right_tone2"] = {
		names = {"woman_kneeling_facing_right_medium_light_skin_tone"},
		codepoints = {129486, 127996, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["woman_kneeling_facing_right_tone3"] = {
		names = {"woman_kneeling_facing_right_medium_skin_tone"},
		codepoints = {129486, 127997, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["woman_kneeling_facing_right_tone4"] = {
		names = {"woman_kneeling_facing_right_medium_dark_skin_tone"},
		codepoints = {129486, 127998, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["woman_kneeling_facing_right_tone5"] = {
		names = {"woman_kneeling_facing_right_dark_skin_tone"},
		codepoints = {129486, 127999, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["man_kneeling_facing_right_tone1"] = {
		names = {"man_kneeling_facing_right_light_skin_tone"},
		codepoints = {129486, 127995, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["man_kneeling_facing_right_tone2"] = {
		names = {"man_kneeling_facing_right_medium_light_skin_tone"},
		codepoints = {129486, 127996, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["man_kneeling_facing_right_tone3"] = {
		names = {"man_kneeling_facing_right_medium_skin_tone"},
		codepoints = {129486, 127997, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["man_kneeling_facing_right_tone4"] = {
		names = {"man_kneeling_facing_right_medium_dark_skin_tone"},
		codepoints = {129486, 127998, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["man_kneeling_facing_right_tone5"] = {
		names = {"man_kneeling_facing_right_dark_skin_tone"},
		codepoints = {129486, 127999, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["person_running_tone1"] = {
		names = {"runner_tone1"},
		codepoints = {127939, 127995},
	},
	["person_running_tone2"] = {
		names = {"runner_tone2"},
		codepoints = {127939, 127996},
	},
	["person_running_tone3"] = {
		names = {"runner_tone3"},
		codepoints = {127939, 127997},
	},
	["person_running_tone4"] = {
		names = {"runner_tone4"},
		codepoints = {127939, 127998},
	},
	["person_running_tone5"] = {
		names = {"runner_tone5"},
		codepoints = {127939, 127999},
	},
	["woman_running_tone1"] = {
		names = {"woman_running_light_skin_tone"},
		codepoints = {127939, 127995, 8205, 9792, 65039},
	},
	["woman_running_tone2"] = {
		names = {"woman_running_medium_light_skin_tone"},
		codepoints = {127939, 127996, 8205, 9792, 65039},
	},
	["woman_running_tone3"] = {
		names = {"woman_running_medium_skin_tone"},
		codepoints = {127939, 127997, 8205, 9792, 65039},
	},
	["woman_running_tone4"] = {
		names = {"woman_running_medium_dark_skin_tone"},
		codepoints = {127939, 127998, 8205, 9792, 65039},
	},
	["woman_running_tone5"] = {
		names = {"woman_running_dark_skin_tone"},
		codepoints = {127939, 127999, 8205, 9792, 65039},
	},
	["man_running_tone1"] = {
		names = {"man_running_light_skin_tone"},
		codepoints = {127939, 127995, 8205, 9794, 65039},
	},
	["man_running_tone2"] = {
		names = {"man_running_medium_light_skin_tone"},
		codepoints = {127939, 127996, 8205, 9794, 65039},
	},
	["man_running_tone3"] = {
		names = {"man_running_medium_skin_tone"},
		codepoints = {127939, 127997, 8205, 9794, 65039},
	},
	["man_running_tone4"] = {
		names = {"man_running_medium_dark_skin_tone"},
		codepoints = {127939, 127998, 8205, 9794, 65039},
	},
	["man_running_tone5"] = {
		names = {"man_running_dark_skin_tone"},
		codepoints = {127939, 127999, 8205, 9794, 65039},
	},
	["person_running_facing_right_tone1"] = {
		names = {"person_running_facing_right_light_skin_tone"},
		codepoints = {127939, 127995, 8205, 10145, 65039},
	},
	["person_running_facing_right_tone2"] = {
		names = {"person_running_facing_right_medium_light_skin_tone"},
		codepoints = {127939, 127996, 8205, 10145, 65039},
	},
	["person_running_facing_right_tone3"] = {
		names = {"person_running_facing_right_medium_skin_tone"},
		codepoints = {127939, 127997, 8205, 10145, 65039},
	},
	["person_running_facing_right_tone4"] = {
		names = {"person_running_facing_right_medium_dark_skin_tone"},
		codepoints = {127939, 127998, 8205, 10145, 65039},
	},
	["person_running_facing_right_tone5"] = {
		names = {"person_running_facing_right_dark_skin_tone"},
		codepoints = {127939, 127999, 8205, 10145, 65039},
	},
	["woman_running_facing_right_tone1"] = {
		names = {"woman_running_facing_right_light_skin_tone"},
		codepoints = {127939, 127995, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["woman_running_facing_right_tone2"] = {
		names = {"woman_running_facing_right_medium_light_skin_tone"},
		codepoints = {127939, 127996, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["woman_running_facing_right_tone3"] = {
		names = {"woman_running_facing_right_medium_skin_tone"},
		codepoints = {127939, 127997, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["woman_running_facing_right_tone4"] = {
		names = {"woman_running_facing_right_medium_dark_skin_tone"},
		codepoints = {127939, 127998, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["woman_running_facing_right_tone5"] = {
		names = {"woman_running_facing_right_dark_skin_tone"},
		codepoints = {127939, 127999, 8205, 9792, 65039, 8205, 10145, 65039},
	},
	["man_running_facing_right_tone1"] = {
		names = {"man_running_facing_right_light_skin_tone"},
		codepoints = {127939, 127995, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["man_running_facing_right_tone2"] = {
		names = {"man_running_facing_right_medium_light_skin_tone"},
		codepoints = {127939, 127996, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["man_running_facing_right_tone3"] = {
		names = {"man_running_facing_right_medium_skin_tone"},
		codepoints = {127939, 127997, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["man_running_facing_right_tone4"] = {
		names = {"man_running_facing_right_medium_dark_skin_tone"},
		codepoints = {127939, 127998, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["man_running_facing_right_tone5"] = {
		names = {"man_running_facing_right_dark_skin_tone"},
		codepoints = {127939, 127999, 8205, 9794, 65039, 8205, 10145, 65039},
	},
	["person_standing_tone1"] = {
		names = {"person_standing_light_skin_tone"},
		codepoints = {129485, 127995},
	},
	["person_standing_tone2"] = {
		names = {"person_standing_medium_light_skin_tone"},
		codepoints = {129485, 127996},
	},
	["person_standing_tone3"] = {
		names = {"person_standing_medium_skin_tone"},
		codepoints = {129485, 127997},
	},
	["person_standing_tone4"] = {
		names = {"person_standing_medium_dark_skin_tone"},
		codepoints = {129485, 127998},
	},
	["person_standing_tone5"] = {
		names = {"person_standing_dark_skin_tone"},
		codepoints = {129485, 127999},
	},
	["woman_standing_tone1"] = {
		names = {"woman_standing_light_skin_tone"},
		codepoints = {129485, 127995, 8205, 9792, 65039},
	},
	["woman_standing_tone2"] = {
		names = {"woman_standing_medium_light_skin_tone"},
		codepoints = {129485, 127996, 8205, 9792, 65039},
	},
	["woman_standing_tone3"] = {
		names = {"woman_standing_medium_skin_tone"},
		codepoints = {129485, 127997, 8205, 9792, 65039},
	},
	["woman_standing_tone4"] = {
		names = {"woman_standing_medium_dark_skin_tone"},
		codepoints = {129485, 127998, 8205, 9792, 65039},
	},
	["woman_standing_tone5"] = {
		names = {"woman_standing_dark_skin_tone"},
		codepoints = {129485, 127999, 8205, 9792, 65039},
	},
	["man_standing_tone1"] = {
		names = {"man_standing_light_skin_tone"},
		codepoints = {129485, 127995, 8205, 9794, 65039},
	},
	["man_standing_tone2"] = {
		names = {"man_standing_medium_light_skin_tone"},
		codepoints = {129485, 127996, 8205, 9794, 65039},
	},
	["man_standing_tone3"] = {
		names = {"man_standing_medium_skin_tone"},
		codepoints = {129485, 127997, 8205, 9794, 65039},
	},
	["man_standing_tone4"] = {
		names = {"man_standing_medium_dark_skin_tone"},
		codepoints = {129485, 127998, 8205, 9794, 65039},
	},
	["man_standing_tone5"] = {
		names = {"man_standing_dark_skin_tone"},
		codepoints = {129485, 127999, 8205, 9794, 65039},
	},
	["people_holding_hands_tone1"] = {
		names = {"people_holding_hands_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 129309, 8205, 129489, 127995},
	},
	["people_holding_hands_tone1_tone2"] = {
		names = {"people_holding_hands_light_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 129309, 8205, 129489, 127996},
	},
	["people_holding_hands_tone1_tone3"] = {
		names = {"people_holding_hands_light_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127995, 8205, 129309, 8205, 129489, 127997},
	},
	["people_holding_hands_tone1_tone4"] = {
		names = {"people_holding_hands_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127995, 8205, 129309, 8205, 129489, 127998},
	},
	["people_holding_hands_tone1_tone5"] = {
		names = {"people_holding_hands_light_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127995, 8205, 129309, 8205, 129489, 127999},
	},
	["people_holding_hands_tone2_tone1"] = {
		names = {"people_holding_hands_medium_light_skin_tone_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 129309, 8205, 129489, 127995},
	},
	["people_holding_hands_tone2"] = {
		names = {"people_holding_hands_medium_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 129309, 8205, 129489, 127996},
	},
	["people_holding_hands_tone2_tone3"] = {
		names = {"people_holding_hands_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127996, 8205, 129309, 8205, 129489, 127997},
	},
	["people_holding_hands_tone2_tone4"] = {
		names = {"people_holding_hands_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127996, 8205, 129309, 8205, 129489, 127998},
	},
	["people_holding_hands_tone2_tone5"] = {
		names = {"people_holding_hands_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127996, 8205, 129309, 8205, 129489, 127999},
	},
	["people_holding_hands_tone3_tone1"] = {
		names = {"people_holding_hands_medium_skin_tone_light_skin_tone"},
		codepoints = {129489, 127997, 8205, 129309, 8205, 129489, 127995},
	},
	["people_holding_hands_tone3_tone2"] = {
		names = {"people_holding_hands_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127997, 8205, 129309, 8205, 129489, 127996},
	},
	["people_holding_hands_tone3"] = {
		names = {"people_holding_hands_medium_skin_tone"},
		codepoints = {129489, 127997, 8205, 129309, 8205, 129489, 127997},
	},
	["people_holding_hands_tone3_tone4"] = {
		names = {"people_holding_hands_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127997, 8205, 129309, 8205, 129489, 127998},
	},
	["people_holding_hands_tone3_tone5"] = {
		names = {"people_holding_hands_medium_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127997, 8205, 129309, 8205, 129489, 127999},
	},
	["people_holding_hands_tone4_tone1"] = {
		names = {"people_holding_hands_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {129489, 127998, 8205, 129309, 8205, 129489, 127995},
	},
	["people_holding_hands_tone4_tone2"] = {
		names = {"people_holding_hands_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127998, 8205, 129309, 8205, 129489, 127996},
	},
	["people_holding_hands_tone4_tone3"] = {
		names = {"people_holding_hands_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127998, 8205, 129309, 8205, 129489, 127997},
	},
	["people_holding_hands_tone4"] = {
		names = {"people_holding_hands_medium_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 129309, 8205, 129489, 127998},
	},
	["people_holding_hands_tone4_tone5"] = {
		names = {"people_holding_hands_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 129309, 8205, 129489, 127999},
	},
	["people_holding_hands_tone5_tone1"] = {
		names = {"people_holding_hands_dark_skin_tone_light_skin_tone"},
		codepoints = {129489, 127999, 8205, 129309, 8205, 129489, 127995},
	},
	["people_holding_hands_tone5_tone2"] = {
		names = {"people_holding_hands_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127999, 8205, 129309, 8205, 129489, 127996},
	},
	["people_holding_hands_tone5_tone3"] = {
		names = {"people_holding_hands_dark_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127999, 8205, 129309, 8205, 129489, 127997},
	},
	["people_holding_hands_tone5_tone4"] = {
		names = {"people_holding_hands_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 129309, 8205, 129489, 127998},
	},
	["people_holding_hands_tone5"] = {
		names = {"people_holding_hands_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 129309, 8205, 129489, 127999},
	},
	["woman_and_man_holding_hands_tone1"] = {
		names = {"woman_and_man_holding_hands_light_skin_tone"},
		codepoints = {128107, 127995},
	},
	["woman_and_man_holding_hands_tone1_tone2"] = {
		names = {"woman_and_man_holding_hands_light_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 129309, 8205, 128104, 127996},
	},
	["woman_and_man_holding_hands_tone1_tone3"] = {
		names = {"woman_and_man_holding_hands_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127995, 8205, 129309, 8205, 128104, 127997},
	},
	["woman_and_man_holding_hands_tone1_tone4"] = {
		names = {"woman_and_man_holding_hands_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 129309, 8205, 128104, 127998},
	},
	["woman_and_man_holding_hands_tone1_tone5"] = {
		names = {"woman_and_man_holding_hands_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 129309, 8205, 128104, 127999},
	},
	["woman_and_man_holding_hands_tone2_tone1"] = {
		names = {"woman_and_man_holding_hands_medium_light_skin_tone_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 129309, 8205, 128104, 127995},
	},
	["woman_and_man_holding_hands_tone2"] = {
		names = {"woman_and_man_holding_hands_medium_light_skin_tone"},
		codepoints = {128107, 127996},
	},
	["woman_and_man_holding_hands_tone2_tone3"] = {
		names = {"woman_and_man_holding_hands_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127996, 8205, 129309, 8205, 128104, 127997},
	},
	["woman_and_man_holding_hands_tone2_tone4"] = {
		names = {"woman_and_man_holding_hands_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 129309, 8205, 128104, 127998},
	},
	["woman_and_man_holding_hands_tone2_tone5"] = {
		names = {"woman_and_man_holding_hands_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 129309, 8205, 128104, 127999},
	},
	["woman_and_man_holding_hands_tone3_tone1"] = {
		names = {"woman_and_man_holding_hands_medium_skin_tone_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 129309, 8205, 128104, 127995},
	},
	["woman_and_man_holding_hands_tone3_tone2"] = {
		names = {"woman_and_man_holding_hands_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 129309, 8205, 128104, 127996},
	},
	["woman_and_man_holding_hands_tone3"] = {
		names = {"woman_and_man_holding_hands_medium_skin_tone"},
		codepoints = {128107, 127997},
	},
	["woman_and_man_holding_hands_tone3_tone4"] = {
		names = {"woman_and_man_holding_hands_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 129309, 8205, 128104, 127998},
	},
	["woman_and_man_holding_hands_tone3_tone5"] = {
		names = {"woman_and_man_holding_hands_medium_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 129309, 8205, 128104, 127999},
	},
	["woman_and_man_holding_hands_tone4_tone1"] = {
		names = {"woman_and_man_holding_hands_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 129309, 8205, 128104, 127995},
	},
	["woman_and_man_holding_hands_tone4_tone2"] = {
		names = {"woman_and_man_holding_hands_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 129309, 8205, 128104, 127996},
	},
	["woman_and_man_holding_hands_tone4_tone3"] = {
		names = {"woman_and_man_holding_hands_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127998, 8205, 129309, 8205, 128104, 127997},
	},
	["woman_and_man_holding_hands_tone4"] = {
		names = {"woman_and_man_holding_hands_medium_dark_skin_tone"},
		codepoints = {128107, 127998},
	},
	["woman_and_man_holding_hands_tone4_tone5"] = {
		names = {"woman_and_man_holding_hands_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 129309, 8205, 128104, 127999},
	},
	["woman_and_man_holding_hands_tone5_tone1"] = {
		names = {"woman_and_man_holding_hands_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 129309, 8205, 128104, 127995},
	},
	["woman_and_man_holding_hands_tone5_tone2"] = {
		names = {"woman_and_man_holding_hands_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 129309, 8205, 128104, 127996},
	},
	["woman_and_man_holding_hands_tone5_tone3"] = {
		names = {"woman_and_man_holding_hands_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127999, 8205, 129309, 8205, 128104, 127997},
	},
	["woman_and_man_holding_hands_tone5_tone4"] = {
		names = {"woman_and_man_holding_hands_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 129309, 8205, 128104, 127998},
	},
	["woman_and_man_holding_hands_tone5"] = {
		names = {"woman_and_man_holding_hands_dark_skin_tone"},
		codepoints = {128107, 127999},
	},
	["women_holding_hands_tone1"] = {
		names = {"women_holding_hands_light_skin_tone"},
		codepoints = {128109, 127995},
	},
	["women_holding_hands_tone1_tone2"] = {
		names = {"women_holding_hands_light_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 129309, 8205, 128105, 127996},
	},
	["women_holding_hands_tone1_tone3"] = {
		names = {"women_holding_hands_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127995, 8205, 129309, 8205, 128105, 127997},
	},
	["women_holding_hands_tone1_tone4"] = {
		names = {"women_holding_hands_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 129309, 8205, 128105, 127998},
	},
	["women_holding_hands_tone1_tone5"] = {
		names = {"women_holding_hands_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 129309, 8205, 128105, 127999},
	},
	["women_holding_hands_tone2_tone1"] = {
		names = {"women_holding_hands_medium_light_skin_tone_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 129309, 8205, 128105, 127995},
	},
	["women_holding_hands_tone2"] = {
		names = {"women_holding_hands_medium_light_skin_tone"},
		codepoints = {128109, 127996},
	},
	["women_holding_hands_tone2_tone3"] = {
		names = {"women_holding_hands_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127996, 8205, 129309, 8205, 128105, 127997},
	},
	["women_holding_hands_tone2_tone4"] = {
		names = {"women_holding_hands_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 129309, 8205, 128105, 127998},
	},
	["women_holding_hands_tone2_tone5"] = {
		names = {"women_holding_hands_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 129309, 8205, 128105, 127999},
	},
	["women_holding_hands_tone3_tone1"] = {
		names = {"women_holding_hands_medium_skin_tone_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 129309, 8205, 128105, 127995},
	},
	["women_holding_hands_tone3_tone2"] = {
		names = {"women_holding_hands_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 129309, 8205, 128105, 127996},
	},
	["women_holding_hands_tone3"] = {
		names = {"women_holding_hands_medium_skin_tone"},
		codepoints = {128109, 127997},
	},
	["women_holding_hands_tone3_tone4"] = {
		names = {"women_holding_hands_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 129309, 8205, 128105, 127998},
	},
	["women_holding_hands_tone3_tone5"] = {
		names = {"women_holding_hands_medium_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 129309, 8205, 128105, 127999},
	},
	["women_holding_hands_tone4_tone1"] = {
		names = {"women_holding_hands_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 129309, 8205, 128105, 127995},
	},
	["women_holding_hands_tone4_tone2"] = {
		names = {"women_holding_hands_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 129309, 8205, 128105, 127996},
	},
	["women_holding_hands_tone4_tone3"] = {
		names = {"women_holding_hands_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127998, 8205, 129309, 8205, 128105, 127997},
	},
	["women_holding_hands_tone4"] = {
		names = {"women_holding_hands_medium_dark_skin_tone"},
		codepoints = {128109, 127998},
	},
	["women_holding_hands_tone4_tone5"] = {
		names = {"women_holding_hands_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 129309, 8205, 128105, 127999},
	},
	["women_holding_hands_tone5_tone1"] = {
		names = {"women_holding_hands_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 129309, 8205, 128105, 127995},
	},
	["women_holding_hands_tone5_tone2"] = {
		names = {"women_holding_hands_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 129309, 8205, 128105, 127996},
	},
	["women_holding_hands_tone5_tone3"] = {
		names = {"women_holding_hands_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127999, 8205, 129309, 8205, 128105, 127997},
	},
	["women_holding_hands_tone5_tone4"] = {
		names = {"women_holding_hands_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 129309, 8205, 128105, 127998},
	},
	["women_holding_hands_tone5"] = {
		names = {"women_holding_hands_dark_skin_tone"},
		codepoints = {128109, 127999},
	},
	["men_holding_hands_tone1"] = {
		names = {"men_holding_hands_light_skin_tone"},
		codepoints = {128108, 127995},
	},
	["men_holding_hands_tone1_tone2"] = {
		names = {"men_holding_hands_light_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 129309, 8205, 128104, 127996},
	},
	["men_holding_hands_tone1_tone3"] = {
		names = {"men_holding_hands_light_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127995, 8205, 129309, 8205, 128104, 127997},
	},
	["men_holding_hands_tone1_tone4"] = {
		names = {"men_holding_hands_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127995, 8205, 129309, 8205, 128104, 127998},
	},
	["men_holding_hands_tone1_tone5"] = {
		names = {"men_holding_hands_light_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127995, 8205, 129309, 8205, 128104, 127999},
	},
	["men_holding_hands_tone2_tone1"] = {
		names = {"men_holding_hands_medium_light_skin_tone_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 129309, 8205, 128104, 127995},
	},
	["men_holding_hands_tone2"] = {
		names = {"men_holding_hands_medium_light_skin_tone"},
		codepoints = {128108, 127996},
	},
	["men_holding_hands_tone2_tone3"] = {
		names = {"men_holding_hands_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127996, 8205, 129309, 8205, 128104, 127997},
	},
	["men_holding_hands_tone2_tone4"] = {
		names = {"men_holding_hands_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127996, 8205, 129309, 8205, 128104, 127998},
	},
	["men_holding_hands_tone2_tone5"] = {
		names = {"men_holding_hands_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127996, 8205, 129309, 8205, 128104, 127999},
	},
	["men_holding_hands_tone3_tone1"] = {
		names = {"men_holding_hands_medium_skin_tone_light_skin_tone"},
		codepoints = {128104, 127997, 8205, 129309, 8205, 128104, 127995},
	},
	["men_holding_hands_tone3_tone2"] = {
		names = {"men_holding_hands_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127997, 8205, 129309, 8205, 128104, 127996},
	},
	["men_holding_hands_tone3"] = {
		names = {"men_holding_hands_medium_skin_tone"},
		codepoints = {128108, 127997},
	},
	["men_holding_hands_tone3_tone4"] = {
		names = {"men_holding_hands_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127997, 8205, 129309, 8205, 128104, 127998},
	},
	["men_holding_hands_tone3_tone5"] = {
		names = {"men_holding_hands_medium_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127997, 8205, 129309, 8205, 128104, 127999},
	},
	["men_holding_hands_tone4_tone1"] = {
		names = {"men_holding_hands_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {128104, 127998, 8205, 129309, 8205, 128104, 127995},
	},
	["men_holding_hands_tone4_tone2"] = {
		names = {"men_holding_hands_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127998, 8205, 129309, 8205, 128104, 127996},
	},
	["men_holding_hands_tone4_tone3"] = {
		names = {"men_holding_hands_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127998, 8205, 129309, 8205, 128104, 127997},
	},
	["men_holding_hands_tone4"] = {
		names = {"men_holding_hands_medium_dark_skin_tone"},
		codepoints = {128108, 127998},
	},
	["men_holding_hands_tone4_tone5"] = {
		names = {"men_holding_hands_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 129309, 8205, 128104, 127999},
	},
	["men_holding_hands_tone5_tone1"] = {
		names = {"men_holding_hands_dark_skin_tone_light_skin_tone"},
		codepoints = {128104, 127999, 8205, 129309, 8205, 128104, 127995},
	},
	["men_holding_hands_tone5_tone2"] = {
		names = {"men_holding_hands_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127999, 8205, 129309, 8205, 128104, 127996},
	},
	["men_holding_hands_tone5_tone3"] = {
		names = {"men_holding_hands_dark_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127999, 8205, 129309, 8205, 128104, 127997},
	},
	["men_holding_hands_tone5_tone4"] = {
		names = {"men_holding_hands_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 129309, 8205, 128104, 127998},
	},
	["men_holding_hands_tone5"] = {
		names = {"men_holding_hands_dark_skin_tone"},
		codepoints = {128108, 127999},
	},
	["couple_with_heart_tone1"] = {
		names = {"couple_with_heart_light_skin_tone"},
		codepoints = {128145, 127995},
	},
	["couple_with_heart_person_person_tone1_tone2"] = {
		names = {"couple_with_heart_person_person_light_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 10084, 65039, 8205, 129489, 127996},
	},
	["couple_with_heart_person_person_tone1_tone3"] = {
		names = {"couple_with_heart_person_person_light_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127995, 8205, 10084, 65039, 8205, 129489, 127997},
	},
	["couple_with_heart_person_person_tone1_tone4"] = {
		names = {"couple_with_heart_person_person_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127995, 8205, 10084, 65039, 8205, 129489, 127998},
	},
	["couple_with_heart_person_person_tone1_tone5"] = {
		names = {"couple_with_heart_person_person_light_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127995, 8205, 10084, 65039, 8205, 129489, 127999},
	},
	["couple_with_heart_person_person_tone2_tone1"] = {
		names = {"couple_with_heart_person_person_medium_light_skin_tone_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 10084, 65039, 8205, 129489, 127995},
	},
	["couple_with_heart_tone2"] = {
		names = {"couple_with_heart_medium_light_skin_tone"},
		codepoints = {128145, 127996},
	},
	["couple_with_heart_person_person_tone2_tone3"] = {
		names = {"couple_with_heart_person_person_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127996, 8205, 10084, 65039, 8205, 129489, 127997},
	},
	["couple_with_heart_person_person_tone2_tone4"] = {
		names = {"couple_with_heart_person_person_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127996, 8205, 10084, 65039, 8205, 129489, 127998},
	},
	["couple_with_heart_person_person_tone2_tone5"] = {
		names = {"couple_with_heart_person_person_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127996, 8205, 10084, 65039, 8205, 129489, 127999},
	},
	["couple_with_heart_person_person_tone3_tone1"] = {
		names = {"couple_with_heart_person_person_medium_skin_tone_light_skin_tone"},
		codepoints = {129489, 127997, 8205, 10084, 65039, 8205, 129489, 127995},
	},
	["couple_with_heart_person_person_tone3_tone2"] = {
		names = {"couple_with_heart_person_person_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127997, 8205, 10084, 65039, 8205, 129489, 127996},
	},
	["couple_with_heart_tone3"] = {
		names = {"couple_with_heart_medium_skin_tone"},
		codepoints = {128145, 127997},
	},
	["couple_with_heart_person_person_tone3_tone4"] = {
		names = {"couple_with_heart_person_person_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127997, 8205, 10084, 65039, 8205, 129489, 127998},
	},
	["couple_with_heart_person_person_tone3_tone5"] = {
		names = {"couple_with_heart_person_person_medium_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127997, 8205, 10084, 65039, 8205, 129489, 127999},
	},
	["couple_with_heart_person_person_tone4_tone1"] = {
		names = {"couple_with_heart_person_person_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {129489, 127998, 8205, 10084, 65039, 8205, 129489, 127995},
	},
	["couple_with_heart_person_person_tone4_tone2"] = {
		names = {"couple_with_heart_person_person_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127998, 8205, 10084, 65039, 8205, 129489, 127996},
	},
	["couple_with_heart_person_person_tone4_tone3"] = {
		names = {"couple_with_heart_person_person_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127998, 8205, 10084, 65039, 8205, 129489, 127997},
	},
	["couple_with_heart_tone4"] = {
		names = {"couple_with_heart_medium_dark_skin_tone"},
		codepoints = {128145, 127998},
	},
	["couple_with_heart_person_person_tone4_tone5"] = {
		names = {"couple_with_heart_person_person_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 10084, 65039, 8205, 129489, 127999},
	},
	["couple_with_heart_person_person_tone5_tone1"] = {
		names = {"couple_with_heart_person_person_dark_skin_tone_light_skin_tone"},
		codepoints = {129489, 127999, 8205, 10084, 65039, 8205, 129489, 127995},
	},
	["couple_with_heart_person_person_tone5_tone2"] = {
		names = {"couple_with_heart_person_person_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127999, 8205, 10084, 65039, 8205, 129489, 127996},
	},
	["couple_with_heart_person_person_tone5_tone3"] = {
		names = {"couple_with_heart_person_person_dark_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127999, 8205, 10084, 65039, 8205, 129489, 127997},
	},
	["couple_with_heart_person_person_tone5_tone4"] = {
		names = {"couple_with_heart_person_person_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 10084, 65039, 8205, 129489, 127998},
	},
	["couple_with_heart_tone5"] = {
		names = {"couple_with_heart_dark_skin_tone"},
		codepoints = {128145, 127999},
	},
	["couple_with_heart_woman_man_tone1"] = {
		names = {"couple_with_heart_woman_man_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128104, 127995},
	},
	["couple_with_heart_woman_man_tone1_tone2"] = {
		names = {"couple_with_heart_woman_man_light_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128104, 127996},
	},
	["couple_with_heart_woman_man_tone1_tone3"] = {
		names = {"couple_with_heart_woman_man_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128104, 127997},
	},
	["couple_with_heart_woman_man_tone1_tone4"] = {
		names = {"couple_with_heart_woman_man_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128104, 127998},
	},
	["couple_with_heart_woman_man_tone1_tone5"] = {
		names = {"couple_with_heart_woman_man_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128104, 127999},
	},
	["couple_with_heart_woman_man_tone2_tone1"] = {
		names = {"couple_with_heart_woman_man_medium_light_skin_tone_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128104, 127995},
	},
	["couple_with_heart_woman_man_tone2"] = {
		names = {"couple_with_heart_woman_man_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128104, 127996},
	},
	["couple_with_heart_woman_man_tone2_tone3"] = {
		names = {"couple_with_heart_woman_man_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128104, 127997},
	},
	["couple_with_heart_woman_man_tone2_tone4"] = {
		names = {"couple_with_heart_woman_man_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128104, 127998},
	},
	["couple_with_heart_woman_man_tone2_tone5"] = {
		names = {"couple_with_heart_woman_man_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128104, 127999},
	},
	["couple_with_heart_woman_man_tone3_tone1"] = {
		names = {"couple_with_heart_woman_man_medium_skin_tone_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128104, 127995},
	},
	["couple_with_heart_woman_man_tone3_tone2"] = {
		names = {"couple_with_heart_woman_man_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128104, 127996},
	},
	["couple_with_heart_woman_man_tone3"] = {
		names = {"couple_with_heart_woman_man_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128104, 127997},
	},
	["couple_with_heart_woman_man_tone3_tone4"] = {
		names = {"couple_with_heart_woman_man_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128104, 127998},
	},
	["couple_with_heart_woman_man_tone3_tone5"] = {
		names = {"couple_with_heart_woman_man_medium_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128104, 127999},
	},
	["couple_with_heart_woman_man_tone4_tone1"] = {
		names = {"couple_with_heart_woman_man_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128104, 127995},
	},
	["couple_with_heart_woman_man_tone4_tone2"] = {
		names = {"couple_with_heart_woman_man_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128104, 127996},
	},
	["couple_with_heart_woman_man_tone4_tone3"] = {
		names = {"couple_with_heart_woman_man_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128104, 127997},
	},
	["couple_with_heart_woman_man_tone4"] = {
		names = {"couple_with_heart_woman_man_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128104, 127998},
	},
	["couple_with_heart_woman_man_tone4_tone5"] = {
		names = {"couple_with_heart_woman_man_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128104, 127999},
	},
	["couple_with_heart_woman_man_tone5_tone1"] = {
		names = {"couple_with_heart_woman_man_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128104, 127995},
	},
	["couple_with_heart_woman_man_tone5_tone2"] = {
		names = {"couple_with_heart_woman_man_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128104, 127996},
	},
	["couple_with_heart_woman_man_tone5_tone3"] = {
		names = {"couple_with_heart_woman_man_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128104, 127997},
	},
	["couple_with_heart_woman_man_tone5_tone4"] = {
		names = {"couple_with_heart_woman_man_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128104, 127998},
	},
	["couple_with_heart_woman_man_tone5"] = {
		names = {"couple_with_heart_woman_man_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128104, 127999},
	},
	["couple_with_heart_woman_woman_tone1"] = {
		names = {"couple_with_heart_woman_woman_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128105, 127995},
	},
	["couple_with_heart_woman_woman_tone1_tone2"] = {
		names = {"couple_with_heart_woman_woman_light_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128105, 127996},
	},
	["couple_with_heart_woman_woman_tone1_tone3"] = {
		names = {"couple_with_heart_woman_woman_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128105, 127997},
	},
	["couple_with_heart_woman_woman_tone1_tone4"] = {
		names = {"couple_with_heart_woman_woman_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128105, 127998},
	},
	["couple_with_heart_woman_woman_tone1_tone5"] = {
		names = {"couple_with_heart_woman_woman_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128105, 127999},
	},
	["couple_with_heart_woman_woman_tone2_tone1"] = {
		names = {"couple_with_heart_woman_woman_medium_light_skin_tone_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128105, 127995},
	},
	["couple_with_heart_woman_woman_tone2"] = {
		names = {"couple_with_heart_woman_woman_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128105, 127996},
	},
	["couple_with_heart_woman_woman_tone2_tone3"] = {
		names = {"couple_with_heart_woman_woman_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128105, 127997},
	},
	["couple_with_heart_woman_woman_tone2_tone4"] = {
		names = {"couple_with_heart_woman_woman_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128105, 127998},
	},
	["couple_with_heart_woman_woman_tone2_tone5"] = {
		names = {"couple_with_heart_woman_woman_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128105, 127999},
	},
	["couple_with_heart_woman_woman_tone3_tone1"] = {
		names = {"couple_with_heart_woman_woman_medium_skin_tone_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128105, 127995},
	},
	["couple_with_heart_woman_woman_tone3_tone2"] = {
		names = {"couple_with_heart_woman_woman_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128105, 127996},
	},
	["couple_with_heart_woman_woman_tone3"] = {
		names = {"couple_with_heart_woman_woman_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128105, 127997},
	},
	["couple_with_heart_woman_woman_tone3_tone4"] = {
		names = {"couple_with_heart_woman_woman_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128105, 127998},
	},
	["couple_with_heart_woman_woman_tone3_tone5"] = {
		names = {"couple_with_heart_woman_woman_medium_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128105, 127999},
	},
	["couple_with_heart_woman_woman_tone4_tone1"] = {
		names = {"couple_with_heart_woman_woman_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128105, 127995},
	},
	["couple_with_heart_woman_woman_tone4_tone2"] = {
		names = {"couple_with_heart_woman_woman_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128105, 127996},
	},
	["couple_with_heart_woman_woman_tone4_tone3"] = {
		names = {"couple_with_heart_woman_woman_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128105, 127997},
	},
	["couple_with_heart_woman_woman_tone4"] = {
		names = {"couple_with_heart_woman_woman_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128105, 127998},
	},
	["couple_with_heart_woman_woman_tone4_tone5"] = {
		names = {"couple_with_heart_woman_woman_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128105, 127999},
	},
	["couple_with_heart_woman_woman_tone5_tone1"] = {
		names = {"couple_with_heart_woman_woman_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128105, 127995},
	},
	["couple_with_heart_woman_woman_tone5_tone2"] = {
		names = {"couple_with_heart_woman_woman_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128105, 127996},
	},
	["couple_with_heart_woman_woman_tone5_tone3"] = {
		names = {"couple_with_heart_woman_woman_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128105, 127997},
	},
	["couple_with_heart_woman_woman_tone5_tone4"] = {
		names = {"couple_with_heart_woman_woman_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128105, 127998},
	},
	["couple_with_heart_woman_woman_tone5"] = {
		names = {"couple_with_heart_woman_woman_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128105, 127999},
	},
	["couple_with_heart_man_man_tone1"] = {
		names = {"couple_with_heart_man_man_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 10084, 65039, 8205, 128104, 127995},
	},
	["couple_with_heart_man_man_tone1_tone2"] = {
		names = {"couple_with_heart_man_man_light_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 10084, 65039, 8205, 128104, 127996},
	},
	["couple_with_heart_man_man_tone1_tone3"] = {
		names = {"couple_with_heart_man_man_light_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127995, 8205, 10084, 65039, 8205, 128104, 127997},
	},
	["couple_with_heart_man_man_tone1_tone4"] = {
		names = {"couple_with_heart_man_man_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127995, 8205, 10084, 65039, 8205, 128104, 127998},
	},
	["couple_with_heart_man_man_tone1_tone5"] = {
		names = {"couple_with_heart_man_man_light_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127995, 8205, 10084, 65039, 8205, 128104, 127999},
	},
	["couple_with_heart_man_man_tone2_tone1"] = {
		names = {"couple_with_heart_man_man_medium_light_skin_tone_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 10084, 65039, 8205, 128104, 127995},
	},
	["couple_with_heart_man_man_tone2"] = {
		names = {"couple_with_heart_man_man_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 10084, 65039, 8205, 128104, 127996},
	},
	["couple_with_heart_man_man_tone2_tone3"] = {
		names = {"couple_with_heart_man_man_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127996, 8205, 10084, 65039, 8205, 128104, 127997},
	},
	["couple_with_heart_man_man_tone2_tone4"] = {
		names = {"couple_with_heart_man_man_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127996, 8205, 10084, 65039, 8205, 128104, 127998},
	},
	["couple_with_heart_man_man_tone2_tone5"] = {
		names = {"couple_with_heart_man_man_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127996, 8205, 10084, 65039, 8205, 128104, 127999},
	},
	["couple_with_heart_man_man_tone3_tone1"] = {
		names = {"couple_with_heart_man_man_medium_skin_tone_light_skin_tone"},
		codepoints = {128104, 127997, 8205, 10084, 65039, 8205, 128104, 127995},
	},
	["couple_with_heart_man_man_tone3_tone2"] = {
		names = {"couple_with_heart_man_man_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127997, 8205, 10084, 65039, 8205, 128104, 127996},
	},
	["couple_with_heart_man_man_tone3"] = {
		names = {"couple_with_heart_man_man_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 10084, 65039, 8205, 128104, 127997},
	},
	["couple_with_heart_man_man_tone3_tone4"] = {
		names = {"couple_with_heart_man_man_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127997, 8205, 10084, 65039, 8205, 128104, 127998},
	},
	["couple_with_heart_man_man_tone3_tone5"] = {
		names = {"couple_with_heart_man_man_medium_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127997, 8205, 10084, 65039, 8205, 128104, 127999},
	},
	["couple_with_heart_man_man_tone4_tone1"] = {
		names = {"couple_with_heart_man_man_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {128104, 127998, 8205, 10084, 65039, 8205, 128104, 127995},
	},
	["couple_with_heart_man_man_tone4_tone2"] = {
		names = {"couple_with_heart_man_man_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127998, 8205, 10084, 65039, 8205, 128104, 127996},
	},
	["couple_with_heart_man_man_tone4_tone3"] = {
		names = {"couple_with_heart_man_man_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127998, 8205, 10084, 65039, 8205, 128104, 127997},
	},
	["couple_with_heart_man_man_tone4"] = {
		names = {"couple_with_heart_man_man_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 10084, 65039, 8205, 128104, 127998},
	},
	["couple_with_heart_man_man_tone4_tone5"] = {
		names = {"couple_with_heart_man_man_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 10084, 65039, 8205, 128104, 127999},
	},
	["couple_with_heart_man_man_tone5_tone1"] = {
		names = {"couple_with_heart_man_man_dark_skin_tone_light_skin_tone"},
		codepoints = {128104, 127999, 8205, 10084, 65039, 8205, 128104, 127995},
	},
	["couple_with_heart_man_man_tone5_tone2"] = {
		names = {"couple_with_heart_man_man_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127999, 8205, 10084, 65039, 8205, 128104, 127996},
	},
	["couple_with_heart_man_man_tone5_tone3"] = {
		names = {"couple_with_heart_man_man_dark_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127999, 8205, 10084, 65039, 8205, 128104, 127997},
	},
	["couple_with_heart_man_man_tone5_tone4"] = {
		names = {"couple_with_heart_man_man_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 10084, 65039, 8205, 128104, 127998},
	},
	["couple_with_heart_man_man_tone5"] = {
		names = {"couple_with_heart_man_man_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 10084, 65039, 8205, 128104, 127999},
	},
	["kiss_tone1"] = {
		names = {"kiss_light_skin_tone"},
		codepoints = {128143, 127995},
	},
	["kiss_person_person_tone1_tone2"] = {
		names = {"kiss_person_person_light_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127996},
	},
	["kiss_person_person_tone1_tone3"] = {
		names = {"kiss_person_person_light_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127997},
	},
	["kiss_person_person_tone1_tone4"] = {
		names = {"kiss_person_person_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127998},
	},
	["kiss_person_person_tone1_tone5"] = {
		names = {"kiss_person_person_light_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127999},
	},
	["kiss_person_person_tone2_tone1"] = {
		names = {"kiss_person_person_medium_light_skin_tone_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127995},
	},
	["kiss_tone2"] = {
		names = {"kiss_medium_light_skin_tone"},
		codepoints = {128143, 127996},
	},
	["kiss_person_person_tone2_tone3"] = {
		names = {"kiss_person_person_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127997},
	},
	["kiss_person_person_tone2_tone4"] = {
		names = {"kiss_person_person_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127998},
	},
	["kiss_person_person_tone2_tone5"] = {
		names = {"kiss_person_person_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127999},
	},
	["kiss_person_person_tone3_tone1"] = {
		names = {"kiss_person_person_medium_skin_tone_light_skin_tone"},
		codepoints = {129489, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127995},
	},
	["kiss_person_person_tone3_tone2"] = {
		names = {"kiss_person_person_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127996},
	},
	["kiss_tone3"] = {
		names = {"kiss_medium_skin_tone"},
		codepoints = {128143, 127997},
	},
	["kiss_person_person_tone3_tone4"] = {
		names = {"kiss_person_person_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127998},
	},
	["kiss_person_person_tone3_tone5"] = {
		names = {"kiss_person_person_medium_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127999},
	},
	["kiss_person_person_tone4_tone1"] = {
		names = {"kiss_person_person_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {129489, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127995},
	},
	["kiss_person_person_tone4_tone2"] = {
		names = {"kiss_person_person_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127996},
	},
	["kiss_person_person_tone4_tone3"] = {
		names = {"kiss_person_person_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127997},
	},
	["kiss_tone4"] = {
		names = {"kiss_medium_dark_skin_tone"},
		codepoints = {128143, 127998},
	},
	["kiss_person_person_tone4_tone5"] = {
		names = {"kiss_person_person_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127999},
	},
	["kiss_person_person_tone5_tone1"] = {
		names = {"kiss_person_person_dark_skin_tone_light_skin_tone"},
		codepoints = {129489, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127995},
	},
	["kiss_person_person_tone5_tone2"] = {
		names = {"kiss_person_person_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127996},
	},
	["kiss_person_person_tone5_tone3"] = {
		names = {"kiss_person_person_dark_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127997},
	},
	["kiss_person_person_tone5_tone4"] = {
		names = {"kiss_person_person_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 129489, 127998},
	},
	["kiss_tone5"] = {
		names = {"kiss_dark_skin_tone"},
		codepoints = {128143, 127999},
	},
	["kiss_woman_man_tone1"] = {
		names = {"kiss_woman_man_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127995},
	},
	["kiss_woman_man_tone1_tone2"] = {
		names = {"kiss_woman_man_light_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127996},
	},
	["kiss_woman_man_tone1_tone3"] = {
		names = {"kiss_woman_man_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127997},
	},
	["kiss_woman_man_tone1_tone4"] = {
		names = {"kiss_woman_man_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127998},
	},
	["kiss_woman_man_tone1_tone5"] = {
		names = {"kiss_woman_man_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127999},
	},
	["kiss_woman_man_tone2_tone1"] = {
		names = {"kiss_woman_man_medium_light_skin_tone_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127995},
	},
	["kiss_woman_man_tone2"] = {
		names = {"kiss_woman_man_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127996},
	},
	["kiss_woman_man_tone2_tone3"] = {
		names = {"kiss_woman_man_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127997},
	},
	["kiss_woman_man_tone2_tone4"] = {
		names = {"kiss_woman_man_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127998},
	},
	["kiss_woman_man_tone2_tone5"] = {
		names = {"kiss_woman_man_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127999},
	},
	["kiss_woman_man_tone3_tone1"] = {
		names = {"kiss_woman_man_medium_skin_tone_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127995},
	},
	["kiss_woman_man_tone3_tone2"] = {
		names = {"kiss_woman_man_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127996},
	},
	["kiss_woman_man_tone3"] = {
		names = {"kiss_woman_man_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127997},
	},
	["kiss_woman_man_tone3_tone4"] = {
		names = {"kiss_woman_man_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127998},
	},
	["kiss_woman_man_tone3_tone5"] = {
		names = {"kiss_woman_man_medium_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127999},
	},
	["kiss_woman_man_tone4_tone1"] = {
		names = {"kiss_woman_man_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127995},
	},
	["kiss_woman_man_tone4_tone2"] = {
		names = {"kiss_woman_man_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127996},
	},
	["kiss_woman_man_tone4_tone3"] = {
		names = {"kiss_woman_man_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127997},
	},
	["kiss_woman_man_tone4"] = {
		names = {"kiss_woman_man_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127998},
	},
	["kiss_woman_man_tone4_tone5"] = {
		names = {"kiss_woman_man_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127999},
	},
	["kiss_woman_man_tone5_tone1"] = {
		names = {"kiss_woman_man_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127995},
	},
	["kiss_woman_man_tone5_tone2"] = {
		names = {"kiss_woman_man_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127996},
	},
	["kiss_woman_man_tone5_tone3"] = {
		names = {"kiss_woman_man_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127997},
	},
	["kiss_woman_man_tone5_tone4"] = {
		names = {"kiss_woman_man_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127998},
	},
	["kiss_woman_man_tone5"] = {
		names = {"kiss_woman_man_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127999},
	},
	["kiss_woman_woman_tone1"] = {
		names = {"kiss_woman_woman_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127995},
	},
	["kiss_woman_woman_tone1_tone2"] = {
		names = {"kiss_woman_woman_light_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127996},
	},
	["kiss_woman_woman_tone1_tone3"] = {
		names = {"kiss_woman_woman_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127997},
	},
	["kiss_woman_woman_tone1_tone4"] = {
		names = {"kiss_woman_woman_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127998},
	},
	["kiss_woman_woman_tone1_tone5"] = {
		names = {"kiss_woman_woman_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127999},
	},
	["kiss_woman_woman_tone2_tone1"] = {
		names = {"kiss_woman_woman_medium_light_skin_tone_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127995},
	},
	["kiss_woman_woman_tone2"] = {
		names = {"kiss_woman_woman_medium_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127996},
	},
	["kiss_woman_woman_tone2_tone3"] = {
		names = {"kiss_woman_woman_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127997},
	},
	["kiss_woman_woman_tone2_tone4"] = {
		names = {"kiss_woman_woman_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127998},
	},
	["kiss_woman_woman_tone2_tone5"] = {
		names = {"kiss_woman_woman_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127999},
	},
	["kiss_woman_woman_tone3_tone1"] = {
		names = {"kiss_woman_woman_medium_skin_tone_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127995},
	},
	["kiss_woman_woman_tone3_tone2"] = {
		names = {"kiss_woman_woman_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127996},
	},
	["kiss_woman_woman_tone3"] = {
		names = {"kiss_woman_woman_medium_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127997},
	},
	["kiss_woman_woman_tone3_tone4"] = {
		names = {"kiss_woman_woman_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127998},
	},
	["kiss_woman_woman_tone3_tone5"] = {
		names = {"kiss_woman_woman_medium_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127999},
	},
	["kiss_woman_woman_tone4_tone1"] = {
		names = {"kiss_woman_woman_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127995},
	},
	["kiss_woman_woman_tone4_tone2"] = {
		names = {"kiss_woman_woman_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127996},
	},
	["kiss_woman_woman_tone4_tone3"] = {
		names = {"kiss_woman_woman_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127997},
	},
	["kiss_woman_woman_tone4"] = {
		names = {"kiss_woman_woman_medium_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127998},
	},
	["kiss_woman_woman_tone4_tone5"] = {
		names = {"kiss_woman_woman_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127999},
	},
	["kiss_woman_woman_tone5_tone1"] = {
		names = {"kiss_woman_woman_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127995},
	},
	["kiss_woman_woman_tone5_tone2"] = {
		names = {"kiss_woman_woman_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127996},
	},
	["kiss_woman_woman_tone5_tone3"] = {
		names = {"kiss_woman_woman_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127997},
	},
	["kiss_woman_woman_tone5_tone4"] = {
		names = {"kiss_woman_woman_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127998},
	},
	["kiss_woman_woman_tone5"] = {
		names = {"kiss_woman_woman_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128105, 127999},
	},
	["kiss_man_man_tone1"] = {
		names = {"kiss_man_man_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127995},
	},
	["kiss_man_man_tone1_tone2"] = {
		names = {"kiss_man_man_light_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127996},
	},
	["kiss_man_man_tone1_tone3"] = {
		names = {"kiss_man_man_light_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127997},
	},
	["kiss_man_man_tone1_tone4"] = {
		names = {"kiss_man_man_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127998},
	},
	["kiss_man_man_tone1_tone5"] = {
		names = {"kiss_man_man_light_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127995, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127999},
	},
	["kiss_man_man_tone2_tone1"] = {
		names = {"kiss_man_man_medium_light_skin_tone_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127995},
	},
	["kiss_man_man_tone2"] = {
		names = {"kiss_man_man_medium_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127996},
	},
	["kiss_man_man_tone2_tone3"] = {
		names = {"kiss_man_man_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127997},
	},
	["kiss_man_man_tone2_tone4"] = {
		names = {"kiss_man_man_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127998},
	},
	["kiss_man_man_tone2_tone5"] = {
		names = {"kiss_man_man_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127996, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127999},
	},
	["kiss_man_man_tone3_tone1"] = {
		names = {"kiss_man_man_medium_skin_tone_light_skin_tone"},
		codepoints = {128104, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127995},
	},
	["kiss_man_man_tone3_tone2"] = {
		names = {"kiss_man_man_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127996},
	},
	["kiss_man_man_tone3"] = {
		names = {"kiss_man_man_medium_skin_tone"},
		codepoints = {128104, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127997},
	},
	["kiss_man_man_tone3_tone4"] = {
		names = {"kiss_man_man_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127998},
	},
	["kiss_man_man_tone3_tone5"] = {
		names = {"kiss_man_man_medium_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127997, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127999},
	},
	["kiss_man_man_tone4_tone1"] = {
		names = {"kiss_man_man_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {128104, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127995},
	},
	["kiss_man_man_tone4_tone2"] = {
		names = {"kiss_man_man_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127996},
	},
	["kiss_man_man_tone4_tone3"] = {
		names = {"kiss_man_man_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127997},
	},
	["kiss_man_man_tone4"] = {
		names = {"kiss_man_man_medium_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127998},
	},
	["kiss_man_man_tone4_tone5"] = {
		names = {"kiss_man_man_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127999},
	},
	["kiss_man_man_tone5_tone1"] = {
		names = {"kiss_man_man_dark_skin_tone_light_skin_tone"},
		codepoints = {128104, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127995},
	},
	["kiss_man_man_tone5_tone2"] = {
		names = {"kiss_man_man_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127996},
	},
	["kiss_man_man_tone5_tone3"] = {
		names = {"kiss_man_man_dark_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127997},
	},
	["kiss_man_man_tone5_tone4"] = {
		names = {"kiss_man_man_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127998},
	},
	["kiss_man_man_tone5"] = {
		names = {"kiss_man_man_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 10084, 65039, 8205, 128139, 8205, 128104, 127999},
	},
	["snowboarder_tone1"] = {
		names = {"snowboarder_light_skin_tone"},
		codepoints = {127938, 127995},
	},
	["snowboarder_tone2"] = {
		names = {"snowboarder_medium_light_skin_tone"},
		codepoints = {127938, 127996},
	},
	["snowboarder_tone3"] = {
		names = {"snowboarder_medium_skin_tone"},
		codepoints = {127938, 127997},
	},
	["snowboarder_tone4"] = {
		names = {"snowboarder_medium_dark_skin_tone"},
		codepoints = {127938, 127998},
	},
	["snowboarder_tone5"] = {
		names = {"snowboarder_dark_skin_tone"},
		codepoints = {127938, 127999},
	},
	["person_lifting_weights_tone1"] = {
		names = {"lifter_tone1", "weight_lifter_tone1"},
		codepoints = {127947, 127995},
	},
	["person_lifting_weights_tone2"] = {
		names = {"lifter_tone2", "weight_lifter_tone2"},
		codepoints = {127947, 127996},
	},
	["person_lifting_weights_tone3"] = {
		names = {"lifter_tone3", "weight_lifter_tone3"},
		codepoints = {127947, 127997},
	},
	["person_lifting_weights_tone4"] = {
		names = {"lifter_tone4", "weight_lifter_tone4"},
		codepoints = {127947, 127998},
	},
	["person_lifting_weights_tone5"] = {
		names = {"lifter_tone5", "weight_lifter_tone5"},
		codepoints = {127947, 127999},
	},
	["woman_lifting_weights_tone1"] = {
		names = {"woman_lifting_weights_light_skin_tone"},
		codepoints = {127947, 127995, 8205, 9792, 65039},
	},
	["woman_lifting_weights_tone2"] = {
		names = {"woman_lifting_weights_medium_light_skin_tone"},
		codepoints = {127947, 127996, 8205, 9792, 65039},
	},
	["woman_lifting_weights_tone3"] = {
		names = {"woman_lifting_weights_medium_skin_tone"},
		codepoints = {127947, 127997, 8205, 9792, 65039},
	},
	["woman_lifting_weights_tone4"] = {
		names = {"woman_lifting_weights_medium_dark_skin_tone"},
		codepoints = {127947, 127998, 8205, 9792, 65039},
	},
	["woman_lifting_weights_tone5"] = {
		names = {"woman_lifting_weights_dark_skin_tone"},
		codepoints = {127947, 127999, 8205, 9792, 65039},
	},
	["man_lifting_weights_tone1"] = {
		names = {"man_lifting_weights_light_skin_tone"},
		codepoints = {127947, 127995, 8205, 9794, 65039},
	},
	["man_lifting_weights_tone2"] = {
		names = {"man_lifting_weights_medium_light_skin_tone"},
		codepoints = {127947, 127996, 8205, 9794, 65039},
	},
	["man_lifting_weights_tone3"] = {
		names = {"man_lifting_weights_medium_skin_tone"},
		codepoints = {127947, 127997, 8205, 9794, 65039},
	},
	["man_lifting_weights_tone4"] = {
		names = {"man_lifting_weights_medium_dark_skin_tone"},
		codepoints = {127947, 127998, 8205, 9794, 65039},
	},
	["man_lifting_weights_tone5"] = {
		names = {"man_lifting_weights_dark_skin_tone"},
		codepoints = {127947, 127999, 8205, 9794, 65039},
	},
	["people_wrestling_tone1"] = {
		names = {"people_wrestling_light_skin_tone"},
		codepoints = {129340, 127995},
	},
	["people_wrestling_tone1_tone2"] = {
		names = {"people_wrestling_light_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127995, 8205, 129775, 8205, 129489, 127996},
	},
	["people_wrestling_tone1_tone3"] = {
		names = {"people_wrestling_light_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127995, 8205, 129775, 8205, 129489, 127997},
	},
	["people_wrestling_tone1_tone4"] = {
		names = {"people_wrestling_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127995, 8205, 129775, 8205, 129489, 127998},
	},
	["people_wrestling_tone1_tone5"] = {
		names = {"people_wrestling_light_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127995, 8205, 129775, 8205, 129489, 127999},
	},
	["people_wrestling_tone2_tone1"] = {
		names = {"people_wrestling_medium_light_skin_tone_light_skin_tone"},
		codepoints = {129489, 127996, 8205, 129775, 8205, 129489, 127995},
	},
	["people_wrestling_tone2"] = {
		names = {"people_wrestling_medium_light_skin_tone"},
		codepoints = {129340, 127996},
	},
	["people_wrestling_tone2_tone3"] = {
		names = {"people_wrestling_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127996, 8205, 129775, 8205, 129489, 127997},
	},
	["people_wrestling_tone2_tone4"] = {
		names = {"people_wrestling_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127996, 8205, 129775, 8205, 129489, 127998},
	},
	["people_wrestling_tone2_tone5"] = {
		names = {"people_wrestling_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127996, 8205, 129775, 8205, 129489, 127999},
	},
	["people_wrestling_tone3_tone1"] = {
		names = {"people_wrestling_medium_skin_tone_light_skin_tone"},
		codepoints = {129489, 127997, 8205, 129775, 8205, 129489, 127995},
	},
	["people_wrestling_tone3_tone2"] = {
		names = {"people_wrestling_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127997, 8205, 129775, 8205, 129489, 127996},
	},
	["people_wrestling_tone3"] = {
		names = {"people_wrestling_medium_skin_tone"},
		codepoints = {129340, 127997},
	},
	["people_wrestling_tone3_tone4"] = {
		names = {"people_wrestling_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127997, 8205, 129775, 8205, 129489, 127998},
	},
	["people_wrestling_tone3_tone5"] = {
		names = {"people_wrestling_medium_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127997, 8205, 129775, 8205, 129489, 127999},
	},
	["people_wrestling_tone4_tone1"] = {
		names = {"people_wrestling_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {129489, 127998, 8205, 129775, 8205, 129489, 127995},
	},
	["people_wrestling_tone4_tone2"] = {
		names = {"people_wrestling_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127998, 8205, 129775, 8205, 129489, 127996},
	},
	["people_wrestling_tone4_tone3"] = {
		names = {"people_wrestling_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127998, 8205, 129775, 8205, 129489, 127997},
	},
	["people_wrestling_tone4"] = {
		names = {"people_wrestling_medium_dark_skin_tone"},
		codepoints = {129340, 127998},
	},
	["people_wrestling_tone4_tone5"] = {
		names = {"people_wrestling_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {129489, 127998, 8205, 129775, 8205, 129489, 127999},
	},
	["people_wrestling_tone5_tone1"] = {
		names = {"people_wrestling_dark_skin_tone_light_skin_tone"},
		codepoints = {129489, 127999, 8205, 129775, 8205, 129489, 127995},
	},
	["people_wrestling_tone5_tone2"] = {
		names = {"people_wrestling_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {129489, 127999, 8205, 129775, 8205, 129489, 127996},
	},
	["people_wrestling_tone5_tone3"] = {
		names = {"people_wrestling_dark_skin_tone_medium_skin_tone"},
		codepoints = {129489, 127999, 8205, 129775, 8205, 129489, 127997},
	},
	["people_wrestling_tone5_tone4"] = {
		names = {"people_wrestling_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {129489, 127999, 8205, 129775, 8205, 129489, 127998},
	},
	["people_wrestling_tone5"] = {
		names = {"people_wrestling_dark_skin_tone"},
		codepoints = {129340, 127999},
	},
	["women_wrestling_tone1"] = {
		names = {"women_wrestling_light_skin_tone"},
		codepoints = {129340, 127995, 8205, 9792, 65039},
	},
	["women_wrestling_tone1_tone2"] = {
		names = {"women_wrestling_light_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127995, 8205, 129775, 8205, 128105, 127996},
	},
	["women_wrestling_tone1_tone3"] = {
		names = {"women_wrestling_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127995, 8205, 129775, 8205, 128105, 127997},
	},
	["women_wrestling_tone1_tone4"] = {
		names = {"women_wrestling_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 129775, 8205, 128105, 127998},
	},
	["women_wrestling_tone1_tone5"] = {
		names = {"women_wrestling_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127995, 8205, 129775, 8205, 128105, 127999},
	},
	["women_wrestling_tone2_tone1"] = {
		names = {"women_wrestling_medium_light_skin_tone_light_skin_tone"},
		codepoints = {128105, 127996, 8205, 129775, 8205, 128105, 127995},
	},
	["women_wrestling_tone2"] = {
		names = {"women_wrestling_medium_light_skin_tone"},
		codepoints = {129340, 127996, 8205, 9792, 65039},
	},
	["women_wrestling_tone2_tone3"] = {
		names = {"women_wrestling_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127996, 8205, 129775, 8205, 128105, 127997},
	},
	["women_wrestling_tone2_tone4"] = {
		names = {"women_wrestling_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 129775, 8205, 128105, 127998},
	},
	["women_wrestling_tone2_tone5"] = {
		names = {"women_wrestling_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127996, 8205, 129775, 8205, 128105, 127999},
	},
	["women_wrestling_tone3_tone1"] = {
		names = {"women_wrestling_medium_skin_tone_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 129775, 8205, 128105, 127995},
	},
	["women_wrestling_tone3_tone2"] = {
		names = {"women_wrestling_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127997, 8205, 129775, 8205, 128105, 127996},
	},
	["women_wrestling_tone3"] = {
		names = {"women_wrestling_medium_skin_tone"},
		codepoints = {129340, 127997, 8205, 9792, 65039},
	},
	["women_wrestling_tone3_tone4"] = {
		names = {"women_wrestling_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 129775, 8205, 128105, 127998},
	},
	["women_wrestling_tone3_tone5"] = {
		names = {"women_wrestling_medium_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127997, 8205, 129775, 8205, 128105, 127999},
	},
	["women_wrestling_tone4_tone1"] = {
		names = {"women_wrestling_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 129775, 8205, 128105, 127995},
	},
	["women_wrestling_tone4_tone2"] = {
		names = {"women_wrestling_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127998, 8205, 129775, 8205, 128105, 127996},
	},
	["women_wrestling_tone4_tone3"] = {
		names = {"women_wrestling_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127998, 8205, 129775, 8205, 128105, 127997},
	},
	["women_wrestling_tone4"] = {
		names = {"women_wrestling_medium_dark_skin_tone"},
		codepoints = {129340, 127998, 8205, 9792, 65039},
	},
	["women_wrestling_tone4_tone5"] = {
		names = {"women_wrestling_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {128105, 127998, 8205, 129775, 8205, 128105, 127999},
	},
	["women_wrestling_tone5_tone1"] = {
		names = {"women_wrestling_dark_skin_tone_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 129775, 8205, 128105, 127995},
	},
	["women_wrestling_tone5_tone2"] = {
		names = {"women_wrestling_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128105, 127999, 8205, 129775, 8205, 128105, 127996},
	},
	["women_wrestling_tone5_tone3"] = {
		names = {"women_wrestling_dark_skin_tone_medium_skin_tone"},
		codepoints = {128105, 127999, 8205, 129775, 8205, 128105, 127997},
	},
	["women_wrestling_tone5_tone4"] = {
		names = {"women_wrestling_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {128105, 127999, 8205, 129775, 8205, 128105, 127998},
	},
	["women_wrestling_tone5"] = {
		names = {"women_wrestling_dark_skin_tone"},
		codepoints = {129340, 127999, 8205, 9792, 65039},
	},
	["men_wrestling_tone1"] = {
		names = {"men_wrestling_light_skin_tone"},
		codepoints = {129340, 127995, 8205, 9794, 65039},
	},
	["men_wrestling_tone1_tone2"] = {
		names = {"men_wrestling_light_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127995, 8205, 129775, 8205, 128104, 127996},
	},
	["men_wrestling_tone1_tone3"] = {
		names = {"men_wrestling_light_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127995, 8205, 129775, 8205, 128104, 127997},
	},
	["men_wrestling_tone1_tone4"] = {
		names = {"men_wrestling_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127995, 8205, 129775, 8205, 128104, 127998},
	},
	["men_wrestling_tone1_tone5"] = {
		names = {"men_wrestling_light_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127995, 8205, 129775, 8205, 128104, 127999},
	},
	["men_wrestling_tone2_tone1"] = {
		names = {"men_wrestling_medium_light_skin_tone_light_skin_tone"},
		codepoints = {128104, 127996, 8205, 129775, 8205, 128104, 127995},
	},
	["men_wrestling_tone2"] = {
		names = {"men_wrestling_medium_light_skin_tone"},
		codepoints = {129340, 127996, 8205, 9794, 65039},
	},
	["men_wrestling_tone2_tone3"] = {
		names = {"men_wrestling_medium_light_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127996, 8205, 129775, 8205, 128104, 127997},
	},
	["men_wrestling_tone2_tone4"] = {
		names = {"men_wrestling_medium_light_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127996, 8205, 129775, 8205, 128104, 127998},
	},
	["men_wrestling_tone2_tone5"] = {
		names = {"men_wrestling_medium_light_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127996, 8205, 129775, 8205, 128104, 127999},
	},
	["men_wrestling_tone3_tone1"] = {
		names = {"men_wrestling_medium_skin_tone_light_skin_tone"},
		codepoints = {128104, 127997, 8205, 129775, 8205, 128104, 127995},
	},
	["men_wrestling_tone3_tone2"] = {
		names = {"men_wrestling_medium_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127997, 8205, 129775, 8205, 128104, 127996},
	},
	["men_wrestling_tone3"] = {
		names = {"men_wrestling_medium_skin_tone"},
		codepoints = {129340, 127997, 8205, 9794, 65039},
	},
	["men_wrestling_tone3_tone4"] = {
		names = {"men_wrestling_medium_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127997, 8205, 129775, 8205, 128104, 127998},
	},
	["men_wrestling_tone3_tone5"] = {
		names = {"men_wrestling_medium_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127997, 8205, 129775, 8205, 128104, 127999},
	},
	["men_wrestling_tone4_tone1"] = {
		names = {"men_wrestling_medium_dark_skin_tone_light_skin_tone"},
		codepoints = {128104, 127998, 8205, 129775, 8205, 128104, 127995},
	},
	["men_wrestling_tone4_tone2"] = {
		names = {"men_wrestling_medium_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127998, 8205, 129775, 8205, 128104, 127996},
	},
	["men_wrestling_tone4_tone3"] = {
		names = {"men_wrestling_medium_dark_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127998, 8205, 129775, 8205, 128104, 127997},
	},
	["men_wrestling_tone4"] = {
		names = {"men_wrestling_medium_dark_skin_tone"},
		codepoints = {129340, 127998, 8205, 9794, 65039},
	},
	["men_wrestling_tone4_tone5"] = {
		names = {"men_wrestling_medium_dark_skin_tone_dark_skin_tone"},
		codepoints = {128104, 127998, 8205, 129775, 8205, 128104, 127999},
	},
	["men_wrestling_tone5_tone1"] = {
		names = {"men_wrestling_dark_skin_tone_light_skin_tone"},
		codepoints = {128104, 127999, 8205, 129775, 8205, 128104, 127995},
	},
	["men_wrestling_tone5_tone2"] = {
		names = {"men_wrestling_dark_skin_tone_medium_light_skin_tone"},
		codepoints = {128104, 127999, 8205, 129775, 8205, 128104, 127996},
	},
	["men_wrestling_tone5_tone3"] = {
		names = {"men_wrestling_dark_skin_tone_medium_skin_tone"},
		codepoints = {128104, 127999, 8205, 129775, 8205, 128104, 127997},
	},
	["men_wrestling_tone5_tone4"] = {
		names = {"men_wrestling_dark_skin_tone_medium_dark_skin_tone"},
		codepoints = {128104, 127999, 8205, 129775, 8205, 128104, 127998},
	},
	["men_wrestling_tone5"] = {
		names = {"men_wrestling_dark_skin_tone"},
		codepoints = {129340, 127999, 8205, 9794, 65039},
	},
	["person_doing_cartwheel_tone1"] = {
		names = {"cartwheel_tone1"},
		codepoints = {129336, 127995},
	},
	["person_doing_cartwheel_tone2"] = {
		names = {"cartwheel_tone2"},
		codepoints = {129336, 127996},
	},
	["person_doing_cartwheel_tone3"] = {
		names = {"cartwheel_tone3"},
		codepoints = {129336, 127997},
	},
	["person_doing_cartwheel_tone4"] = {
		names = {"cartwheel_tone4"},
		codepoints = {129336, 127998},
	},
	["person_doing_cartwheel_tone5"] = {
		names = {"cartwheel_tone5"},
		codepoints = {129336, 127999},
	},
	["woman_cartwheeling_tone1"] = {
		names = {"woman_cartwheeling_light_skin_tone"},
		codepoints = {129336, 127995, 8205, 9792, 65039},
	},
	["woman_cartwheeling_tone2"] = {
		names = {"woman_cartwheeling_medium_light_skin_tone"},
		codepoints = {129336, 127996, 8205, 9792, 65039},
	},
	["woman_cartwheeling_tone3"] = {
		names = {"woman_cartwheeling_medium_skin_tone"},
		codepoints = {129336, 127997, 8205, 9792, 65039},
	},
	["woman_cartwheeling_tone4"] = {
		names = {"woman_cartwheeling_medium_dark_skin_tone"},
		codepoints = {129336, 127998, 8205, 9792, 65039},
	},
	["woman_cartwheeling_tone5"] = {
		names = {"woman_cartwheeling_dark_skin_tone"},
		codepoints = {129336, 127999, 8205, 9792, 65039},
	},
	["man_cartwheeling_tone1"] = {
		names = {"man_cartwheeling_light_skin_tone"},
		codepoints = {129336, 127995, 8205, 9794, 65039},
	},
	["man_cartwheeling_tone2"] = {
		names = {"man_cartwheeling_medium_light_skin_tone"},
		codepoints = {129336, 127996, 8205, 9794, 65039},
	},
	["man_cartwheeling_tone3"] = {
		names = {"man_cartwheeling_medium_skin_tone"},
		codepoints = {129336, 127997, 8205, 9794, 65039},
	},
	["man_cartwheeling_tone4"] = {
		names = {"man_cartwheeling_medium_dark_skin_tone"},
		codepoints = {129336, 127998, 8205, 9794, 65039},
	},
	["man_cartwheeling_tone5"] = {
		names = {"man_cartwheeling_dark_skin_tone"},
		codepoints = {129336, 127999, 8205, 9794, 65039},
	},
	["person_bouncing_ball_tone1"] = {
		names = {"basketball_player_tone1", "person_with_ball_tone1"},
		codepoints = {9977, 127995},
	},
	["person_bouncing_ball_tone2"] = {
		names = {"basketball_player_tone2", "person_with_ball_tone2"},
		codepoints = {9977, 127996},
	},
	["person_bouncing_ball_tone3"] = {
		names = {"basketball_player_tone3", "person_with_ball_tone3"},
		codepoints = {9977, 127997},
	},
	["person_bouncing_ball_tone4"] = {
		names = {"basketball_player_tone4", "person_with_ball_tone4"},
		codepoints = {9977, 127998},
	},
	["person_bouncing_ball_tone5"] = {
		names = {"basketball_player_tone5", "person_with_ball_tone5"},
		codepoints = {9977, 127999},
	},
	["woman_bouncing_ball_tone1"] = {
		names = {"woman_bouncing_ball_light_skin_tone"},
		codepoints = {9977, 127995, 8205, 9792, 65039},
	},
	["woman_bouncing_ball_tone2"] = {
		names = {"woman_bouncing_ball_medium_light_skin_tone"},
		codepoints = {9977, 127996, 8205, 9792, 65039},
	},
	["woman_bouncing_ball_tone3"] = {
		names = {"woman_bouncing_ball_medium_skin_tone"},
		codepoints = {9977, 127997, 8205, 9792, 65039},
	},
	["woman_bouncing_ball_tone4"] = {
		names = {"woman_bouncing_ball_medium_dark_skin_tone"},
		codepoints = {9977, 127998, 8205, 9792, 65039},
	},
	["woman_bouncing_ball_tone5"] = {
		names = {"woman_bouncing_ball_dark_skin_tone"},
		codepoints = {9977, 127999, 8205, 9792, 65039},
	},
	["man_bouncing_ball_tone1"] = {
		names = {"man_bouncing_ball_light_skin_tone"},
		codepoints = {9977, 127995, 8205, 9794, 65039},
	},
	["man_bouncing_ball_tone2"] = {
		names = {"man_bouncing_ball_medium_light_skin_tone"},
		codepoints = {9977, 127996, 8205, 9794, 65039},
	},
	["man_bouncing_ball_tone3"] = {
		names = {"man_bouncing_ball_medium_skin_tone"},
		codepoints = {9977, 127997, 8205, 9794, 65039},
	},
	["man_bouncing_ball_tone4"] = {
		names = {"man_bouncing_ball_medium_dark_skin_tone"},
		codepoints = {9977, 127998, 8205, 9794, 65039},
	},
	["man_bouncing_ball_tone5"] = {
		names = {"man_bouncing_ball_dark_skin_tone"},
		codepoints = {9977, 127999, 8205, 9794, 65039},
	},
	["person_playing_handball_tone1"] = {
		names = {"handball_tone1"},
		codepoints = {129342, 127995},
	},
	["person_playing_handball_tone2"] = {
		names = {"handball_tone2"},
		codepoints = {129342, 127996},
	},
	["person_playing_handball_tone3"] = {
		names = {"handball_tone3"},
		codepoints = {129342, 127997},
	},
	["person_playing_handball_tone4"] = {
		names = {"handball_tone4"},
		codepoints = {129342, 127998},
	},
	["person_playing_handball_tone5"] = {
		names = {"handball_tone5"},
		codepoints = {129342, 127999},
	},
	["woman_playing_handball_tone1"] = {
		names = {"woman_playing_handball_light_skin_tone"},
		codepoints = {129342, 127995, 8205, 9792, 65039},
	},
	["woman_playing_handball_tone2"] = {
		names = {"woman_playing_handball_medium_light_skin_tone"},
		codepoints = {129342, 127996, 8205, 9792, 65039},
	},
	["woman_playing_handball_tone3"] = {
		names = {"woman_playing_handball_medium_skin_tone"},
		codepoints = {129342, 127997, 8205, 9792, 65039},
	},
	["woman_playing_handball_tone4"] = {
		names = {"woman_playing_handball_medium_dark_skin_tone"},
		codepoints = {129342, 127998, 8205, 9792, 65039},
	},
	["woman_playing_handball_tone5"] = {
		names = {"woman_playing_handball_dark_skin_tone"},
		codepoints = {129342, 127999, 8205, 9792, 65039},
	},
	["man_playing_handball_tone1"] = {
		names = {"man_playing_handball_light_skin_tone"},
		codepoints = {129342, 127995, 8205, 9794, 65039},
	},
	["man_playing_handball_tone2"] = {
		names = {"man_playing_handball_medium_light_skin_tone"},
		codepoints = {129342, 127996, 8205, 9794, 65039},
	},
	["man_playing_handball_tone3"] = {
		names = {"man_playing_handball_medium_skin_tone"},
		codepoints = {129342, 127997, 8205, 9794, 65039},
	},
	["man_playing_handball_tone4"] = {
		names = {"man_playing_handball_medium_dark_skin_tone"},
		codepoints = {129342, 127998, 8205, 9794, 65039},
	},
	["man_playing_handball_tone5"] = {
		names = {"man_playing_handball_dark_skin_tone"},
		codepoints = {129342, 127999, 8205, 9794, 65039},
	},
	["person_golfing_tone1"] = {
		names = {"person_golfing_light_skin_tone"},
		codepoints = {127948, 127995},
	},
	["person_golfing_tone2"] = {
		names = {"person_golfing_medium_light_skin_tone"},
		codepoints = {127948, 127996},
	},
	["person_golfing_tone3"] = {
		names = {"person_golfing_medium_skin_tone"},
		codepoints = {127948, 127997},
	},
	["person_golfing_tone4"] = {
		names = {"person_golfing_medium_dark_skin_tone"},
		codepoints = {127948, 127998},
	},
	["person_golfing_tone5"] = {
		names = {"person_golfing_dark_skin_tone"},
		codepoints = {127948, 127999},
	},
	["woman_golfing_tone1"] = {
		names = {"woman_golfing_light_skin_tone"},
		codepoints = {127948, 127995, 8205, 9792, 65039},
	},
	["woman_golfing_tone2"] = {
		names = {"woman_golfing_medium_light_skin_tone"},
		codepoints = {127948, 127996, 8205, 9792, 65039},
	},
	["woman_golfing_tone3"] = {
		names = {"woman_golfing_medium_skin_tone"},
		codepoints = {127948, 127997, 8205, 9792, 65039},
	},
	["woman_golfing_tone4"] = {
		names = {"woman_golfing_medium_dark_skin_tone"},
		codepoints = {127948, 127998, 8205, 9792, 65039},
	},
	["woman_golfing_tone5"] = {
		names = {"woman_golfing_dark_skin_tone"},
		codepoints = {127948, 127999, 8205, 9792, 65039},
	},
	["man_golfing_tone1"] = {
		names = {"man_golfing_light_skin_tone"},
		codepoints = {127948, 127995, 8205, 9794, 65039},
	},
	["man_golfing_tone2"] = {
		names = {"man_golfing_medium_light_skin_tone"},
		codepoints = {127948, 127996, 8205, 9794, 65039},
	},
	["man_golfing_tone3"] = {
		names = {"man_golfing_medium_skin_tone"},
		codepoints = {127948, 127997, 8205, 9794, 65039},
	},
	["man_golfing_tone4"] = {
		names = {"man_golfing_medium_dark_skin_tone"},
		codepoints = {127948, 127998, 8205, 9794, 65039},
	},
	["man_golfing_tone5"] = {
		names = {"man_golfing_dark_skin_tone"},
		codepoints = {127948, 127999, 8205, 9794, 65039},
	},
	["horse_racing_tone1"] = {
		names = {},
		codepoints = {127943, 127995},
	},
	["horse_racing_tone2"] = {
		names = {},
		codepoints = {127943, 127996},
	},
	["horse_racing_tone3"] = {
		names = {},
		codepoints = {127943, 127997},
	},
	["horse_racing_tone4"] = {
		names = {},
		codepoints = {127943, 127998},
	},
	["horse_racing_tone5"] = {
		names = {},
		codepoints = {127943, 127999},
	},
	["person_in_lotus_position_tone1"] = {
		names = {"person_in_lotus_position_light_skin_tone"},
		codepoints = {129496, 127995},
	},
	["person_in_lotus_position_tone2"] = {
		names = {"person_in_lotus_position_medium_light_skin_tone"},
		codepoints = {129496, 127996},
	},
	["person_in_lotus_position_tone3"] = {
		names = {"person_in_lotus_position_medium_skin_tone"},
		codepoints = {129496, 127997},
	},
	["person_in_lotus_position_tone4"] = {
		names = {"person_in_lotus_position_medium_dark_skin_tone"},
		codepoints = {129496, 127998},
	},
	["person_in_lotus_position_tone5"] = {
		names = {"person_in_lotus_position_dark_skin_tone"},
		codepoints = {129496, 127999},
	},
	["woman_in_lotus_position_tone1"] = {
		names = {"woman_in_lotus_position_light_skin_tone"},
		codepoints = {129496, 127995, 8205, 9792, 65039},
	},
	["woman_in_lotus_position_tone2"] = {
		names = {"woman_in_lotus_position_medium_light_skin_tone"},
		codepoints = {129496, 127996, 8205, 9792, 65039},
	},
	["woman_in_lotus_position_tone3"] = {
		names = {"woman_in_lotus_position_medium_skin_tone"},
		codepoints = {129496, 127997, 8205, 9792, 65039},
	},
	["woman_in_lotus_position_tone4"] = {
		names = {"woman_in_lotus_position_medium_dark_skin_tone"},
		codepoints = {129496, 127998, 8205, 9792, 65039},
	},
	["woman_in_lotus_position_tone5"] = {
		names = {"woman_in_lotus_position_dark_skin_tone"},
		codepoints = {129496, 127999, 8205, 9792, 65039},
	},
	["man_in_lotus_position_tone1"] = {
		names = {"man_in_lotus_position_light_skin_tone"},
		codepoints = {129496, 127995, 8205, 9794, 65039},
	},
	["man_in_lotus_position_tone2"] = {
		names = {"man_in_lotus_position_medium_light_skin_tone"},
		codepoints = {129496, 127996, 8205, 9794, 65039},
	},
	["man_in_lotus_position_tone3"] = {
		names = {"man_in_lotus_position_medium_skin_tone"},
		codepoints = {129496, 127997, 8205, 9794, 65039},
	},
	["man_in_lotus_position_tone4"] = {
		names = {"man_in_lotus_position_medium_dark_skin_tone"},
		codepoints = {129496, 127998, 8205, 9794, 65039},
	},
	["man_in_lotus_position_tone5"] = {
		names = {"man_in_lotus_position_dark_skin_tone"},
		codepoints = {129496, 127999, 8205, 9794, 65039},
	},
	["person_surfing_tone1"] = {
		names = {"surfer_tone1"},
		codepoints = {127940, 127995},
	},
	["person_surfing_tone2"] = {
		names = {"surfer_tone2"},
		codepoints = {127940, 127996},
	},
	["person_surfing_tone3"] = {
		names = {"surfer_tone3"},
		codepoints = {127940, 127997},
	},
	["person_surfing_tone4"] = {
		names = {"surfer_tone4"},
		codepoints = {127940, 127998},
	},
	["person_surfing_tone5"] = {
		names = {"surfer_tone5"},
		codepoints = {127940, 127999},
	},
	["woman_surfing_tone1"] = {
		names = {"woman_surfing_light_skin_tone"},
		codepoints = {127940, 127995, 8205, 9792, 65039},
	},
	["woman_surfing_tone2"] = {
		names = {"woman_surfing_medium_light_skin_tone"},
		codepoints = {127940, 127996, 8205, 9792, 65039},
	},
	["woman_surfing_tone3"] = {
		names = {"woman_surfing_medium_skin_tone"},
		codepoints = {127940, 127997, 8205, 9792, 65039},
	},
	["woman_surfing_tone4"] = {
		names = {"woman_surfing_medium_dark_skin_tone"},
		codepoints = {127940, 127998, 8205, 9792, 65039},
	},
	["woman_surfing_tone5"] = {
		names = {"woman_surfing_dark_skin_tone"},
		codepoints = {127940, 127999, 8205, 9792, 65039},
	},
	["man_surfing_tone1"] = {
		names = {"man_surfing_light_skin_tone"},
		codepoints = {127940, 127995, 8205, 9794, 65039},
	},
	["man_surfing_tone2"] = {
		names = {"man_surfing_medium_light_skin_tone"},
		codepoints = {127940, 127996, 8205, 9794, 65039},
	},
	["man_surfing_tone3"] = {
		names = {"man_surfing_medium_skin_tone"},
		codepoints = {127940, 127997, 8205, 9794, 65039},
	},
	["man_surfing_tone4"] = {
		names = {"man_surfing_medium_dark_skin_tone"},
		codepoints = {127940, 127998, 8205, 9794, 65039},
	},
	["man_surfing_tone5"] = {
		names = {"man_surfing_dark_skin_tone"},
		codepoints = {127940, 127999, 8205, 9794, 65039},
	},
	["person_swimming_tone1"] = {
		names = {"swimmer_tone1"},
		codepoints = {127946, 127995},
	},
	["person_swimming_tone2"] = {
		names = {"swimmer_tone2"},
		codepoints = {127946, 127996},
	},
	["person_swimming_tone3"] = {
		names = {"swimmer_tone3"},
		codepoints = {127946, 127997},
	},
	["person_swimming_tone4"] = {
		names = {"swimmer_tone4"},
		codepoints = {127946, 127998},
	},
	["person_swimming_tone5"] = {
		names = {"swimmer_tone5"},
		codepoints = {127946, 127999},
	},
	["woman_swimming_tone1"] = {
		names = {"woman_swimming_light_skin_tone"},
		codepoints = {127946, 127995, 8205, 9792, 65039},
	},
	["woman_swimming_tone2"] = {
		names = {"woman_swimming_medium_light_skin_tone"},
		codepoints = {127946, 127996, 8205, 9792, 65039},
	},
	["woman_swimming_tone3"] = {
		names = {"woman_swimming_medium_skin_tone"},
		codepoints = {127946, 127997, 8205, 9792, 65039},
	},
	["woman_swimming_tone4"] = {
		names = {"woman_swimming_medium_dark_skin_tone"},
		codepoints = {127946, 127998, 8205, 9792, 65039},
	},
	["woman_swimming_tone5"] = {
		names = {"woman_swimming_dark_skin_tone"},
		codepoints = {127946, 127999, 8205, 9792, 65039},
	},
	["man_swimming_tone1"] = {
		names = {"man_swimming_light_skin_tone"},
		codepoints = {127946, 127995, 8205, 9794, 65039},
	},
	["man_swimming_tone2"] = {
		names = {"man_swimming_medium_light_skin_tone"},
		codepoints = {127946, 127996, 8205, 9794, 65039},
	},
	["man_swimming_tone3"] = {
		names = {"man_swimming_medium_skin_tone"},
		codepoints = {127946, 127997, 8205, 9794, 65039},
	},
	["man_swimming_tone4"] = {
		names = {"man_swimming_medium_dark_skin_tone"},
		codepoints = {127946, 127998, 8205, 9794, 65039},
	},
	["man_swimming_tone5"] = {
		names = {"man_swimming_dark_skin_tone"},
		codepoints = {127946, 127999, 8205, 9794, 65039},
	},
	["person_playing_water_polo_tone1"] = {
		names = {"water_polo_tone1"},
		codepoints = {129341, 127995},
	},
	["person_playing_water_polo_tone2"] = {
		names = {"water_polo_tone2"},
		codepoints = {129341, 127996},
	},
	["person_playing_water_polo_tone3"] = {
		names = {"water_polo_tone3"},
		codepoints = {129341, 127997},
	},
	["person_playing_water_polo_tone4"] = {
		names = {"water_polo_tone4"},
		codepoints = {129341, 127998},
	},
	["person_playing_water_polo_tone5"] = {
		names = {"water_polo_tone5"},
		codepoints = {129341, 127999},
	},
	["woman_playing_water_polo_tone1"] = {
		names = {"woman_playing_water_polo_light_skin_tone"},
		codepoints = {129341, 127995, 8205, 9792, 65039},
	},
	["woman_playing_water_polo_tone2"] = {
		names = {"woman_playing_water_polo_medium_light_skin_tone"},
		codepoints = {129341, 127996, 8205, 9792, 65039},
	},
	["woman_playing_water_polo_tone3"] = {
		names = {"woman_playing_water_polo_medium_skin_tone"},
		codepoints = {129341, 127997, 8205, 9792, 65039},
	},
	["woman_playing_water_polo_tone4"] = {
		names = {"woman_playing_water_polo_medium_dark_skin_tone"},
		codepoints = {129341, 127998, 8205, 9792, 65039},
	},
	["woman_playing_water_polo_tone5"] = {
		names = {"woman_playing_water_polo_dark_skin_tone"},
		codepoints = {129341, 127999, 8205, 9792, 65039},
	},
	["man_playing_water_polo_tone1"] = {
		names = {"man_playing_water_polo_light_skin_tone"},
		codepoints = {129341, 127995, 8205, 9794, 65039},
	},
	["man_playing_water_polo_tone2"] = {
		names = {"man_playing_water_polo_medium_light_skin_tone"},
		codepoints = {129341, 127996, 8205, 9794, 65039},
	},
	["man_playing_water_polo_tone3"] = {
		names = {"man_playing_water_polo_medium_skin_tone"},
		codepoints = {129341, 127997, 8205, 9794, 65039},
	},
	["man_playing_water_polo_tone4"] = {
		names = {"man_playing_water_polo_medium_dark_skin_tone"},
		codepoints = {129341, 127998, 8205, 9794, 65039},
	},
	["man_playing_water_polo_tone5"] = {
		names = {"man_playing_water_polo_dark_skin_tone"},
		codepoints = {129341, 127999, 8205, 9794, 65039},
	},
	["person_rowing_boat_tone1"] = {
		names = {"rowboat_tone1"},
		codepoints = {128675, 127995},
	},
	["person_rowing_boat_tone2"] = {
		names = {"rowboat_tone2"},
		codepoints = {128675, 127996},
	},
	["person_rowing_boat_tone3"] = {
		names = {"rowboat_tone3"},
		codepoints = {128675, 127997},
	},
	["person_rowing_boat_tone4"] = {
		names = {"rowboat_tone4"},
		codepoints = {128675, 127998},
	},
	["person_rowing_boat_tone5"] = {
		names = {"rowboat_tone5"},
		codepoints = {128675, 127999},
	},
	["woman_rowing_boat_tone1"] = {
		names = {"woman_rowing_boat_light_skin_tone"},
		codepoints = {128675, 127995, 8205, 9792, 65039},
	},
	["woman_rowing_boat_tone2"] = {
		names = {"woman_rowing_boat_medium_light_skin_tone"},
		codepoints = {128675, 127996, 8205, 9792, 65039},
	},
	["woman_rowing_boat_tone3"] = {
		names = {"woman_rowing_boat_medium_skin_tone"},
		codepoints = {128675, 127997, 8205, 9792, 65039},
	},
	["woman_rowing_boat_tone4"] = {
		names = {"woman_rowing_boat_medium_dark_skin_tone"},
		codepoints = {128675, 127998, 8205, 9792, 65039},
	},
	["woman_rowing_boat_tone5"] = {
		names = {"woman_rowing_boat_dark_skin_tone"},
		codepoints = {128675, 127999, 8205, 9792, 65039},
	},
	["man_rowing_boat_tone1"] = {
		names = {"man_rowing_boat_light_skin_tone"},
		codepoints = {128675, 127995, 8205, 9794, 65039},
	},
	["man_rowing_boat_tone2"] = {
		names = {"man_rowing_boat_medium_light_skin_tone"},
		codepoints = {128675, 127996, 8205, 9794, 65039},
	},
	["man_rowing_boat_tone3"] = {
		names = {"man_rowing_boat_medium_skin_tone"},
		codepoints = {128675, 127997, 8205, 9794, 65039},
	},
	["man_rowing_boat_tone4"] = {
		names = {"man_rowing_boat_medium_dark_skin_tone"},
		codepoints = {128675, 127998, 8205, 9794, 65039},
	},
	["man_rowing_boat_tone5"] = {
		names = {"man_rowing_boat_dark_skin_tone"},
		codepoints = {128675, 127999, 8205, 9794, 65039},
	},
	["person_climbing_tone1"] = {
		names = {"person_climbing_light_skin_tone"},
		codepoints = {129495, 127995},
	},
	["person_climbing_tone2"] = {
		names = {"person_climbing_medium_light_skin_tone"},
		codepoints = {129495, 127996},
	},
	["person_climbing_tone3"] = {
		names = {"person_climbing_medium_skin_tone"},
		codepoints = {129495, 127997},
	},
	["person_climbing_tone4"] = {
		names = {"person_climbing_medium_dark_skin_tone"},
		codepoints = {129495, 127998},
	},
	["person_climbing_tone5"] = {
		names = {"person_climbing_dark_skin_tone"},
		codepoints = {129495, 127999},
	},
	["woman_climbing_tone1"] = {
		names = {"woman_climbing_light_skin_tone"},
		codepoints = {129495, 127995, 8205, 9792, 65039},
	},
	["woman_climbing_tone2"] = {
		names = {"woman_climbing_medium_light_skin_tone"},
		codepoints = {129495, 127996, 8205, 9792, 65039},
	},
	["woman_climbing_tone3"] = {
		names = {"woman_climbing_medium_skin_tone"},
		codepoints = {129495, 127997, 8205, 9792, 65039},
	},
	["woman_climbing_tone4"] = {
		names = {"woman_climbing_medium_dark_skin_tone"},
		codepoints = {129495, 127998, 8205, 9792, 65039},
	},
	["woman_climbing_tone5"] = {
		names = {"woman_climbing_dark_skin_tone"},
		codepoints = {129495, 127999, 8205, 9792, 65039},
	},
	["man_climbing_tone1"] = {
		names = {"man_climbing_light_skin_tone"},
		codepoints = {129495, 127995, 8205, 9794, 65039},
	},
	["man_climbing_tone2"] = {
		names = {"man_climbing_medium_light_skin_tone"},
		codepoints = {129495, 127996, 8205, 9794, 65039},
	},
	["man_climbing_tone3"] = {
		names = {"man_climbing_medium_skin_tone"},
		codepoints = {129495, 127997, 8205, 9794, 65039},
	},
	["man_climbing_tone4"] = {
		names = {"man_climbing_medium_dark_skin_tone"},
		codepoints = {129495, 127998, 8205, 9794, 65039},
	},
	["man_climbing_tone5"] = {
		names = {"man_climbing_dark_skin_tone"},
		codepoints = {129495, 127999, 8205, 9794, 65039},
	},
	["person_mountain_biking_tone1"] = {
		names = {"mountain_bicyclist_tone1"},
		codepoints = {128693, 127995},
	},
	["person_mountain_biking_tone2"] = {
		names = {"mountain_bicyclist_tone2"},
		codepoints = {128693, 127996},
	},
	["person_mountain_biking_tone3"] = {
		names = {"mountain_bicyclist_tone3"},
		codepoints = {128693, 127997},
	},
	["person_mountain_biking_tone4"] = {
		names = {"mountain_bicyclist_tone4"},
		codepoints = {128693, 127998},
	},
	["person_mountain_biking_tone5"] = {
		names = {"mountain_bicyclist_tone5"},
		codepoints = {128693, 127999},
	},
	["woman_mountain_biking_tone1"] = {
		names = {"woman_mountain_biking_light_skin_tone"},
		codepoints = {128693, 127995, 8205, 9792, 65039},
	},
	["woman_mountain_biking_tone2"] = {
		names = {"woman_mountain_biking_medium_light_skin_tone"},
		codepoints = {128693, 127996, 8205, 9792, 65039},
	},
	["woman_mountain_biking_tone3"] = {
		names = {"woman_mountain_biking_medium_skin_tone"},
		codepoints = {128693, 127997, 8205, 9792, 65039},
	},
	["woman_mountain_biking_tone4"] = {
		names = {"woman_mountain_biking_medium_dark_skin_tone"},
		codepoints = {128693, 127998, 8205, 9792, 65039},
	},
	["woman_mountain_biking_tone5"] = {
		names = {"woman_mountain_biking_dark_skin_tone"},
		codepoints = {128693, 127999, 8205, 9792, 65039},
	},
	["man_mountain_biking_tone1"] = {
		names = {"man_mountain_biking_light_skin_tone"},
		codepoints = {128693, 127995, 8205, 9794, 65039},
	},
	["man_mountain_biking_tone2"] = {
		names = {"man_mountain_biking_medium_light_skin_tone"},
		codepoints = {128693, 127996, 8205, 9794, 65039},
	},
	["man_mountain_biking_tone3"] = {
		names = {"man_mountain_biking_medium_skin_tone"},
		codepoints = {128693, 127997, 8205, 9794, 65039},
	},
	["man_mountain_biking_tone4"] = {
		names = {"man_mountain_biking_medium_dark_skin_tone"},
		codepoints = {128693, 127998, 8205, 9794, 65039},
	},
	["man_mountain_biking_tone5"] = {
		names = {"man_mountain_biking_dark_skin_tone"},
		codepoints = {128693, 127999, 8205, 9794, 65039},
	},
	["person_biking_tone1"] = {
		names = {"bicyclist_tone1"},
		codepoints = {128692, 127995},
	},
	["person_biking_tone2"] = {
		names = {"bicyclist_tone2"},
		codepoints = {128692, 127996},
	},
	["person_biking_tone3"] = {
		names = {"bicyclist_tone3"},
		codepoints = {128692, 127997},
	},
	["person_biking_tone4"] = {
		names = {"bicyclist_tone4"},
		codepoints = {128692, 127998},
	},
	["person_biking_tone5"] = {
		names = {"bicyclist_tone5"},
		codepoints = {128692, 127999},
	},
	["woman_biking_tone1"] = {
		names = {"woman_biking_light_skin_tone"},
		codepoints = {128692, 127995, 8205, 9792, 65039},
	},
	["woman_biking_tone2"] = {
		names = {"woman_biking_medium_light_skin_tone"},
		codepoints = {128692, 127996, 8205, 9792, 65039},
	},
	["woman_biking_tone3"] = {
		names = {"woman_biking_medium_skin_tone"},
		codepoints = {128692, 127997, 8205, 9792, 65039},
	},
	["woman_biking_tone4"] = {
		names = {"woman_biking_medium_dark_skin_tone"},
		codepoints = {128692, 127998, 8205, 9792, 65039},
	},
	["woman_biking_tone5"] = {
		names = {"woman_biking_dark_skin_tone"},
		codepoints = {128692, 127999, 8205, 9792, 65039},
	},
	["man_biking_tone1"] = {
		names = {"man_biking_light_skin_tone"},
		codepoints = {128692, 127995, 8205, 9794, 65039},
	},
	["man_biking_tone2"] = {
		names = {"man_biking_medium_light_skin_tone"},
		codepoints = {128692, 127996, 8205, 9794, 65039},
	},
	["man_biking_tone3"] = {
		names = {"man_biking_medium_skin_tone"},
		codepoints = {128692, 127997, 8205, 9794, 65039},
	},
	["man_biking_tone4"] = {
		names = {"man_biking_medium_dark_skin_tone"},
		codepoints = {128692, 127998, 8205, 9794, 65039},
	},
	["man_biking_tone5"] = {
		names = {"man_biking_dark_skin_tone"},
		codepoints = {128692, 127999, 8205, 9794, 65039},
	},
	["person_juggling_tone1"] = {
		names = {"juggling_tone1", "juggler_tone1"},
		codepoints = {129337, 127995},
	},
	["person_juggling_tone2"] = {
		names = {"juggling_tone2", "juggler_tone2"},
		codepoints = {129337, 127996},
	},
	["person_juggling_tone3"] = {
		names = {"juggling_tone3", "juggler_tone3"},
		codepoints = {129337, 127997},
	},
	["person_juggling_tone4"] = {
		names = {"juggling_tone4", "juggler_tone4"},
		codepoints = {129337, 127998},
	},
	["person_juggling_tone5"] = {
		names = {"juggling_tone5", "juggler_tone5"},
		codepoints = {129337, 127999},
	},
	["woman_juggling_tone1"] = {
		names = {"woman_juggling_light_skin_tone"},
		codepoints = {129337, 127995, 8205, 9792, 65039},
	},
	["woman_juggling_tone2"] = {
		names = {"woman_juggling_medium_light_skin_tone"},
		codepoints = {129337, 127996, 8205, 9792, 65039},
	},
	["woman_juggling_tone3"] = {
		names = {"woman_juggling_medium_skin_tone"},
		codepoints = {129337, 127997, 8205, 9792, 65039},
	},
	["woman_juggling_tone4"] = {
		names = {"woman_juggling_medium_dark_skin_tone"},
		codepoints = {129337, 127998, 8205, 9792, 65039},
	},
	["woman_juggling_tone5"] = {
		names = {"woman_juggling_dark_skin_tone"},
		codepoints = {129337, 127999, 8205, 9792, 65039},
	},
	["man_juggling_tone1"] = {
		names = {"man_juggling_light_skin_tone"},
		codepoints = {129337, 127995, 8205, 9794, 65039},
	},
	["man_juggling_tone2"] = {
		names = {"man_juggling_medium_light_skin_tone"},
		codepoints = {129337, 127996, 8205, 9794, 65039},
	},
	["man_juggling_tone3"] = {
		names = {"man_juggling_medium_skin_tone"},
		codepoints = {129337, 127997, 8205, 9794, 65039},
	},
	["man_juggling_tone4"] = {
		names = {"man_juggling_medium_dark_skin_tone"},
		codepoints = {129337, 127998, 8205, 9794, 65039},
	},
	["man_juggling_tone5"] = {
		names = {"man_juggling_dark_skin_tone"},
		codepoints = {129337, 127999, 8205, 9794, 65039},
	},
	["bath_tone1"] = {
		names = {},
		codepoints = {128704, 127995},
	},
	["bath_tone2"] = {
		names = {},
		codepoints = {128704, 127996},
	},
	["bath_tone3"] = {
		names = {},
		codepoints = {128704, 127997},
	},
	["bath_tone4"] = {
		names = {},
		codepoints = {128704, 127998},
	},
	["bath_tone5"] = {
		names = {},
		codepoints = {128704, 127999},
	},
	["person_in_bed_tone1"] = {
		names = {"person_in_bed_light_skin_tone"},
		codepoints = {128716, 127995},
	},
	["person_in_bed_tone2"] = {
		names = {"person_in_bed_medium_light_skin_tone"},
		codepoints = {128716, 127996},
	},
	["person_in_bed_tone3"] = {
		names = {"person_in_bed_medium_skin_tone"},
		codepoints = {128716, 127997},
	},
	["person_in_bed_tone4"] = {
		names = {"person_in_bed_medium_dark_skin_tone"},
		codepoints = {128716, 127998},
	},
	["person_in_bed_tone5"] = {
		names = {"person_in_bed_dark_skin_tone"},
		codepoints = {128716, 127999},
	},

	--[[ probably false positives
	["skin-tone-1"] = {
		names = {},
		codepoints = {127995},
	},
	["skin-tone-2"] = {
		names = {},
		codepoints = {127996},
	},
	["skin-tone-3"] = {
		names = {},
		codepoints = {127997},
	},
	["skin-tone-4"] = {
		names = {},
		codepoints = {127998},
	},
	["skin-tone-5"] = {
		names = {},
		codepoints = {127999},
	},
	--]]
}
processEmojis()

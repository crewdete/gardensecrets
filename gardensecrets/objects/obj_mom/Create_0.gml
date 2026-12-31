// A MÃE. As falas dela ficam no script scr_story.
event_inherited();
dir_sprite = [spr_mom_right, spr_mom_up, spr_mom_left, spr_mom_down];

// Na frente da casa ela só aparece na chegada
if (room == rm_front && story_done("arrival")) {
	instance_destroy();
}

has_news = function() {
	return room == rm_house && !story_done("mom_day1");
}

talk = function() {
	if (story_done("mom_day1")) {
		dialogue_start(story_mom_day1_again());
	} else {
		dialogue_start(story_mom_day1(), function() {
			story_set("mom_day1");
		});
	}
}

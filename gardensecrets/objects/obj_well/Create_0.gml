// O POÇO, tapado com tábuas. É filho do obj_npc só pra dar pra "conversar" com espaço.
event_inherited();
depth = 60;
arrow_x = 18;             // no meio dos braços

has_news = function() {
	return !story_done("well");
}

talk = function() {
	if (story_done("well")) {
		dialogue_start(story_well_again());
	} else {
		dialogue_start(story_well(), function() {
			story_set("well");
		});
	}
}

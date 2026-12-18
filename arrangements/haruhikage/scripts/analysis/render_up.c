#include <fluidsynth.h>
#include <assert.h>
#include <stdio.h>
int main(int argc,char **argv){
 const char *drivers[]={"file",NULL};
 assert(fluid_audio_driver_register(drivers)==FLUID_OK);
 fluid_settings_t *s=new_fluid_settings();
 fluid_settings_setstr(s,"audio.file.format","float");
 fluid_settings_setstr(s,"audio.file.name","build/haruhikage/analysis/midi30_up_float.wav");
 fluid_settings_setstr(s,"player.timing-source","sample");
 fluid_synth_t *sy=new_fluid_synth(s);
 assert(fluid_synth_sfload(sy,"/usr/share/mscore-4.7/sound/MS Basic.sf3",1)>=0);
 fluid_player_t *p=new_fluid_player(sy);
 assert(fluid_player_add(p,argv[1])==FLUID_OK);
 fluid_file_renderer_t *r=new_fluid_file_renderer(sy);
 assert(r);
 assert(fluid_player_play(p)==FLUID_OK);
 for(int i=0;i<30000 && fluid_player_get_status(p)==FLUID_PLAYER_PLAYING;i++) assert(fluid_file_renderer_process_block(r)==FLUID_OK);
 printf("ticks=%d, tempo=%d\n",fluid_player_get_total_ticks(p),fluid_player_get_midi_tempo(p));
 delete_fluid_file_renderer(r);
 delete_fluid_player(p);
 delete_fluid_synth(sy);
 delete_fluid_settings(s);
}

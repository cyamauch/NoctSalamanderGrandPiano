#!/bin/sh

get_ffmpeg_seek_opt()
{
  echo $1 | awk '{ if (0 <= $1) { printf("atrim=start_sample=%d\n",$1); } else { printf("adelay=%dS:all=1\n",(-1)*$1); } }'
}

get_wav_tune_param()
{

  TUNED_TXT="$1"

  # e.g., C4
  NOTE_NAME=$2

  # How to get param in $TUNED_TXT: 1 or 2
  # For example:
  # C4 a,b
  # 1 ... get a
  # 2 ... get b
  ARG_ID=$3

  cat $TUNED_TXT | tr -d '\r' | awk '{ \
    if ( substr($1,1,1) != "#" ) { \
      if ( $1 == "ALL" ) { \
        prm0 = $2; \
      } \
      else if ( $1 == "'$NOTE_NAME'" ) { \
        split($2,ARR,","); \
        if ( length(ARR) < 2 ) { \
          prm1 = ARR[1]; \
        } else { \
          prm1 = ARR['$ARG_ID']; \
        } \
        if ( prm1 == "-" || prm1 == "" ) { \
          printf("\n"); \
        } else { \
          printf("%g\n",prm0+prm1); \
        } \
      } \
    } \
  }'

}

get_asetrate_arg()
{
  # $1 ... FS_SRC
  # $2 ... TUNE_BY_SCALE
  # $3 ... TUNE_BY_CENT_ALL
  # $4 ... TUNE_BY_CENT
  echo $1 $2 $3 $4 | awk '{printf("asetrate=%g\n",($1) * 2.0^((100.0 * ($2) + (($3)+($4)))/1200.0));}'
}


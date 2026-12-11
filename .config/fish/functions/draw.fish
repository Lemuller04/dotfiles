function draw --wraps='mpv --shuffle ~/launch-codes/images/reference-pose/full-body/ --msg-level=all=status | tee -a ~/drawing_log.txt' --description 'alias draw=mpv --shuffle ~/launch-codes/images/reference-pose/full-body/ --msg-level=all=status | tee -a ~/drawing_log.txt'
    mpv --shuffle ~/launch-codes/images/reference-pose/full-body/ --msg-level=all=status | tee -a ~/drawing_log.txt $argv
end

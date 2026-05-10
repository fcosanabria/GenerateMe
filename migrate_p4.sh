#!/bin/bash
cd /home/fsanabria/GenerateMe

# Files with dynamic size(neww, newh) or size(neww,newh) in setup()
FILES=(
  "blendimages/blendimages.pde"
  "composite_video_simulator/composite_video_simulator.pde"
  "cutsort/cutsort.pde"
  "decayscreen/decayscreen.pde"
  "decompose_paint/decompose_paint.pde"
  "distorter/distorter.pde"
  "drawing_generative/drawing_generative.pde"
  "drawing_strokes/drawing_strokes.pde"
  "fm/fm.pde"
  "fractalify/fractalify.pde"
  "imagelens/imagelens.pde"
  "imageslicer/imageslicer.pde"
  "lz77_images/lz77_images.pde"
  "median_filter/median_filter.pde"
  "mirrorimage/mirrorimage.pde"
  "pixeldrifter/pixeldrifter.pde"
  "pix2line/pix2line.pde"
  "pngglitch/pngglitch.pde"
  "slitscan/slitscan.pde"
  "TEMPLATE/TEMPLATE.pde"
  "threadraw/threadraw.pde"
  "ultimateSort/ultimateSort.pde"
  "watmap/watmap.pde"
  "wavelets/wavelets.pde"
  "wrongqsort/wrongqsort.pde"
  "wzipprocess2/wzipprocess2.pde"
)

for f in "${FILES[@]}"; do
  # Replace size(neww, newh) and size(neww,newh) with surface.setSize(neww, newh)
  sed -i 's/  size(neww, newh);/  surface.setSize(neww, newh);/g' "$f"
  sed -i 's/  size(neww,newh);/  surface.setSize(neww, newh);/g' "$f"
  echo "Processed: $f"
done

# Special: shufflestream - size(img.width,img.height)
sed -i 's/    size(img.width,img.height);/    surface.setSize(img.width, img.height);/g' "shufflestream/shufflestream.pde"
echo "Processed: shufflestream/shufflestream.pde"

# Special: imsyntex - size(OW, OH) and frameRate=1000
sed -i 's/  size(OW, OH);/  surface.setSize(OW, OH);/g' "imsyntex/imsyntex.pde"
sed -i 's/  frameRate=1000;/  frameRate(1000);/g' "imsyntex/imsyntex.pde"
echo "Processed: imsyntex/imsyntex.pde"

echo "Done."

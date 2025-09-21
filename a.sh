sudo mkdir -p /opt/rocm

curl -sL "https://therock-nightly-tarball.s3.amazonaws.com/therock-dist-linux-gfx1151-7.0.0rc20250917.tar.gz" | sudo tar --use-compress-program=gzip -xf - -C /opt/rocm --strip-components=1
        
vironment variables for this step and subsequent steps
        echo "HIP_PATH=/opt/rocm" >> $GITHUB_ENV
        echo "ROCM_PATH=/opt/rocm" >> $GITHUB_ENV
        echo "HIP_PLATFORM=amd" >> $GITHUB_ENV
        echo "HIP_CLANG_PATH=/opt/rocm/llvm/bin" >> $GITHUB_ENV
        echo "HIP_INCLUDE_PATH=/opt/rocm/include" >> $GITHUB_ENV
        echo "HIP_LIB_PATH=/opt/rocm/lib" >> $GITHUB_ENV
        echo "HIP_DEVICE_LIB_PATH=/opt/rocm/lib/llvm/amdgcn/bitcode" >> $GITHUB_ENV
        
        

usermod -a -G render,video $LOGNAME

export LD_LIBRARY_PATH=/opt/rocm/lib:/opt/rocm/lib64:/opt/rocm/llvm/lib	
export LIBRARY_PATH=/opt/rocm/lib:/opt/rocm/lib64:$LIBRARY_PATH
export PATH=/opt/rocm/bin:/opt/rocm/llvm/bin:$PATH
export CPATH=/opt/rocm/include:$CPATH

echo "export HSA_OVERRIDE_GFX_VERSION=11.5.1" >> ~/.profile

python -m pip install \
  --index-url https://rocm.nightlies.amd.com/v2/gfx1151/ \
  --pre torch torchaudio torchvision


 PYTORCH_ROCM_ARCH="gfx1151" HIP_VISIBLE_DEVICES=0 python3 m.py 

HSA_OVERRIDE_GFX_VERSION=11.5.1 PYTORCH_ROCM_ARCH="gfx1151" HIP_VISIBLE_DEVICES=1 python3 -m kokoro --text "The sky above the port was the color of television, tuned to a < to a dead channel." -o file.wav --debug

#!/usr/bin/env sh
# set -x
NAME=bitmagnet 
SRC="." 
mkdir -p release
go mod vendor
CGO_ENABLED=0 GOOS=darwin GOARCH=amd64 go build   -mod=vendor -o release/${NAME}_darwin_amd64 ${SRC}               
CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build    -mod=vendor -o release/${NAME}_linux_amd64 ${SRC}                        
CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build    -mod=vendor -o release/${NAME}_linux_arm64 ${SRC}                 

pushd release
upx *
for entry in *
do
  echo "Packing : ${entry%.*}.tar.xz"
  COPYFILE_DISABLE=1 tar cvfJ ${entry%.*}.tar.xz $entry && rm $entry
done
popd

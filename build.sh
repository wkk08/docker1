set -ex

if [ ! -n "$1" ]; then
	    VER=`git tag | grep -v "v" | tail -n 1 |  python3 -c "import sys; vers = sys.stdin.readline().strip().split('.'); print('.'.join([*vers[:2], str(int(vers[2])+1)]))"`
    else
	        VER="$1"
fi
git tag $VER
git push -u origin ${VER}

docker build -t crpi-abkieacyw5lrxnsl.cn-hangzhou.personal.cr.aliyuncs.com/test-psweb/psweb/demo_fe:$VER .
docker push crpi-abkieacyw5lrxnsl.cn-hangzhou.personal.cr.aliyuncs.com/test-psweb/psweb/demo_fe:$VER
echo crpi-abkieacyw5lrxnsl.cn-hangzhou.personal.cr.aliyuncs.com/test-psweb/psweb/demo_fe:$VER


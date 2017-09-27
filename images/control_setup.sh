#!/bin/bash
SCRIPT_DIR=$(cd $(dirname $0);pwd)
export PROXY='http://xxx.xxx.xxx.xxx:xxxx'
if [ -n "PROXY" ]; then
  echo proxy=${PROXY} >> /etc/yum.conf
  export http_proxy=${PROXY}
  export https_proxy=${PROXY}
  export HTTP_PROXY=${PROXY}
  export HTTPS_PROXY=${PROXY}
fi
yum install -y bzip2 gcc gcc-c++ git glibc-headers libffi-devel libyaml-devel openssl-devel python-devel readline readline-devel sqlite-devel zlib zlib-devel
curl -kL https://bootstrap.pypa.io/get-pip.py | python
pip install wheel==0.29.0 --upgrade
pip install paramiko==2.0.2 --upgrade
pip install pywinrm==0.1.1 --upgrade
pip install Jinja2==2.8 --upgrade
pip install PyYAML==3.12 --upgrade
pip install setuptools==28.6.1 --upgrade
pip install pycrypto==2.6.1 --upgrade
if [ -n "PROXY" ]; then
  git config --global http.proxy ${PROXY}
  git config --global https.proxy ${PROXY}
fi
git clone https://github.com/ansible/ansible.git ${SCRIPT_DIR}/Ansible
git clone https://github.com/sstephenson/rbenv.git ${SCRIPT_DIR}/.rbenv
git clone https://github.com/sstephenson/ruby-build.git ${SCRIPT_DIR}/.rbenv/plugins/ruby-build
PATH_DIR=${SCRIPT_DIR}/.rbenv/bin:${SCRIPT_DIR}/.rbenv/shims
export PATH=${PATH}:${PATH_DIR}
rbenv install 2.3.0
rbenv rehash
rbenv global 2.3.0
gem install serverspec -v 2.37.0
gem install activesupport -v 5.0.0.1
gem install winrm -v 1.8.0
gem install httpclient -v 2.8.2.4
gem install pry
cd ${SCRIPT_DIR}/Ansible
git checkout -b v2.0.0.1-1  refs/tags/v2.0.0.1-1
git submodule update --init --recursive
sed -e "s/rm -r /rm -rf /g" ${SCRIPT_DIR}/Ansible/hacking/env-setup -i
echo "export PATH=\$PATH:${PATH_DIR}" >> ${HOME}/.bash_profile
echo "source ${SCRIPT_DIR}/Ansible/hacking/env-setup > /dev/null 2>&1" >> ${HOME}/.bash_profile

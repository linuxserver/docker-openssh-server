#! /bin/bash

# selection menu
echo "Please select your key type to generate"
printf "1.) ed25519\n2.) rsa\n3.) ecdsa\n4.) mldsa44-ed25519\n[default ecdsa]:"
read -r opt
case $opt in
    "ed25519"|1) TYPE="ed25519";;
    "rsa"|2) TYPE="rsa";;
    "ecdsa"|3) TYPE="ecdsa" BITS="-b 521";;
    "mldsa44-ed25519"|4) TYPE="mldsa44-ed25519";;
    *) echo "blank or unknown option choosing ecdsa" && TYPE="ecdsa";;
esac
# rsa bit selection
if [[ "$TYPE" == "rsa" ]]; then
    echo "Please select RSA bits"
    printf "1.) 4096\n2.) 2048\n3.) 1024\n[default 4096]:"
    read -r opt
    case $opt in
        4096|1) BITS="-b 4096";;
        2048|2) BITS="-b 2048";;
        *) echo "blank or unknown option choosing 4096" && BITS="-b 4096";;
    esac
fi

if [[ "$TYPE" == "ecdsa" ]]; then
    echo "Please select ecdsa curve"
    printf "1.) 384\n2.) 512\n[default 512]:"
    read -r opt
    case $opt in
        384|1) BITS="-b 384";;
        521|2) BITS="-b 521";;
        *) echo "blank or unknown option choosing 521" && BITS="521";;
    esac
fi

# key generation
echo ""
echo "YOUR KEYS ARE BELOW. PLEASE TAKE A COPY OF THEM AS THEY WILL NOT PERSIST ONCE THIS TERMINAL IS CLOSED."
echo ""
echo /tmp/stderr{,.pub} | xargs -n 1 ln -sf /dev/stderr && yes | ssh-keygen -t ${TYPE} ${BITS} -N '' -qf /tmp/stderr > /dev/null

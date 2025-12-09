#!/bin/bash

if [ ! "${USER}" == "deploy" ]; then
    echo "Run as deploy, bye"
    exit 0
fi

echo "Deploy user check success"

mkdir ~/bin

cat <<EOF > ~/bin/ga
#!/bin/bash

if [ "\${1}" == "" ]; then
    echo "Specify a file to add"
    exit
fi

if [ ! -e \${1} ]; then
    echo "Could not find file \${1}"
    exit
fi

git add \${1}
echo "done"

EOF


cat <<EOF > ~/bin/gb
#!/bin/bash

git fetch

if [ "\${1}" == "" ]; then
    git branch -a
else
    git switch \${1}
    if [ \$? -ne 0 ]; then
        echo -n "Create new branch, \${1} y/[n]? "
        read response
        if [ "\${response}" == "y" ]; then
            echo "Creating new branch ${1}"
            git branch \${1}
            git switch \${1}
            git branch -a
            exit
        else
            echo "Nothing done, bye"
            exit
        fi
    else
        git branch -a
    fi
fi

EOF


cat <<EOF > ~/bin/gclean
echo -n "WARNING: All changes will be lost y/[n]? "
read response
if [ "\${response}" == "y" ]; then
    git reset --hard && git clean -f
    echo "done"
else 
    echo "Nothing done. bye"
fi

EOF


cat <<EOF > ~/bin/gd
#!/bin/bash

if [ "\${1}" == "" ]; then
    echo "Specify a file to diff"
    exit
fi

if [ ! -e \${1} ]; then
    echo "Could not find file \${1}"
    exit
fi

git diff \${1}
echo "done"

EOF


cat <<EOF > ~/bin/gc
#!/bin/bash

if [ "\${1}" == "" ]; then
    comment=`git log -1 | tail -n 1`
    comment=`echo \${comment}`
    echo -n "Commit with comment \"\${comment}\" y/[n]? "
    read response
    if [ "\${response}" == "y" ]; then
        git commit -m "\${comment}"
        git push
    else
        echo "Nothing done. bye"
    fi
    exit
fi

echo -n "Commit with comment \"\${1}\" y/[n]? "
read response
if [ "${response}" == "y" ]; then
    git commit -m "\${1}"
    git push
    echo "done"
else
    echo "Nothing done. bye"
fi

EOF


cat <<EOF > ~/bin/gclone
#!/bin/bash

pwd=`pwd`
cd /src/github/egalitarias
git clone git@github.com:Egalitarias/\${1}.git
cd "${pwd}"
EOF


cat <<EOF > ~/bin/gl
#!/bin/bash

git log -3
EOF


cat <<EOF > ~/bin/greset
echo -n "Soft reset last commit y/[n]? "
read response
if [ "\${response}" == "y" ]; then
    git reset --soft HEAD~1 
    echo "done"
else 
    echo "Nothing done. bye"
fi

EOF


cat <<EOF > ~/bin/gr
#!/bin/bash

if [ "\${1}" == "" ]; then
    echo "Specify a file to restore (unstage)"
    exit
fi

if [ ! -e \${1} ]; then
    echo "Could not find file \${1}"
    exit
fi

echo -n "Restore \${1} y/[n]? "
read response
if [ "\${response}" == "y" ]; then
    git restore --staged \${1}
    echo "done"
else
    echo "Nothing done. bye"
fi

EOF


cat <<EOF > ~/bin/gs
#!/bin/bash

git status

EOF

cat <<EOF > ~/bin/gu
#!/bin/bash

if [ "\${1}" == "" ]; then
    echo "Specify a file to undo (checkout)"
    exit
fi

if [ ! -e \${1} ]; then
    echo "Could not find file \${1}"
    exit
fi

echo -n "Undo \${1} y/[n]? "
read response
if [ "\${response}" == "y" ]; then
    git restore --staged \${1}
    git checkout \${1}
    echo "done"
else
    echo "Nothing done. bye"
fi

EOF

chmod +x ~/bin/ga
chmod +x ~/bin/gb
chmod +x ~/bin/gc
chmod +x ~/bin/gclone
chmod +x ~/bin/gclean
chmod +x ~/bin/gd
chmod +x ~/bin/gl
chmod +x ~/bin/greset
chmod +x ~/bin/gr
chmod +x ~/bin/gs
chmod +x ~/bin/gu
echo "export PATH=~/bin:${PATH}" >> ~/.bashrc


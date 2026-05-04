if status is-interactive
    # Commands to run in interactive sessions can go here
end

function xopp-to-pdf
    xournalpp $argv[1] --create-img output.png
    ssh -o ControlMaster=yes \
        -o ControlPath=~/.ssh/control-%r@%h:%p \
        -o ControlPersist=10m \
        evan@samba.tims -N &

    scp -o ControlPath=~/.ssh/control-%r@%h:%p *png evan@samba.tims:./
    rm *.png

    ssh -o ControlPath=~/.ssh/control-%r@%h:%p evan@samba.tims "python3 imgToTex.py"
    scp -o ControlPath=~/.ssh/control-%r@%h:%p evan@samba.tims:~/out.md ./$argv[1].md
    scp -o ControlPath=~/.ssh/control-%r@%h:%p evan@samba.tims:~/out.pdf ./$argv[1].pdf
end

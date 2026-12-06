function reboot-windows --description 'Reboot straight into Windows Boot Manager once'
    set -l entry (efibootmgr | string match -rg '^Boot([0-9A-F]{4})\*? Windows Boot Manager')
    or begin
        echo 'Windows Boot Manager entry not found' >&2
        return 1
    end
    sudo efibootmgr -q -n $entry; and systemctl reboot
end

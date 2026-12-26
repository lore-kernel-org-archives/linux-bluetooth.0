Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262915;
	b=RkIRZFkMsQaDUQlGHANPmuITcP0kePtCMgrzFzjiw5VUl6V6tQpLfMQleIYKMirgkWH0
	 vkuuuRaIf2laM4L2UZUsVLqFYEJNux+i76Umyp5QLPa0GHRAbJZQBbsgp8EbHOLwcvf0M
	 Bxl2PAAPFLkOHGYAHdIE9OzcmJxq3f+7zPJRDmgFyZ7iXgmJswndr6y3y0T8nUUnt2n6b
	 rUrubveuLw7+xVyw9D+86yZl60EMRZjdnH/3eu423GkFGkKxm8sR5JIX54vBzAVacvned
	 jD1FzpbKsrtGH/l8umiT0O9dCYyZIWmH2Z4+EzHrlimW44RfaX1ZmbpzgHPVDROsYWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262915;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=nEK6MO1CcZoQBaf9dTW6dNGT/7W69THQ/76ajEq2ofo=;
	b=T7YEFi8fkWv1BKLxys5By/+eaOYHq+/3M6iLJMGgKb5bOhDM5E9MC6eiQCzadNuAD4Jc
	 +tYSk1mnsJ/CsA/foWnBiOqw1jYr7bQJybPM0gJ26NNqtuTvj54RbTcVHJtBb37tROjSy
	 r/SgpFLmda8HyT9xXn2WftEyeO1wzVRUbeLSnxPYotERB6m1aKIzCRnJG/4gv6dQ3dvzw
	 Cqu99Lne0YgN3xL5BIM9A5jgu5WfbfH7K0vAIrgVATEuxCIRHnJXT8W9uSH9G+sG1yBXc
	 d8zZCQI1OVzcHaj9rOrzziJZwGiNoXfadalD9JCcfKMjMOCTQKhDDEe/Yj5F7Xxe1KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC93606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 05:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-58688320465so4652971b6e.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 21:28:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262914; x=1798867714;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nEK6MO1CcZoQBaf9dTW6dNGT/7W69THQ/76ajEq2ofo=;
        b=uLEg+Ru2NtD2qXsshXn34lFXcZS4RpJlTUM4TPkMisURmBLoSmdiny5AsiXGoCddsH
         ecnp2LWvjU3FKvPedy628Ha3CpjBFZX+nrFtLqyFqQUAjphAma+46oXB4a0t1uXf0nW+
         icDgEcQMc+/PwddrCivlrPUckCnnQbaQogRC6VF5Og0cMai/T1bnX2t4FadXDeAA6p64
         hs0ynp6xiwnMmBL9ZMHmOtnmrOpTQeG1Nrc4ogsmlmt1WN0K19zu/A9UPF4iMD2ferlh
         og+ZGlGxvy0imzLLhkozA04VgO9iIE2HOKDzLNVy1eTNnaWQC/8WmTf6zzdcHRbiChHy
         SWAg==
X-Forwarded-Encrypted: i=1; AL+hErFWH8V7r2dIm+Up/tF0QexilOLHPZYgmp18r/WYgJnpvqU6kRg5e4/xqZW1LO+fv54miJev+kUSx4ceQuDWVRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJUdZ9n1fdWbdkoPtm/qANZQECq+zbwu9GzJy8An/NtoLO5t+Z
	i/77QkuOUeAN1ROgs4zyhmAQzFbdzcuoe8P0MGt4b+EeylJ+6tVGbY40xDOwxWBWQdSrh729zeL
	4k2ce16yGWARcu5+1ZFvPogVkwU+TthCXpAaxJwzpxYjhDr+SEij+snWYdCM=
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:19a9:b0:573:b33c:1e6a with SMTP id
 5614622812f47-5899d7b201dmr11617671b6e.12.1798262913944; Fri, 25 Dec 2026
 21:28:33 -0800 (PST)
Date: Fri, 25 Dec 2026 21:28:33 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2f5081.cb0b2b3a.6cf20.005f.GAE@google.com>
Subject: [syzbot] [bluetooth?] possible deadlock in l2cap_sock_release
From: syzbot <syzbot+9e95d1dea5e9b90e04ab@syzkaller.appspotmail.com>
To: elver@google.com, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, luiz.dentz@gmail.com, luiz.von.dentz@intel.com, 
	marcel@holtmann.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=17a5b753580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=39b9a3d735fff91e
dashboard link: https://syzkaller.appspot.com/bug?extid=9e95d1dea5e9b90e04ab
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=1065b753580000

The issue was bisected by AI to:

commit b66774b48dd98f07254951f74ea6f513efe7ff8b
Author: Marco Elver <elver@google.com>
Date:   Fri Jun 5 14:23:35 2026 +0000

    Bluetooth: L2CAP: Fix UAF in channel timeout by holding conn ref

reasoning:      https://syzkaller.appspot.com/ai_job?id=692ec402-ee2c-40a7-a8e3-d9bbd4a6734c

AI-generated root cause summary:
Lockdep reports a theoretical circular locking dependency between the L2CAP
parent socket lock (`sk_lock-AF_BLUETOOTH-BTPROTO_L2CAP/2`) and the HCI
workqueue completion map (`(wq_completion)hci5#2`). In `l2cap_sock_release()` ->
`l2cap_sock_cleanup_listen()`, calling `l2cap_chan_put()` while holding the
parent socket lock can drop the final reference chain (`l2cap_chan` ->
`l2cap_conn` -> `hci_conn` -> `hci_dev`) and synchronously invoke
`hci_release_dev()` -> `destroy_workqueue(hdev->workqueue)`.
`destroy_workqueue()` calls `drain_workqueue()` -> `__flush_workqueue()` ->
`touch_wq_lockdep_map()`, which unconditionally records a lock acquisition on
the workqueue completion map, closing the cycle with the established
`hdev->workqueue` -> `hdev->cmd_work` -> `hdev->lock` -> `conn->lock` ->
`chan->lock` -> `sk_lock` order. Because `hci_unregister_dev()` holds a
reference to `hdev` until after it has permanently disabled and flushed
`hdev->cmd_work` (and other device works) and closed the device,
`hci_release_dev()` cannot actually wait on `hdev->cmd_work` at runtime, making
this a lockdep false positive caused by destroying `hdev->workqueue` during
final `hdev` teardown while an upper-layer lock is held.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=9e95d1dea5e9b90e04ab

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+9e95d1dea5e9b90e04ab@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: b66774b48dd9 ("Bluetooth: L2CAP: Fix UAF in channel timeout by holding conn ref")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz-executor305/6033 is trying to acquire lock:
ffff88807db11948 ((wq_completion)hci0#2){+.+.}-{0:0}, at: touch_wq_lockdep_map+0x9c/0x1c0 kernel/workqueue.c:4300

but task is already holding lock:
ffff888032ea1260 (sk_lock-AF_BLUETOOTH-BTPROTO_L2CAP/2){+.+.}-{0:0}, at: l2cap_sock_release+0x61/0x280 net/bluetooth/l2cap_sock.c:1614

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #5 (sk_lock-AF_BLUETOOTH-BTPROTO_L2CAP/2){+.+.}-{0:0}:
       lock_acquire kernel/locking/lockdep.c:5941 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5898
       lock_sock_nested+0x41/0xf0 net/core/sock.c:3927
       l2cap_sock_teardown_cb+0xa4/0x550 net/bluetooth/l2cap_sock.c:1826
       __l2cap_chan_close+0x4d4/0xae0 net/bluetooth/l2cap_core.c:949
       l2cap_chan_close_unlocked+0x28/0x140 net/bluetooth/l2cap_core.c:996
       l2cap_sock_shutdown+0x2fb/0x1040 net/bluetooth/l2cap_sock.c:1579
       l2cap_sock_release+0x8d/0x280 net/bluetooth/l2cap_sock.c:1620
       __sock_release+0xb3/0x260 net/socket.c:733
       sock_close+0x1c/0x30 net/socket.c:1527
       __fput+0x3fb/0xb50 fs/file_table.c:512
       fput_close_sync+0x118/0x250 fs/file_table.c:618
       filp_close_sync+0x75/0xa0 fs/open.c:1632
       __do_sys_close fs/open.c:1655 [inline]
       __se_sys_close fs/open.c:1642 [inline]
       __x64_sys_close+0x81/0x110 fs/open.c:1642
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #4 (&chan->lock#2/2){+.+.}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5941 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5898
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       l2cap_chan_lock include/net/bluetooth/l2cap.h:866 [inline]
       l2cap_connect_cfm+0x4b3/0xf60 net/bluetooth/l2cap_core.c:8249
       hci_connect_cfm include/net/bluetooth/hci_core.h:2319 [inline]
       le_conn_complete_evt+0x1f68/0x2660 net/bluetooth/hci_event.c:6601
       hci_le_conn_complete_evt+0x23c/0x3a0 net/bluetooth/hci_event.c:6660
       hci_le_meta_evt+0x34a/0x5f0 net/bluetooth/hci_event.c:8585
       hci_event_func net/bluetooth/hci_event.c:8863 [inline]
       hci_event_packet+0x51c/0xcd0 net/bluetooth/hci_event.c:8917
       hci_rx_work+0x6ea/0x10c0 net/bluetooth/hci_core.c:4327
       process_one_work+0xaeb/0x1b20 kernel/workqueue.c:3522
       process_scheduled_works kernel/workqueue.c:3606 [inline]
       worker_thread+0x5ef/0xe50 kernel/workqueue.c:3687
       kthread+0x373/0x450 kernel/kthread.c:436
       ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #3 (_T->lock#5){+.+.}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5941 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5898
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       l2cap_chan_connect+0x86d/0x2430 net/bluetooth/l2cap_core.c:8036
       l2cap_sock_connect+0x37a/0x770 net/bluetooth/l2cap_sock.c:266
       connect_socket net/socket.c:2141 [inline]
       connect_socket net/socket.c:2131 [inline]
       __sys_connect_file+0x14d/0x1b0 net/socket.c:2166
       __sys_connect+0x141/0x170 net/socket.c:2183
       __do_sys_connect net/socket.c:2189 [inline]
       __se_sys_connect net/socket.c:2186 [inline]
       __x64_sys_connect+0x72/0xb0 net/socket.c:2186
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #2 (&hdev->lock){+.+.}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5941 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5898
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       hci_send_cmd_sync net/bluetooth/hci_core.c:4366 [inline]
       hci_cmd_work+0x1be/0x990 net/bluetooth/hci_core.c:4415
       process_one_work+0xaeb/0x1b20 kernel/workqueue.c:3522
       process_scheduled_works kernel/workqueue.c:3606 [inline]
       worker_thread+0x5ef/0xe50 kernel/workqueue.c:3687
       kthread+0x373/0x450 kernel/kthread.c:436
       ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #1 ((work_completion)(&hdev->cmd_work)){+.+.}-{0:0}:
       lock_acquire kernel/locking/lockdep.c:5941 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5898
       process_one_work+0xa56/0x1b20 kernel/workqueue.c:3498
       process_scheduled_works kernel/workqueue.c:3606 [inline]
       worker_thread+0x5ef/0xe50 kernel/workqueue.c:3687
       kthread+0x373/0x450 kernel/kthread.c:436
       ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #0 ((wq_completion)hci0#2){+.+.}-{0:0}:
       check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x1518/0x1f30 kernel/locking/lockdep.c:5284
       lock_acquire kernel/locking/lockdep.c:5941 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5898
       touch_wq_lockdep_map+0xad/0x1c0 kernel/workqueue.c:4300
       __flush_workqueue+0x131/0x1200 kernel/workqueue.c:4342
       drain_workqueue+0x133/0x240 kernel/workqueue.c:4533
       destroy_workqueue+0xc1/0xa00 kernel/workqueue.c:6457
       hci_release_dev+0x116/0x630 net/bluetooth/hci_core.c:2912
       bt_host_release+0x6b/0xb0 net/bluetooth/hci_sysfs.c:100
       device_release+0xd2/0x270 drivers/base/core.c:2658
       kobject_cleanup lib/kobject.c:689 [inline]
       kobject_release lib/kobject.c:720 [inline]
       kref_put include/linux/kref.h:65 [inline]
       kobject_put+0x1f7/0x640 lib/kobject.c:737
       put_device+0x1f/0x30 drivers/base/core.c:3908
       device_release+0xd2/0x270 drivers/base/core.c:2658
       kobject_cleanup lib/kobject.c:689 [inline]
       kobject_release lib/kobject.c:720 [inline]
       kref_put include/linux/kref.h:65 [inline]
       kobject_put+0x1f7/0x640 lib/kobject.c:737
       put_device+0x1f/0x30 drivers/base/core.c:3908
       hci_conn_put include/net/bluetooth/hci_core.h:1763 [inline]
       l2cap_conn_free net/bluetooth/l2cap_core.c:2058 [inline]
       kref_put include/linux/kref.h:65 [inline]
       l2cap_conn_put net/bluetooth/l2cap_core.c:2071 [inline]
       l2cap_chan_destroy net/bluetooth/l2cap_core.c:510 [inline]
       kref_put include/linux/kref.h:65 [inline]
       l2cap_chan_put+0x352/0x3f0 net/bluetooth/l2cap_core.c:537
       l2cap_sock_cleanup_listen+0x176/0x4d0 net/bluetooth/l2cap_sock.c:1688
       l2cap_sock_release+0x69/0x280 net/bluetooth/l2cap_sock.c:1615
       __sock_release+0xb3/0x260 net/socket.c:733
       sock_close+0x1c/0x30 net/socket.c:1527
       __fput+0x3fb/0xb50 fs/file_table.c:512
       fput_close_sync+0x118/0x250 fs/file_table.c:618
       filp_close_sync+0x75/0xa0 fs/open.c:1632
       __range_close+0x4a6/0x8b0 fs/file.c:919
       __do_sys_close_range fs/file.c:1003 [inline]
       __se_sys_close_range fs/file.c:954 [inline]
       __x64_sys_close_range+0x1f8/0x430 fs/file.c:954
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  (wq_completion)hci0#2 --> &chan->lock#2/2 --> sk_lock-AF_BLUETOOTH-BTPROTO_L2CAP/2

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(sk_lock-AF_BLUETOOTH-BTPROTO_L2CAP/2);
                               lock(&chan->lock#2/2);
                               lock(sk_lock-AF_BLUETOOTH-BTPROTO_L2CAP/2);
  lock((wq_completion)hci0#2);

 *** DEADLOCK ***

locks held by syz-executor305/6033: 2, on CPU#1:
 #0: ffff8880736852c0 (&sb->s_type->i_mutex_key#12){+.+.}-{4:4}, at: inode_lock include/linux/fs.h:1031 [inline]
 #0: ffff8880736852c0 (&sb->s_type->i_mutex_key#12){+.+.}-{4:4}, at: __sock_release+0x86/0x260 net/socket.c:732
 #1: ffff888032ea1260 (sk_lock-AF_BLUETOOTH-BTPROTO_L2CAP/2){+.+.}-{0:0}, at: l2cap_sock_release+0x61/0x280 net/bluetooth/l2cap_sock.c:1614

stack backtrace:
CPU: 1 UID: 0 PID: 6033 Comm: syz-executor305 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 print_circular_bug.cold+0x178/0x1be kernel/locking/lockdep.c:2087
 check_noncircular+0x146/0x160 kernel/locking/lockdep.c:2219
 check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x1518/0x1f30 kernel/locking/lockdep.c:5284
 lock_acquire kernel/locking/lockdep.c:5941 [inline]
 lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5898
 touch_wq_lockdep_map+0xad/0x1c0 kernel/workqueue.c:4300
 __flush_workqueue+0x131/0x1200 kernel/workqueue.c:4342
 drain_workqueue+0x133/0x240 kernel/workqueue.c:4533
 destroy_workqueue+0xc1/0xa00 kernel/workqueue.c:6457
 hci_release_dev+0x116/0x630 net/bluetooth/hci_core.c:2912
 bt_host_release+0x6b/0xb0 net/bluetooth/hci_sysfs.c:100
 device_release+0xd2/0x270 drivers/base/core.c:2658
 kobject_cleanup lib/kobject.c:689 [inline]
 kobject_release lib/kobject.c:720 [inline]
 kref_put include/linux/kref.h:65 [inline]
 kobject_put+0x1f7/0x640 lib/kobject.c:737
 put_device+0x1f/0x30 drivers/base/core.c:3908
 device_release+0xd2/0x270 drivers/base/core.c:2658
 kobject_cleanup lib/kobject.c:689 [inline]
 kobject_release lib/kobject.c:720 [inline]
 kref_put include/linux/kref.h:65 [inline]
 kobject_put+0x1f7/0x640 lib/kobject.c:737
 put_device+0x1f/0x30 drivers/base/core.c:3908
 hci_conn_put include/net/bluetooth/hci_core.h:1763 [inline]
 l2cap_conn_free net/bluetooth/l2cap_core.c:2058 [inline]
 kref_put include/linux/kref.h:65 [inline]
 l2cap_conn_put net/bluetooth/l2cap_core.c:2071 [inline]
 l2cap_chan_destroy net/bluetooth/l2cap_core.c:510 [inline]
 kref_put include/linux/kref.h:65 [inline]
 l2cap_chan_put+0x352/0x3f0 net/bluetooth/l2cap_core.c:537
 l2cap_sock_cleanup_listen+0x176/0x4d0 net/bluetooth/l2cap_sock.c:1688
 l2cap_sock_release+0x69/0x280 net/bluetooth/l2cap_sock.c:1615
 __sock_release+0xb3/0x260 net/socket.c:733
 sock_close+0x1c/0x30 net/socket.c:1527
 __fput+0x3fb/0xb50 fs/file_table.c:512
 fput_close_sync+0x118/0x250 fs/file_table.c:618
 filp_close_sync+0x75/0xa0 fs/open.c:1632
 __range_close+0x4a6/0x8b0 fs/file.c:919
 __do_sys_close_range fs/file.c:1003 [inline]
 __se_sys_close_range fs/file.c:954 [inline]
 __x64_sys_close_range+0x1f8/0x430 fs/file.c:954
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7faf65cfced9
Code: c0 79 93 eb d5 48 8d 7c 1d 00 eb 99 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 d0 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007faf65cc6168 EFLAGS: 00000246 ORIG_RAX: 00000000000001b4
RAX: ffffffffffffffda RBX: 00007ffe09cd4b40 RCX: 00007faf65cfced9
RDX: 0000000000000000 RSI: 0000000000000007 RDI: 0000000000000007
RBP: 0000000000000021 R08: 00007faf65cc7000 R09: 0000000000000068
R10: 00093e62c624c23e R11: 0000000000000246 R12: 00007faf65cc6180
R13: 0000000000000072 R14: 00007ffe09cd47b0 R15: 00007ffe09cd4898
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829710;
	b=OyvvfgCQDpLSabRpHO54Ppb+Vi3MX1ugrfKTIG/0c+t9o7PhAsRuEf7sCqqactiMiCsw
	 W2A2O8sKYneuaNxMlzG1410eP6KtCf31JFCXW1Jgc0OEzGwpJzMZOsykJPsKfvmOGuE8K
	 0s9pNti3rnhgNyGf8Y92sRtnfv4PrVxkwIr1EAqRM758ZpDfC+v/7ka8DaQbKUFFyDaWi
	 eH0XrYEu3Lcu1mjl4N+H/VSJwrkUFzFYBbi+X49Z1EL1s7bCUeT+XzoxrrQdO42n54sa/
	 ngke4otOvk8wkeTZO/oey7pMmeakVc9stNqJehF+ZBDdSzELlX/MumtQDzLKhNyOyYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829710;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=9NhKykTK1yTi4AK0ONeUgmOF6S9GsNKLzPHBGHzcqSY=;
	b=NGmEb1C07v4rSdVGlJ+JgfhiSsr4SXW13rx12Cqe/jS4TnMTczfvxWG28IvrN8JtR+GJ
	 6aYnD5lQCyLEDLQxV42wibebK0yDVbhTNyX8W83o/LBfXw+QDHDLSqKGPEIoaCinO0Qty
	 zR6fGYCjpG0mZFH1ihVwO0M/J5f/k3LtVVfHfipEO0zS9d3ozMt9CW4E5PCyJRXtgXIXr
	 Ni3toNBzhh2YXV0Mp93t6Gn4RhmC+XfQ1kIZXXjz/VaX2OjQy6LyEMeXT8jIatY9qx75Q
	 qawo8aendnGWXCHHMmBfNrfWzmja3U7h9A/mdAfDPgTMyLx/npQhBbkZfcr7gEqiQBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.199
Received: from mail-oi2-f7.google.com (mail-oi2-f7.google.com [74.125.231.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A225A606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 15:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A225A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f7.google.com with SMTP id 5614622812f47-4b94bb43008so167390b6e.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 07:21:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829708; x=1797434508;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NhKykTK1yTi4AK0ONeUgmOF6S9GsNKLzPHBGHzcqSY=;
        b=zZyFtQep/hrSvhHmb3iugt99qjj8FRcAWCIUjZEXg8fvAhdIQzXrNPayW1fY3sz5hV
         30M7KckieP1ZyzmB3SeVpX8kHfE8cw6hPbuJQedkf++GUGgUUBxX0moIiXSGu/zOc91F
         p09NElP1QTwFFn/YQNBMzOaeu35eqljAisqKCQXnUbEsRaxxiSlnjcpHGaAn7ONrvH5H
         vfkPKFNJv8k39sJM5j+V/eQ/Zrx3Medv/stPJ/xoejhJ2WHwA0ImxzsDcwfkXIoUtZ5d
         Q3trTMxLqYszcVOAltlEn3L01Y+FBvrW8L4ITlRyCXA1zgMRf1uWaJE86GYgdOVzo9lr
         MhVw==
X-Forwarded-Encrypted: i=1; AL+hErHRWsnoxnaAkyA1LzmMcqJHT1Oi23uamN7Y/6QyEW73Xa8lheBuZVE3wV5S+da0PGnIgjAluTyxHtXHPV+l0Xk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRFTV9mCeswAmeETewnbKI4ZsQKE+kwHssozX4LCgRtW4fgqgF
	DxsBxwz14Z90KnkgoUpsAInHc+nvON4SYdY646psLi44rQ6gDDAQK9CK2SH+sTWORWHuk6vqfOr
	4cnN0DR2Y1oqzt4iMMuj7RARydcLr57/d2HoYE1yt8PjvI1COMNTzCkTBvbc=
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2381:b0:4d6:90d4:6bd with SMTP id
 5614622812f47-57f93e188a7mr2033416b6e.47.1796829708427; Wed, 09 Dec 2026
 07:21:48 -0800 (PST)
Date: Wed, 09 Dec 2026 07:21:48 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b19720c.dec3c7f9.a976.0001.GAE@google.com>
Subject: [syzbot] [bluetooth?] WARNING in delayed_work_timer_fn (3)
From: syzbot <syzbot+3f03ad6e39362d06f35c@syzkaller.appspotmail.com>
To: catalin.marinas@arm.com, linux-arm-kernel@lists.infradead.org, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	luiz.dentz@gmail.com, luiz.von.dentz@intel.com, marcel@holtmann.org, 
	mark.rutland@arm.com, osama.abdelkader@gmail.com, 
	penguin-kernel@I-love.SAKURA.ne.jp, penguin-kernel@i-love.sakura.ne.jp, 
	syzkaller-bugs@googlegroups.com, will@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git for-kernelci
console output: https://syzkaller.appspot.com/x/log.txt?x=122d8dd9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=8a2c451d0965145f
dashboard link: https://syzkaller.appspot.com/bug?extid=3f03ad6e39362d06f35c
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/e592b7e2107f/disk-9c9253b2.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/194ce61e5e54/vmlinux-9c9253b2.xz
kernel image: https://storage.googleapis.com/syzbot-assets/17c20f101264/Image-9c9253b2.gz.xz

The issue was bisected by AI to:

commit deee93d13d385103205879a8a0915036ecd83261
Author: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Date:   Fri Sep 2 11:23:48 2022 +0000

    Bluetooth: use hdev->workqueue when queuing hdev->{cmd,ncmd}_timer works

reasoning:      https://syzkaller.appspot.com/ai_job?id=c4f0da9d-caa4-4fca-accb-1ef363b05ef3

AI-generated root cause summary:
In hci_dev_close_sync() (net/bluetooth/hci_sync.c), when closing an HCI device
that has HCI_UP set, hdev->cmd_timer is not cancelled or disabled before
drain_workqueue(hdev->workqueue) is called; it is only cancelled later in
hci_dev_drop_last_cmd_req_and_close(). If an HCI command was previously sent by
hci_cmd_work() and hdev->cmd_timer was armed, the timer can expire in softirq
context while drain_workqueue() holds __WQ_DRAINING on hdev->workqueue. When
delayed_work_timer_fn() attempts to queue hci_cmd_timeout onto hdev->workqueue,
__queue_work() hits WARN_ONCE(!is_chained_work(wq)) because non-chained work
cannot be queued onto a draining workqueue.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3f03ad6e39362d06f35c

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+3f03ad6e39362d06f35c@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: deee93d13d38 ("Bluetooth: use hdev->workqueue when queuing hdev->{cmd,ncmd}_timer works")

------------[ cut here ]------------
workqueue: cannot queue hci_cmd_timeout on wq hci0
WARNING: kernel/workqueue.c:2438 at __queue_work+0x1100/0x1444 kernel/workqueue.c:2437, CPU#0: syz.0.629/8904
Modules linked in:
CPU: 0 UID: 0 PID: 8904 Comm: syz.0.629 Not tainted syzkaller #0 PREEMPT 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
pstate: 634000c5 (nZCv daIF +PAN -UAO +TCO +DIT -SSBS BTYPE=--)
pc : __queue_work+0x1100/0x1444 kernel/workqueue.c:2437
lr : __queue_work+0x1100/0x1444 kernel/workqueue.c:2437
sp : ffff80008f957b20
x29: ffff80008f957b70 x28: ffff0000d5650800 x27: dfff800000000000
x26: 0000000000000008 x25: ffff80008036d864 x24: ffff0000d23d8010
x23: 0000000000000100 x22: ffff0000d23d8000 x21: ffff0000f1aa4a70
x20: ffff80008af8d000 x19: ffff0000f1aa4a58 x18: 1fffe000359c6230
x17: ffff80012359d000 x16: ffff80008f950000 x15: 0000000000000000
x14: 0000000000002091 x13: 0000000000000001 x12: ffff80012359d000
x11: ffff0001ace31348 x10: 0000000000000001 x9 : f3747d003aa5f500
x8 : f3747d003aa5f500 x7 : ffff8000804a39ac x6 : 0000000000000000
x5 : 0000000000000001 x4 : 0000000000000000 x3 : ffff80008030f72c
x2 : 0000000100000100 x1 : ffff0000d23d8000 x0 : 0000000000000000
Call trace:
 __queue_work+0x1100/0x1444 kernel/workqueue.c:2437 (P)
 delayed_work_timer_fn+0x74/0x94 kernel/workqueue.c:2695
 call_timer_fn+0x198/0x7f4 kernel/time/timer.c:1749
 expire_timers kernel/time/timer.c:1795 [inline]
 __run_timers kernel/time/timer.c:2375 [inline]
 __run_timer_base+0x558/0x744 kernel/time/timer.c:2387
 run_timer_base+0x84/0x1b8 kernel/time/timer.c:2396
 run_timer_softirq+0x20/0x48 kernel/time/timer.c:2406
 handle_softirqs+0x36c/0xce0 kernel/softirq.c:669
 __do_softirq+0x14/0x20 kernel/softirq.c:703
 ____do_softirq+0x10/0x1c arch/arm64/kernel/irq.c:78
 call_on_irq_stack+0x30/0x48 arch/arm64/kernel/entry.S:901
 do_softirq_own_stack+0x1c/0x28 arch/arm64/kernel/irq.c:83
 invoke_softirq kernel/softirq.c:549 [inline]
 __irq_exit_rcu+0x10c/0x324 kernel/softirq.c:786
 irq_exit_rcu+0x14/0x84 kernel/softirq.c:809
 __el1_irq arch/arm64/kernel/entry-common.c:570 [inline]
 el1_interrupt+0x40/0x60 arch/arm64/kernel/entry-common.c:582
 el1h_64_irq_handler+0x18/0x24 arch/arm64/kernel/entry-common.c:587
 el1h_64_irq+0x78/0x7c arch/arm64/kernel/entry.S:602
 __daif_local_irq_restore arch/arm64/include/asm/irqflags.h:175 [inline] (P)
 arch_local_irq_restore arch/arm64/include/asm/irqflags.h:195 [inline] (P)
 lock_acquire+0x168/0x320 kernel/locking/lockdep.c:5946 (P)
 touch_wq_lockdep_map+0xb4/0x15c kernel/workqueue.c:4274
 __flush_workqueue+0x114/0xd74 kernel/workqueue.c:4316
 drain_workqueue+0xc0/0x27c kernel/workqueue.c:4507
 hci_dev_close_sync+0x4e4/0xdb0 net/bluetooth/hci_sync.c:6047
 hci_dev_do_close+0x34/0xbc net/bluetooth/hci_core.c:502
 hci_dev_close+0xd0/0x1cc net/bluetooth/hci_core.c:527
 hci_sock_ioctl+0x488/0x6f4 net/bluetooth/hci_sock.c:1151
 sock_do_ioctl+0x100/0x254 net/socket.c:1328
 sock_ioctl+0x55c/0x7ec net/socket.c:1449
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:598 [inline]
 __se_sys_ioctl fs/ioctl.c:584 [inline]
 __arm64_sys_ioctl+0x154/0x1cc fs/ioctl.c:584
 __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
 invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
 el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
 do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
 el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
 el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606
irq event stamp: 3217
hardirqs last  enabled at (3216): [<ffff800080325eec>] handle_softirqs+0x23c/0xce0 kernel/softirq.c:653
hardirqs last disabled at (3217): [<ffff8000869b36cc>] __raw_spin_lock_irq include/linux/spinlock_api_smp.h:163 [inline]
hardirqs last disabled at (3217): [<ffff8000869b36cc>] _raw_spin_lock_irq+0x28/0x70 kernel/locking/spinlock.c:189
softirqs last  enabled at (3144): [<ffff800084c9adac>] spin_unlock_bh include/linux/spinlock.h:407 [inline]
softirqs last  enabled at (3144): [<ffff800084c9adac>] release_sock+0x150/0x228 net/core/sock.c:3951
softirqs last disabled at (3215): [<ffff8000800204f4>] __do_softirq+0x14/0x20 kernel/softirq.c:703
---[ end trace 0000000000000000 ]---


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

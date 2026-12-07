Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646816;
	b=oYUXNZ1dDKpi3wYiHbd9A6OTpyzS02YO7t50B6bsQvkrs/q4CkTvY5uuKgxhel7XBql2
	 1BI0ZUGEvPi5UK2NVEJKfNMiqsYpSN6ic5J5yW3yClWvX8lNfMFR1ImK0PziYaV0Qw/AQ
	 xSpg1nVEpnhvR2ATUYSwCN4f0AgihJeKysjUwEbqh4SszW7ckk45Hjzna7oE9Brh92YDi
	 XFT/AJk/WWXUqk1y3PrXWrhK9sLypaZJ4bBwNOBeb8MiPho5C/PHxXRIUd8OieSVotPph
	 5P3hwJIGsMMQZMh4IptkKhp6s5ftUfMxYCUfWXoX8r9XbYJOpWHX2lRO5nHO948Z7Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646816;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=b/HhJ/mK0N3+dlB5Am1eF+85IUhl92Bs82eSTCH7jtU=;
	b=5gj8sFGxszFIEhXqgZraGU6NNO+yg6r/4Bl/fSG6gFKHQD5pklH9SIlVuNan4Syv1Pvy
	 1ZW/V1m6e3p6s/tMlBRhB0AZr1khnElQJM+s0QwlHmxoRx/1CCD2hrDXL237VJQeLDa77
	 6GxpgANtWjZ14tuIMSCZR4f1arijlaWry+bjjSmYo/5ska80OAk/925VenaiD0MVxp7fV
	 hSUPERZXMjil9yt/RcUtd9Z09t72A9IT62fKYBZn7xpvX/zKU9o2FaaBT0SwKK5uChW1X
	 cCebzVg+6MzrXFCkJkQ4gVKy0dy7+8jRY6HzDRJ4fOY02zNxASAYIU8bQXzP4G+QDTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEEA606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 12:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BEEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5735cd94235so3188497b6e.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 04:33:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646815; x=1797251615;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/HhJ/mK0N3+dlB5Am1eF+85IUhl92Bs82eSTCH7jtU=;
        b=d5idbfUnnICH7m65E5P2LMWV3EsertHZbB6T08G87hX5gEPyNNz5cQaaY4Hk2lYyhU
         WpK1g7buUNS7xxodNJIFVejY1RhWoo/wlBFeuaL4ZEo5CH+bqUmuohq/kOswWvTo4oVl
         92K4fwVzgVozwIylrOYRJZzlw/6mnxH3p/1KJmvz1aurE9jLqBovydnU+6Bd+j4OF1AO
         ZDTRZ7CUYgKG8MCux/2dMZ+O713KTfdwuSVECyvPMlX5GCDalFgO8ZNk2mIEC+vthcnM
         PnByWfU87Aycfl0YcUs2bPRFghQHThEYUBy+MrBdDaMsY02kLfEvsYnzMllcwBPMOuJz
         Rs4w==
X-Gm-Message-State: APuU4Z8J1tseVbTtEr9iDkhJ7SHAOnBoWnJwyWJmPiA8mI3IDGWg385g
	SxTwg3vQQdxpFOibAeuFWzPDmdwspSRyhXKvtx5VdfmGJ8u8WGG5GXLePWo38Gc+DwTUVdT/lw/
	mYPbRMQVz7O/kU+PzX1ZTO4RnxaPkjQPDHVI9xDjXdl9LiZlYd7aP2fAM6q4=
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6f8d:b0:57e:9c9d:d3d9 with SMTP id
 5614622812f47-57f205a3956mr9151922b6e.12.1796646815660; Mon, 07 Dec 2026
 04:33:35 -0800 (PST)
Date: Mon, 07 Dec 2026 04:33:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16a79f.fe9f304b.d2479.019b.GAE@google.com>
Subject: [syzbot] Monthly bluetooth report (Dec 2026)
From: syzbot <syzbot+list286517d074c486ab0bee@syzkaller.appspotmail.com>
To: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	luiz.dentz@gmail.com, marcel@holtmann.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello bluetooth maintainers/developers,

This is a 31-day syzbot report for the bluetooth subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/bluetooth

During the period, 1 new issues were detected and 3 were fixed.
In total, 14 issues are still open and 120 have already been fixed.
There are also 4 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 10126   Yes   WARNING in call_timer_fn
                  https://syzkaller.appspot.com/bug?extid=6fb78d577e89e69602f9
<2> 5167    Yes   INFO: task hung in synchronize_rcu (4)
                  https://syzkaller.appspot.com/bug?extid=222aa26d0a5dbc2e84fe
<3> 193     Yes   kernel panic: kernel: panic_on_warn set ... (3)
                  https://syzkaller.appspot.com/bug?extid=fe5ea83cdd7fc263f452
<4> 57      No    possible deadlock in rfcomm_run
                  https://syzkaller.appspot.com/bug?extid=0adf2aef8ca78b84c4df

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.

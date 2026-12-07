Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628990;
	b=INtkEVCqLWSYK1QE9+nkr3WYOGeVee+e+NfyZ0ac9l2AixxQScEVA3zcv3PvfSVj1OP9
	 KeE8pfhPm+ogho7v80T6SW+VMJ1kIhFYJKYD6u2SYdEwqm6p3dMR7AD2yKV0l1JVyDMMO
	 l1y7mZKECLI8qcXn3W4sWkfRW3kuyClOKEgQLmtokZNa6jaSzZ3yl2GUqIK+FvxyKK26Z
	 UAisqUzYYjv6Yrr7eiwWlWsLy3RLi731ZAmEnH/0QvwCzf9qD2o7LhA1SBDGi+E/BXOJ9
	 ANzsIpdKh/ZIEAJWYUhEZkYLchi8wNQ5xzfIei7ZxKPgwqc2RyAWhDyNJwB2NP8vHjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+7DiyQ6cUjOd2yWEHdRwYUIsBhmT3+ZbdHvmTJTib8c=;
	b=JLzJ39I+p6QbloRVDZsCPHAwj0mcKS5U2kxEKMdfKJg2AbuCJB7zRYPB1EA4DbsKntf5
	 TEG+4A8vjNx/OJZDGSoTuT41Ja/lksyxthiu+lqyuRKhbBZl0eQ67zQq2jdtlZWuMj6XI
	 W0ET5NvWGFlAJmqwPQHNtuL77d7Zb9J6mNQqXAAsg7TiQRKEOL9FTPm/OIJEp9jcSiVkL
	 kK9wXUR3a2sj13HgfLK8LwGL3biS8tWtmwMhpgivNimbymYQjUlqaRq2hXUWFsVALdZqL
	 2F/sOjrZ/GRVrCrvoUoeNj4SO2u2uMGcB+xNFDZtclb4+kKUuRLXLfL11uEVj2LkFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aE/dW5EQ";
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8980C606A322
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 07:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8980C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aE/dW5EQ
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38753d0732aso1226903eec.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 06 Dec 2026 23:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796628989; x=1797233789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+7DiyQ6cUjOd2yWEHdRwYUIsBhmT3+ZbdHvmTJTib8c=;
        b=aE/dW5EQueBbal2loCNZ6guhlgRlUVy0k75g02FneGtD/80+dy9CH/2AcJWaq1/J5H
         MyGch9aoAZ/OUJo9jmqvOst58k6cQkr/8lVOL8yeY4xslOE//2oULdrc2bRz3pYrKXTe
         OtqPM5OcImhwUg3K50fAPtDkM6vSFKSNg4i/phDO7qFzmhXXAwV+yTYJVCDWbbKccV+m
         FaL2JWEYhssrEcLh0dVe0mVeUpqCcyQMlGHeVkdTIlI5q7cd7CEhHAcj6XclZUY8heQc
         mLkPEh8lEyc0rYNqu7KeG3utNgyMe5UtDhwR9ElA1N/lxILdujnie2JqoBvMU1tKqq8r
         fKlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628989; x=1797233789;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+7DiyQ6cUjOd2yWEHdRwYUIsBhmT3+ZbdHvmTJTib8c=;
        b=UTIErezsj5jbbb3rHgfPUOinVPIo09VKi7Sd597u1KxKQ++QRHjNxFo+/pNpRWBJrl
         TzmjqgyARQ4gR/kdEL31w4DnZ+g3fahbGIb5ebXJsMk94orLpoWxdApMObtNOsEtEXrZ
         itGa9m9X4VLZg73ePrne9rrtvJ4Uk65S0LetlJp33ckLrvCYFplgc6ED8NpRr4txMF0P
         /OpcBGvkTzOFcstg4gdJtr/2SQTmIrcvoi1trNFBCFG26kk3TuAaMMKscc6+eZud3+FM
         r8LucAvr6yivblVs0RCEd7ocBPMhxJ9lQqP9uknkX1Qo2Bh1fVG4xVMPowCF/A0CC0u2
         08Ng==
X-Forwarded-Encrypted: i=1; AL+hErEyXcN9oyhqaBDpgkBueka34zwczA0Yq4IB9XzfQ3ABWY0nMbUj9mB4p5Z5+gBFanrPE84VMCAiA7+hMYHfc6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuhDkBkjMrTXUe8R0ljaets1rkGFdApHldtG3PSgDX9AK1F7Mk
	vH+hbtNZgPKBVd3mjHnGfz7FxX/h/2e6hC4ki+b21tk8G/T4Tn63md9M
X-Gm-Gg: AZFdTZc7JkpGzqJJJDUPvEDcBJ+75WDPeHXCMpH2ITS4Vw6oqrr0qNErohMjM1s5ilO
	sk5Un2g+sY/Uq10nsh642GJoe3XoyTqJbyaCZoqhhN9H7X8yXfjO0KHnB8PuN4pPbNN7B7QBPMY
	NsWjgteePAOzmvZLi7kQeK9AexI7mr6XG9166u5x9j2NwLNp3iFgudQsbs7aoqfZlaX9+jj5RMq
	yIrtqqIVPYVHV/tzXfkg7tFDoemUfoXQZ3a0TuM9hVyPFHA1oCzpJJxG6czMbVHfyodJHh7OkX4
	8chsgdDCIvWc3rm2FtLpXCIe5/1RedYjxNYt0zsWtm5NaTvFYm3CLpBdSKeVEy+1rHcCHw0zGHl
	+Z4s2arXelG7EvluuT1n/jdZR6TMPtgGeL2sG7FXwALMbdgXacPzApH8foCjdyzckyKkdchy0jn
	L8tUIqnjKnIeu5WyII95Sq+ky2buyrGxRzlcnAEgaufXd1BAlYuuO5frexjwrLyu0W3nTa4RnPv
	Kt1R9uULZuqHY0B8M42XmfDIOpmywxUQuSqMyUIFvWUbR8sMpRZmo3uXwq7xVUd+BfYOp07FhxC
	pB+evTfjudmnx8tmZNVnlSoyJOygN7W/LWj7Kor73HMZlP9qM+DEbhca
X-Received: by 2002:a05:693c:60c6:b0:387:428e:611e with SMTP id 5a478bee46e88-38752147b1bmr10506062eec.23.1796628989218;
        Sun, 06 Dec 2026 23:36:29 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm38092462eec.15.2026.12.06.23.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:36:28 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Alexander Aring <alex.aring@gmail.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-wpan@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] 6lowpan: don't take RTNL in the short_addr debugfs getter
Date: Mon,  7 Dec 2026 07:36:18 +0000
Message-ID: <20261207073618.4119793-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Reading /sys/kernel/debug/6lowpan/<dev>/ieee802154/short_addr can
deadlock against deleting that lowpan device.

lowpan_short_addr_get() takes RTNL. The lowpan device is deleted with
RTNL held, either by "ip link del" or when the underlying wpan device
goes away, and the deletion removes the device's debugfs directory.
debugfs removal waits for reads that are still running on the removed
files. So if a read is waiting for RTNL at that moment, the deletion
waits for the read, the read waits for RTNL, and RTNL is never
released:

  CPU0: ip link del lowpan0          CPU1: cat .../short_addr
  rtnl_lock()
                                     lowpan_short_addr_get()
                                       rtnl_lock()
  lowpan_dellink()
    lowpan_unregister_netdevice()
      lowpan_dev_debugfs_exit()
        debugfs_remove()
          waits for CPU1

From then on every RTNL user on the machine hangs.

The getter does not need RTNL. short_addr is an aligned __le16 that is
only written under RTNL, and the receive, transmit and neighbour
discovery paths already read it without RTNL. The wpan_dev that the
file points to stays allocated while a read runs: the lowpan device
holds a reference on the wpan device and drops it only after the
debugfs directory has been removed. Read the field with READ_ONCE()
instead.

Fixes: cfce94653dad ("6lowpan: add support for getting short address")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
I found this while looking for debugfs and sysfs files that are
removed under a lock that their own read or write handler also takes.
Reading the file needs root. The delete side does not need a command:
unplugging a USB 802.15.4 adapter takes the same path.

I reproduced it in QEMU on 7.4-rc3, with syzbot's upstream config plus
CONFIG_6LOWPAN_DEBUGFS and the built-in mac802154_hwsim radios. One
thread creates lowpan0 on wpan0 and deletes it again in a loop, the
other keeps reading short_addr. Without the patch the first delete
never returned, and the hung task detector reported both tasks. With
the patch, 300 rounds went through with no lockdep, KASAN or hung task
report.

I also checked that the file still shows the right value: set the
short address to 0x1234 with nl802154, read 0x1234, change it to
0x0042, read 0x0042. The result is the same with and without the
patch. Built with GCC 8.5 and W=1. The two test programs are small C
files, and I can send them if that helps.

AI tools assisted with the analysis, the code and the changelog.

 net/6lowpan/debugfs.c |    4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/net/6lowpan/debugfs.c b/net/6lowpan/debugfs.c
index d959b13..237d2e1 100644
--- a/net/6lowpan/debugfs.c
+++ b/net/6lowpan/debugfs.c
@@ -211,9 +211,7 @@ static int lowpan_short_addr_get(void *data, u64 *val)
 {
 	struct wpan_dev *wdev = data;
 
-	rtnl_lock();
-	*val = le16_to_cpu(wdev->short_addr);
-	rtnl_unlock();
+	*val = le16_to_cpu(READ_ONCE(wdev->short_addr));
 
 	return 0;
 }
-- 
2.53.0


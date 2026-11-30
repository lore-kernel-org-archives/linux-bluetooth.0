Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034542;
	b=bk2ZzI0I0SRDj9rrfo6clqeKRS0Au7xvnHaQivljfh7SBmjc0wxJJ8iFEmCM9EEiSxdF
	 6QfpzvZbwAysVHov5IMq0iReZCBmLqFlU4sglSr8sHI6ymRX/O/S96e/bgqxmrNI3pEQu
	 WvDutQ9ynMeG1HzOfRmD/Q7V189XV4uu97dQKlPwieb10LIrK1xwu9LnZGcZwXQ8KJLS1
	 b7zAaLDHS0iLMSYhy6jf+CfTiPIUTYVPHxEhxQjL6FK0HCWVUNNpShKZkLIwLom0HSocy
	 iaLEINhzqIt0YfnRC0SDB1p8mAtJ8WkB+fbTQTEARrVuo7RQnf8sF5o145Kw6pLkG9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pbWhIqPVSiZcU5Co3JmHlDzubl3N8aBhWO4XmMk6y7o=;
	b=JfDqL0xu0lPru6OJpBAP5ytt6qal9tjNapuLJUVzrAp/hkOLrsK7sVkucXuwDWUlHBMe
	 cHW4Td+nKVzr+Q5d6UJqm9Q5r9dNaw4BlIBG/19PtpfNy1ctyKhTnKNn1v+GRr5vyrlhy
	 EJuB5dThQVuKJ+lXIEXUL5FrY2G/Jb59kkh8rhsVH7MkCWXDgVv9yvlFwO3of/lQgUjJ/
	 +/C+mSBLgX0TFH4sJlLBL8wua7VcEvOK96daMyweavA/gxNZomK1O+Kta8M7G0uxU/50N
	 srRLvkZgnSzDQiL9j03NYeU98DxBMofM9Gu3Finmo3pHuF3dDjSjQG2M5W0ppXqknGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlQ1mUu5;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7061D606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 10:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7061D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlQ1mUu5
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b413997581so7124131a91.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 02:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796034542; x=1796639342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pbWhIqPVSiZcU5Co3JmHlDzubl3N8aBhWO4XmMk6y7o=;
        b=jlQ1mUu5C7WPjU1KcCIk3J3tbAQ8uWon5lu1dIvf3b814qmFSvVmG+LeSwxY+OuIlJ
         XjPnuwBTuBLKJDO+Ghp7IjFl2EBEy7Tc/cFaoG/XKegak4yCoz9ekcFINEyf3N88nUc7
         7ilFw4+r2M0PAxUaLvbIpv8ekVtIpkvhph0x8SZ5Dz6Vd0OUZ+Ksd3400ngmASGyJxBq
         uZYHiPKcyG42T+8Ak+3S0jU+ecNqVh6lqCmH6Osbr6o1kSvOo5R3fOu56s8rWjjdijWs
         6CTtk9h4Y/VCIRKUokwPSMyDPLhinBx3FE/VJ4s2Z0dsgb/ak8KcQfPQoGduyhpqIY8P
         XXSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034542; x=1796639342;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbWhIqPVSiZcU5Co3JmHlDzubl3N8aBhWO4XmMk6y7o=;
        b=DCstGsc9ZZDKy/dd4fC71vz1jmkmmynailem9t5geVD2w8EDXmJr/2JIm1qnHUXVV6
         qFKh+yJsXINcv95WgIsbD7NJPpLM7xM3DChNhra1Xr8ygeEkHZGCwFq1iAF8xDnU3oH5
         3kcO5rtHJPpplZpXKuDz2oZt7CF1DAbeegQr8tlwSbSwPkS3u5CUi8d0DXW2ZRm6gu3m
         VA5erYeIsDcxCrfiLdglzDe83TL45Cj9bxkBYKuzew7FmwMgmy203+OswepSpNYh7vXs
         TZ+5GqmxmkipSBoZE6T8QaalgZb2M+qaEppk8BZSbJcsLHmLPzaYDwUOGJ8esciVVoqB
         Bbrg==
X-Gm-Message-State: APuU4Z+RX92yC4Q5RW6tp5CzI17LGvZHLeNLq7+eqtWDdIv0xfUHRhQi
	nUd7sdyLRMwagex8Hy35MIGYlJ6EbkWud22vWL1wvfviDyL+S+nurBwo
X-Gm-Gg: AZFdTZckdqiwsV9BoQx2Iy5yxL8dlXw1mdTOss58/brQmEeS0TD3KVCWbdSGwjSWe/z
	qZQrGVbs7BSaHBpDF2TOQyLbePssQUjOguTMrYCUB6KAtIdmdVaSCnqWCwtkYKcnpLa1ysQZCHq
	YibndtN/CkqKCZxYjDd44QftR3AZaYydidRyiaI+E6+yURWoz4wMuHSgV+0YiIQ2RUXfnsYzqQi
	o2E4kcAR8jhP7mNKBrkMnHhjJ2wPuZMqZ4ScxsgpyrkxYrcPvf2Gr8/87XuY9a1y8sAvGyUs5sW
	M3VZYOw5K+N/GtglGM54Y0BST9TImcPM3Z07EDdQzaiYuJKVdZCAuLz6+1F432Mc5JKNul3XaSv
	jfdfvCnYe97Du8ESUgyPTqHsMxqXekgkX6L1H5Y4ZJJKviKNbqBsxw/Vlg/g/WxNtn9Zrqbd6PP
	iglD6gdl44LifBxdehK5OSrkWyt+gTZ9AWAZolCDof6OmgcZl4ZIhl39NDpOmkHC3L3L7wJI1dR
	hUYoWNTLLOUK+9Gk+MnZFF7i+aSQLnWQD0Gs5Dte5nZReR0E3MgrQW+GX+OU6tbYPucYYWEdaG3
	oRF99gNfxKWzbd1mlR5DNWS2AH95OZUugXhH3k/FpIYzMEbiZY+aqmC2b7QnVOd5SOvFZCUuNEe
	qVGu3W32vorfSMMCF9a9ygiXK0etX7dv8BfueQt+2V6OkIl889/0hYFSlswrM7J3dSYYhzC+YZB
	laWO+7LUl5tNlqPXBAnqi2QnxTKHCF3bvkseqDJg==
X-Received: by 2002:a17:90b:1e4f:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b535eb5fadmr10908242a91.27.1796034541709;
        Mon, 30 Nov 2026 02:29:01 -0800 (PST)
Received: from LAPTOP-3B99V33A (ec2-3-35-77-228.ap-northeast-2.compute.amazonaws.com. [3.35.77.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d135e9sm54614843a91.4.2026.11.30.02.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:29:01 -0800 (PST)
From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] Bluetooth: 6lowpan: fix netdev teardown UAF and registration rollback GPF
Date: Mon, 30 Nov 2026 18:28:52 +0800
Message-ID: <20261130102854.1553-1-luob87709@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

This 2-patch series fixes two lifetime bugs in Bluetooth 6LoWPAN
(net/bluetooth/6lowpan.c) discovered by static call-chain audit and
reproduced live under QEMU (x86_64, KASAN + LOCKDEP, 4 vCPUs) using only
mainline hci_vhci (/dev/vhci) with zero kernel modifications:

1. Patch 1 fixes a double list_del_rcu() general protection fault in
   setup_netdev(): publishing (*dev)->list on bt_6lowpan_devices before
   lowpan_register_netdev() causes device_event(NETDEV_UNREGISTER) to
   unlink the entry on rollback (for example after an addrconf_notify /
   snmp6_register_dev failure), after which setup_netdev()'s error path
   calls list_del_rcu() a second time and faults on LIST_POISON2
   (0xdead000000000122).

2. Patch 2 fixes a slab-use-after-free write in __run_timer_base() when
   the last L2CAP IPSP peer disconnects concurrently with a new channel
   becoming ready on the same hci_dev, as well as unprotected RCU
   lookups in lookup_dev() callers (chan_ready_cb, chan_recv_cb,
   chan_suspend_cb, chan_resume_cb):

   BUG: KASAN: slab-use-after-free in __run_timer_base.part.0+0x897/0x940
   Write of size 8 at addr ffff8880046ed0e8 by task swapper/0/0
   Allocated by task 92:
    alloc_netdev_mqs+0x78/0x10c0
    chan_ready_cb+0x3cf/0xab0
   Freed by task 9:
    kfree+0x2fd/0x530
    device_release+0xc8/0x240
    kobject_put+0x14d/0x280
    netdev_run_todo+0x7a7/0x10f0
    delete_netdev+0x5b/0x80

Verification:
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks on both patches
- W=1 KASAN+LOCKDEP build of net/bluetooth/6lowpan.o: 0 warnings, 0 errors
- QEMU KASAN+LOCKDEP hci_vhci reproducer (12 rapid connect/disconnect cycles):
  - Unpatched v7.4-rc5: KASAN slab-use-after-free write on iteration 0,
    followed by double list_del_rcu() GPF on iteration 4
  - With this series: 12/12 iterations pass with 0 KASAN, 0 GPF, 0 Lockdep,
    and 0 warnings

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5

Bin Luo (University of Electronic Science and Technology of China) (2):
  Bluetooth: 6lowpan: publish netdev after registration in
    setup_netdev()
  Bluetooth: 6lowpan: unlink closing device and protect RCU lookups

 net/bluetooth/6lowpan.c | 142 +++++++++++++++++++++++++++-------------
 1 file changed, 95 insertions(+), 47 deletions(-)

-- 
2.51.0.windows.1


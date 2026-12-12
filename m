Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101253;
	b=PIBe8ysBAgP73qS2e30Chvs2Wq1y4s+AJU+F7UaM6tPARwrxrmWQSmfii6/BtyUgG/SY
	 1dSE6xHrLDZmqMhTt1BSE8ff0ZPY5gZHXaQ4+0cwPNQFwUiEb+taPa045oBXBE3+vtXLW
	 ERo41/6aHFbUJbycTsRWABJYmtd9DQoq6jqubYzeCGF4ezQ3OZXzL5bMbCQw2pbZCI/BO
	 IbA9WhFS8kvT+NxlzETMfPkJoqiV9TuHkoSyUEXkbZK1dosIFgHpO1HxYIQt7l/Kh1b8s
	 N7T3cFVtFCzjWa5BQI0YWiELCM1aEVw81ibfmQKqNKGNlhi3QSJ8yfmix/sA8Zic+Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101253;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wcf9VFODQvDnc3lJzm0cHjFAi92YnA8Tvh0TBeyztHM=;
	b=kRn32oSg2XTRtoHXAUWVmJhpqjn4U8NpCA2fIs+ya4+ZSSFR2nGwvMjV0eegwD5dUpuT
	 vtEH56arJHKwWCZkg9b/xuMhRR789IEYnyrVoVzi48hRld/e4YWXxwltKVef7oUriKVrA
	 tuuxjPpjF4nbDF1fhMBWG6/QgFGY2VHY6gCHiiltd1s3YqNpzL10HaokSLGzfivURoMeh
	 4HAAD2mN0aISG+TAdwebBq9uujeX40R/Sn7qTVdzB80MF6uQLKAFpOr4XVKgL5eFaLkMT
	 CuWNyMCVL56Ygzndgbph0PDzpTWDHcaAlhJk2xfxgaxQ/qwW6U9B1rQwMrVO/vg1RyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=V+wZYQbI;
	arc=none smtp.remote-ip=185.70.43.96
Received: from mail-4396.protonmail.ch (mail-4396.protonmail.ch [185.70.43.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10EDA606A325;
	Sat, 12 Dec 2026 18:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10EDA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=V+wZYQbI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1797101250; x=1797360450;
	bh=wcf9VFODQvDnc3lJzm0cHjFAi92YnA8Tvh0TBeyztHM=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=V+wZYQbIjpM4o+K1lT8p5JtqjlS+i5+aiZMKE48QkSNmUBA48FYTZJC+wbogz/rl/
	 morFBiC1oN4EYmnRgTU8np1GUS13snzZLvK642h00penb+xbVR3LrBxzAzr2/tMo9c
	 8BPmEJAsijeKYXLV1tenmmCqGUwTWzc0fESqSFucyb93CyBrk5ZsUzc43oOGWBMEQV
	 BjyUBHGatBo6hWw+Q8jo8BSEHFMNGuIpmeWXbCxDUj6qID1l0kihAH3a+XdkfSuYUg
	 liIIpiK2VWr4WD0YvZ3OTkJvdEgvsoTwO8zNH3SMTTmOeYV6kUC/Ancs6RcF9bOKZZ
	 atZWo6sjsGg+g==
Date: Sat, 12 Dec 2026 18:47:24 +0000
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>, "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: [REGRESSION] stable 5.10+: hci_qca oops in qca_close() on unbind; please backport 21139b3ac62a
Message-ID: <G3Xw3NyPAgmXZsDjQH4tU2uS8QdQspfzFZ7_gCKdCbvxt2UOiN87itpBBIrEBVvbcCqNSAy5pguTtfkeVdjuQUXKO8t46Xq3bloTNrM2fqI=@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 0e83826ac28b5dda350cf9a6824faed583ea4e44
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

eeca795cec6d ("Bluetooth: hci_qca: fix use-after-free in ibs debugfs
files") carries Cc: stable and was backported, but the commit its
cleanup relies on was not. On the stable trees, unbinding a QCA serdev
Bluetooth controller now oopses in qca_close(). Seen on v7.3.7:

  Unable to handle kernel NULL pointer dereference at virtual address 00000=
00000000098
  Internal error: Oops: 0000000096000004 [#1]  SMP
  CPU: 6 UID: 0 PID: 6070 Comm: bash Tainted: G        W           7.3.7-sd=
m845-omamobile #1-omamobile PREEMPT
  Hardware name: OnePlus 6 (DT)
  pc : down_write+0x38/0xac
  lr : __simple_recursive_removal+0x6c/0x1cc
  Call trace:
   down_write+0x38/0xac (P)
   __simple_recursive_removal+0x6c/0x1cc
   simple_recursive_removal+0x20/0x30
   debugfs_remove+0x68/0x90
   qca_close+0xd8/0x130 [hci_uart]
   hci_uart_unregister_device+0x74/0xd4 [hci_uart]
   qca_serdev_remove+0x54/0x6c [hci_uart]
   serdev_drv_remove+0x40/0x54
   device_release_driver_internal+0x18c/0x304
   device_driver_detach+0x24/0x38
   unbind_store+0xd0/0x104
   drv_attr_store+0x48/0x64
   sysfs_kf_write+0xa4/0xcc
   kernfs_fop_write_iter+0x108/0x1ac
   vfs_write+0x2c4/0x488
   ...

By the code: hci_uart_unregister_device() in these trees calls
hci_free_dev() before hu->proto->close(). The last put releases the
hci_dev, and its release (hci_release_dev(), hci_cleanup_dev() on
5.10.y) removes hdev->debugfs recursively, with the "ibs" directory
that qca_debugfs_init() created in it. qca_close() then hands the
dentry it kept for "ibs" to debugfs_remove_recursive().

Mainline is not affected: 21139b3ac62a ("Bluetooth: hci_serdev: Fix
use-after-free in hci_uart_unregister_device()") closes the protocol
before freeing the hci_dev, but it has no Fixes: or Cc: stable tag, so
it was not picked up.

Please apply to the stable trees that have eeca795cec6d:

  21139b3ac62ab1599d22e5b33cf571f9ea4193cf
  Bluetooth: hci_serdev: Fix use-after-free in hci_uart_unregister_device()

What I checked:

- The oops above, once, on a OnePlus 6 (SDM845, WCN3990 on serdev),
  from "echo serial0-0 > /sys/bus/serial/drivers/hci_uart_qca/unbind",
  after the controller's setup had failed ("QCA TLV with error stat
  0x0 rtype 0x4 (0x5)"). The kernel is a v7.3.7-based SDM845 tree;
  its drivers/bluetooth/hci_qca.c, drivers/bluetooth/hci_serdev.c and
  net/bluetooth/hci_core.c are identical to v7.3.7's. By the code, any
  unbind or removal of hci_uart once qca_setup() has created "ibs"
  takes the same path, whether the setup succeeded or not.
- v5.10.276, v5.15.227, v6.1.194, v6.6.164, v6.12.121, v6.18.67 and
  v7.3.8 all have eeca795cec6d and still call hci_free_dev() before
  hu->proto->close() (read, not run).
- 21139b3ac62a applies cleanly to hci_serdev.c of each of those seven
  tags (patch only, not built or run). I have not run it on the phone
  yet; I can test it on 7.3.y and report back.

This was found and analysed with the help of an AI assistant (Claude);
the oops is from my own phone.

Thanks,
Yun Wang

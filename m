Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798808969;
	b=vKK2tTl3irHhtYSV3tCY9LT5zKF3AzgWAqIpFaPTz3T0MyRAScZNz4TktKcBvcnTaXYh
	 FTXIPF5vuFqaooXQ/q/XdDSoSKQQwQRlNf6UqJNKAaFZ0hXa3iClFd9qqQxchQV+XtBZh
	 zKLKvmo5XFQgajgbRb59aetPrBPZ8yoPqiTXmmPbmW+YgMene1bVZ5hL4z+zfAQ0rXhvR
	 e3mfUC4fm9l6fh9BiANPPP+rIPvWlViIJ8WmgtmCvA+6Jg7XL61npuZ8szZOsdylKs3FT
	 3e7+06ZoXeM6NK+s9rWRkDoFnMp0bOLaSYkLFgaQKXmTUwTWVppCPUtMz5nS9v/J0AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798808969;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=O9VrLjD0EMclqanwL/nVrwfaQXycT1w5Ei9L4REgaDo=;
	b=Wm7ImYdrxy6FXzmb6r1b2T7n2N3snCi44TNcRHpWeMgfrBS/wqs5mf7fNOgX4hajLAPQ
	 hGGqVs/OupAslg3EWpZkPkvxnrWrEvdIKchJpzlJLVP+YLTz9UUcIuB5X+pKTp97D6oFJ
	 5aVsvOPkgNFtKelyWPqXymn5bJU8b/tXofTkazQOQg+Xsfr4YkO65/T2H00hqpj6WChVr
	 iIJ/Bw/qu6KTRfLxSGzy+uDXO7TRkUqhPTNLojzM9sfgkURwDSPuPaDEn3GXiEgJ15N4X
	 IWvPMUTw9gR22QRXg+LZXLFzlTFj9uwVrtshTMDVaQP/0GPpiitoeW1lBZo+B2dGnwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b="F/uyF/lO";
	arc=none smtp.remote-ip=109.224.244.118
Received: from mail-244118.protonmail.ch (mail-244118.protonmail.ch [109.224.244.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A49B606A31F;
	Fri,  1 Jan 2027 13:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A49B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=F/uyF/lO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798808966; x=1799068166;
	bh=O9VrLjD0EMclqanwL/nVrwfaQXycT1w5Ei9L4REgaDo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=F/uyF/lOdCUiardbOSsGzz/ZnUfUyddSo1wmWZtAUucZSS4ggQZzbT9Qyob4iMCIo
	 gSvzBwNDKo+GFKIuTjDF9QFYTe1BgyP358t2pv9IEZTaM5jcWBBpo+ea4Iup40zmeP
	 DUfSUrLxhdfb0ld8UA/9B9U7vpLNcXEqi0l/JqSzu9VFgVO/7I1n+CKgOev8V+QWCz
	 eDYCCWWTG1Pl6Bu/riUVqadW8fkUM2qh71SXj96Ai5JUpw5o8gnGGpTi7TtGnaJXTB
	 pYkOKUmhZrF5gtgHhOwnSw2T0ZZhvemUJaTTNTV6Cpuwp0NnehlMf0JmChyb7BlYVK
	 5PnSDWBQrZWJA==
Date: Fri, 01 Jan 2027 13:09:20 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.1.y v3 0/3] Bluetooth: hci_serdev: fix hang when unbinding during setup
Message-ID: <20270101130909.3415159-1-arsenova@a7snv.com>
In-Reply-To: <2026-12-30-1-daily-reply-0001@kernel.org>
References: <mjDo960Edrk-ApEpEpPDNxU3JgaJ6m3yYhLQxHYvi-ocfRrny8YvCImbSQCMkspnAcpGh3uTe5udsN76UBmzkQ2jEtJXWkYNHwMtOOFHK70=@a7snv.com> <2026-12-30-1-daily-reply-0001@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 84f4367c5887bda323eab0449ffd78f8d2572f8f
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

These are the backports for 6.1.y, on top of 6.1.197. v3 fixes the race
in patch 3 that Sashiko found [1].

6.1.197 has 21139b3ac62a ("Bluetooth: hci_serdev: Fix use-after-free in
hci_uart_unregister_device()"). It fixes the oops I reported, but now
unbinding hci_uart_qca during the controller setup can hang forever.
Patch 3 fixes that. Patches 1 and 2 keep hci_qca from using the serial
port after it is closed or could not be reopened; 7.3 and 6.18 already
have them.

Upstream, patch 3 comes after ee43bade37c4 ("Bluetooth: hci_serdev:
serialize flush with transmit work") and 62fd917f6d2d ("Bluetooth:
hci_serdev: stop write_work before closing the port"). Both need
disable_work(), which 6.1.y does not have. Patch 3 is adapted to work
without them, and the two races they fix stay open.

Tested on 6.1.197 in arm64 QEMU with KASAN and lockdep and an emulated
WCN3990. Boots that hung while unbinding during setup:

  Unbinds per boot                  6.1.197     with the series
  10, at fixed delays after bind     4 of 8       0 of 8
  14, aimed at the baudrate change   4 of 4       0 of 4

When reopening the port fails (forced with a test-only change in
serdev-ttyport), KASAN reports a UAF in all 6 boots of 6.1.197 and in
none of 6 with the series.

The same tests pass with 54334774f6fa ("Bluetooth: hci_serdev: serialize
receive callbacks with protocol teardown") from the stable queue added.

Two problems remain:
- Unbinding during setup can leave the regulators on and print a warning
  from _regulator_put(): in 15 of 15 boots with the series, in 0 of 15
  without it. 9ff5ff0b9175 ("Bluetooth: hci_qca: Fix BT not getting
  powered-off on rmmod") fixes that. 6.18.y and 6.12.y do not have it
  either, so I will send it separately for all four trees. This series
  can go in first.
- An older race: qca_serdev_remove() powers the chip off while setup may
  be reopening the port. Michael McAllister's pending series [2] fixes
  it.

Changes since v2 [3]:
- Patch 3: split __hci_uart_flush() out of hci_uart_flush(), so that
  hci_uart_close() checks HCI_UNREGISTER only once.
- Based on 6.1.197.

[1] https://lore.kernel.org/all/sashiko-outbox-288864@kernel.org/
[2] https://lore.kernel.org/all/179571958163.81221.3368253997777320112.wcn3=
950-poweroff-v4-0@michaelmcallister.org/
[3] https://lore.kernel.org/all/20261226113552.1325999-1-arsenova@a7snv.com=
/

Ibrahim Abdelkader (1):
  Bluetooth: hci_qca: Do not write to the serial port after it is closed

Michael McAllister (1):
  Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer

Shuai Zhang (1):
  Bluetooth: hci_qca: Don't use the serdev port after a failed reopen

 drivers/bluetooth/hci_qca.c    | 47 ++++++++++++++++++++++++++--------
 drivers/bluetooth/hci_serdev.c | 33 ++++++++++++++++++------
 2 files changed, 62 insertions(+), 18 deletions(-)


base-commit: 711867e49b17461b56324210dc09b65cd7417bb8
--=20
2.98.0



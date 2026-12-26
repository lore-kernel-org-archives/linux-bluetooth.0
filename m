Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284415;
	b=X030P3nzxlyIeH1yTmH0yxo1dZE+6FpNvzJ56i9if64qlm90L9+SRzqS3TtwxyDITw9s
	 7DTxZ5VJhT2pepVcxanMMU1VZ4xEeRuPMLSfT5bKh8T7PGn5r9xifM/vSt5hENZ/AFK8X
	 NBleO168Fd7by8DSbdN4eRj/ZyfjfLsS5zbWrRPrjwzHkjdzHezhJB5f6X80BfjC3VbAs
	 wBOrIJEmZAlHS4S21zCj0xlELiDkEVRBmB/6ML1XV5jBNZJGFnhrIfvvb/Dv8u9dpY/GU
	 sQOgoeXHbdQnWkyBPNJs3eZmA1mUN4hSJk0UtDZ+uYnipx64iqhbJJWTKvVzldqt5sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284415;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=bpUNUvNIBBS3PEeuBHd0IZk6hzpHWGtUV0to/huunJ4=;
	b=37l2+4ILB5xVpv0MRGzECiXtsCixtbEvwEJR80HFKyjMXod7eBojDKNIviq+s/5AXaZ4
	 WFgSTcVA04g/Vv8MmfIdBm94Klj+lOdUELXs5SnpIpZbQNOzk3GXicDB4drgNzZnUhPr8
	 oNws7qzsMnUrHKAfvC5ZVq7058/wXSnxvPy/3fJUccFuQxP8ybjU6W/lcvdrsA8GtIIUq
	 C3HwtwRKDK+2e+vTj686kkKjo0LRydGqodV1mBJZzmhHsnFYeW0FMcroc/zMwjElmP27U
	 toXu/YquiuRGQFrcYQICZsvBPzq7nOZhyjzxRaFMuYtrwWnK3lR9AUX8Mucu/0Qekag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=hv4L8ylB;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05AF606A31F;
	Sat, 26 Dec 2026 11:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05AF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=hv4L8ylB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798284413; x=1798543613;
	bh=bpUNUvNIBBS3PEeuBHd0IZk6hzpHWGtUV0to/huunJ4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=hv4L8ylBMQcKfvwRM+jRYbwacrdD7fEW88aPc+0S4/p6Jw+/qNCmjwHYwH32H6Agz
	 MlOvm7vkjkay5Z2NN7+FrHjXKEArxz+6U1tC6n9W8Scm4tJ/5xvOpYuE49GLexxMc4
	 g8NRpoedRWkoqfvbMmNFXaLMnAedHtspxrhXfL/eq066J5gkfyAhy4h2M+3Urtrx5a
	 Rv8Zmn3UtKyE7+vv+N02xYgQR5PTNYhMk92sr0M2ZzFN+wo1Ft3MUNqYfobUMBFtkP
	 jEjjjInUDiwhaXpCKL5sJcj0a45RyXqyaFhwAl1RaUHx2YFp93nGd9OnCBcaYpoGyK
	 VN16nxvvSYV6Q==
Date: Sat, 26 Dec 2026 11:26:49 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Zhao Li <enderaoelyther@gmail.com>, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.12.y v2 0/5] Bluetooth: hci_serdev: fix hang when unbinding during setup
Message-ID: <20261226112640.1319452-1-arsenova@a7snv.com>
In-Reply-To: <2026-12-25-1-daily-reply-r2-0001@kernel.org>
References: <20261224174346.3616894-1-arsenova@a7snv.com> <2026-12-25-1-daily-reply-r2-0001@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: b04892fac45d6c21df841cac23da64273dc15ca0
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

These are the backports for 6.12.y, on top of 6.12.123. v2 takes
45e28b01e4d0 ("Bluetooth: hci_qca: Don't use the serdev port after a
failed reopen") whole, before the patches that need it, as you asked.

6.12.123 has 21139b3ac62a ("Bluetooth: hci_serdev: Fix use-after-free in
hci_uart_unregister_device()"). It fixes the oops I reported, but now
unbinding hci_uart_qca while the controller setup is still running can
hang forever. Patch 5 fixes that and needs patches 2 to 4. Patch 1 keeps
hci_qca from writing to the serial port after it is closed. 7.3 and 6.18
already have patches 1 to 4.

Tested on 6.12.123 in arm64 QEMU with KASAN and lockdep, hci_uart_qca
bound to an emulated WCN3990 on a serdev UART. Boots that hung while
unbinding during setup:

  Unbinds per boot                    6.12.123   with the series
  10, at fixed delays after bind       4 of 8         0 of 8
  14, aimed at the baudrate change     4 of 4         0 of 4

Unbinding after setup works too, in 3 boots with the series: adapter up,
adapter down, HCI socket and "ibs" debugfs file held open, and 10
bind/unbind cycles.

For patch 2 I made reopening the port fail, with a test-only change in
serdev-ttyport. On 6.12.123 and with v1, KASAN reported a use-after-free
in all 6 boots each. It is not the NULL pointer from the commit message,
because ttyport_open() does not clear serport->tty in 6.12.y. With v2 it
reported nothing in 6 boots, and the adapter came up once the port could
be opened again.

The same tests also pass with 54334774f6fa ("Bluetooth: hci_serdev:
serialize receive callbacks with protocol teardown") applied, in 14
boots.

The older race I mentioned on December 15 is still there:
qca_serdev_remove() powers the chip off while setup may be reopening the
port. Patch 2 makes it harder to hit: with two test-only delays that
widen it, KASAN reported it in 1 of 32 unbinds, with v1 in 16 of 32.
Michael McAllister's pending series "Bluetooth: qca: Power off WCN3950
safely" (v4) [1] fixes it.

The backports and the tests were done with the help of an AI assistant
(Claude).

Changes since v1 [2]:
- Patch 2 is new. v1 had only its hci_serdev.c hunk, folded into the
  next patch.
- Patch 3 no longer has that hunk and now matches the upstream commit.
- Patches 1, 4 and 5 are the same as patches 1, 3 and 4 of v1.

[1] https://lore.kernel.org/all/179571958163.81221.3368253997777320112.wcn3=
950-poweroff-v4-0@michaelmcallister.org/
[2] https://lore.kernel.org/all/20261224174346.3616894-1-arsenova@a7snv.com=
/

Ibrahim Abdelkader (1):
  Bluetooth: hci_qca: Do not write to the serial port after it is closed

Michael McAllister (1):
  Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer

Shuai Zhang (1):
  Bluetooth: hci_qca: Don't use the serdev port after a failed reopen

Zhao Li (2):
  Bluetooth: hci_serdev: serialize flush with transmit work
  Bluetooth: hci_serdev: stop write_work before closing the port

 drivers/bluetooth/hci_qca.c    | 47 ++++++++++++++++++++------
 drivers/bluetooth/hci_serdev.c | 61 ++++++++++++++++++++++++++++------
 2 files changed, 88 insertions(+), 20 deletions(-)


base-commit: 013075f5de70b3c9e3d12bd3fd15e18faad91552
--=20
2.98.0



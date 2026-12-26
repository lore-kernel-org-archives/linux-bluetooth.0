Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284966;
	b=NBbsv52PI1gGhqg8rwrYYUdKfkFU/MI0RygSPJ6jPFwDsU11kKfw627Dao8OSzxWMU8z
	 tBX/4Ff0uKwpXyNGXJYLtFFe83aWZLIuD5kMgdHQz+/2rEPZ5BwCt7X4ELK1W154betSU
	 +5hqipqkjKy58sMSCGEElI4gA4FLYJrJup+RUO4Y/w+bxB67kLgMg1WZnCMsCjBVeG5cT
	 mLbi0WvVE9JcVFVxzRk6cKRztgfdsdn3WNMUeYIocGwLmIcAksNL6SbRoPJSRTNgOuwe8
	 beqhXu944nx9vVXR3glsbDwbcg4Xk2knOcj/X2APiI7renQzUN7onKc7be4IEcSvDIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284966;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=GylcgAfimgIIlTA4J6u2uFeTUGMcGKRjpgZ/39M59Jw=;
	b=tc/HHQneD3QSHyRIbFACmzQ2M3SkU9V8ZEjYZP5hnxX/4+obFGKyvJd9StcVI1yroGDU
	 fOgk8+OdUsCpTYZafBxk+v6Y5Hwf+sq0xvgc8n+QEN/NqKNd1In4cxO3/CIYF/W3Yg7eF
	 GFaBFKzqrJgjTR3DTlSI3zcJPBYHcI5fuNdKO4tsQp7KUoP9utvI7Q8oNMLxVY+K39QJB
	 13ZtK433EftTVJ9bvRGX+hfK+G90PHXm4GxfTNrN94sCuv0vlE2j5ZjfngF6GIzYjaYH0
	 1N1vUzxLQ4E3jeSNwlgFQeI+TccuNy96bCJbIftY/ru8+GmTBsRAYCX2eeVwdisx3Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=McK0loST;
	arc=none smtp.remote-ip=109.224.244.120
Received: from mail-244120.protonmail.ch (mail-244120.protonmail.ch [109.224.244.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D33606A320;
	Sat, 26 Dec 2026 11:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D33606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=McK0loST
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798284962; x=1798544162;
	bh=GylcgAfimgIIlTA4J6u2uFeTUGMcGKRjpgZ/39M59Jw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=McK0loSTelb1ZxMT0CiTmc+yklg7hvUwI1F4Z1rZgVsuVlKhMltmiiXnp1aZmB2e7
	 6MWSADQdgHuilhHed8gdlitFm1UD7UnQmu52sMfEZ3VqbL0706q4no+lNrkMMJa6r5
	 gjuoqMpS4mflI1CpiRHOWNsYCafUdgM/UG3hgktA+/Sp8hLlNIev34rJikrTZkZQ5K
	 9ko4W3wJzthauzgFTssNV9YGcpgd0nyokheXOdeEuT9bk+94Gq4ckjfzzbM2+L20FX
	 lc9CEazzVB8ohCXnEqH66i6AnmJ07QHlImyTq7gvCbcy/StP23S6tbE4FpEEmyfl8p
	 bsGVukiXLq6Fg==
Date: Sat, 26 Dec 2026 11:35:58 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.1.y v2 0/3] Bluetooth: hci_serdev: fix hang when unbinding during setup
Message-ID: <20261226113552.1325999-1-arsenova@a7snv.com>
In-Reply-To: <2026-12-25-1-daily-reply-r2-0001@kernel.org>
References: <20261224174346.3616894-1-arsenova@a7snv.com> <2026-12-25-1-daily-reply-r2-0001@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 72e4db9fb99474b4db0be7500d0619900de6cc0b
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

These are the backports for 6.1.y, on top of 6.1.196. v2 adds
45e28b01e4d0 ("Bluetooth: hci_qca: Don't use the serdev port after a
failed reopen"), like v2 for 6.12.y.

6.1.196 has 21139b3ac62a ("Bluetooth: hci_serdev: Fix use-after-free in
hci_uart_unregister_device()"). It fixes the oops I reported, but now
unbinding hci_uart_qca while the controller setup is still running can
hang forever. Patch 3 fixes that. Upstream it comes after ee43bade37c4
("Bluetooth: hci_serdev: serialize flush with transmit work") and
62fd917f6d2d ("Bluetooth: hci_serdev: stop write_work before closing the
port"). Both need disable_work(), which 6.1.y does not have, so patch 3
is adapted to work without them, and the two races they fix stay open.
Patch 1 keeps hci_qca from writing to the serial port after it is
closed; 7.3 and 6.18 already have patches 1 and 2.

Tested on 6.1.196 in arm64 QEMU with KASAN and lockdep, hci_uart_qca
bound to an emulated WCN3990 on a serdev UART. Boots that hung while
unbinding during setup:

  Unbinds per boot                    6.1.196    with the series
  10, at fixed delays after bind       2 of 8         0 of 8
  14, aimed at the baudrate change     4 of 4         0 of 4

Unbinding after setup works too, in 3 boots with the series: adapter up,
adapter down, HCI socket and "ibs" debugfs file held open, and 10
bind/unbind cycles.

For patch 2 I made reopening the port fail, with a test-only change in
serdev-ttyport. With v1, KASAN reported a use-after-free in all 4 boots.
It is not the NULL pointer from the commit message, because
ttyport_open() does not clear serport->tty in 6.1.y. With v2 it reported
nothing in 6 boots, and the adapter came up once the port could be
opened again.

The same tests also pass with 54334774f6fa ("Bluetooth: hci_serdev:
serialize receive callbacks with protocol teardown") applied, in 12
boots.

Unbinding during setup can leave the regulators on and print a warning
from _regulator_put(), because setup turns them on again after the
driver has turned them off. Before 21139b3ac62a that was so too. 6.1.196
did not do it in my tests (0 of 15 boots), because setup fails there
when it is interrupted; with the series setup can finish again, and the
warning is back (14 of 15 boots). Powering off in qca_close(), as
upstream does since 9ff5ff0b9175 ("Bluetooth: hci_qca: Fix BT not
getting powered-off on rmmod"), makes it go away. That is not part of
this series.

The older race I mentioned on December 15 is still there:
qca_serdev_remove() powers the chip off while setup may be reopening the
port. Patch 2 makes it harder to hit: with two test-only delays that
widen it, KASAN reported it in 4 of 90 unbinds, with v1 in 30 of 90.
Michael McAllister's pending series "Bluetooth: qca: Power off WCN3950
safely" (v4) [1] fixes it.

The backports and the tests were done with the help of an AI assistant
(Claude).

Changes since v1 [2]:
- Patch 2 is new.
- Patches 1 and 3 are the same as patches 1 and 2 of v1.

[1] https://lore.kernel.org/all/179571958163.81221.3368253997777320112.wcn3=
950-poweroff-v4-0@michaelmcallister.org/
[2] https://lore.kernel.org/all/20261224180843.4019872-1-arsenova@a7snv.com=
/

Ibrahim Abdelkader (1):
  Bluetooth: hci_qca: Do not write to the serial port after it is closed

Michael McAllister (1):
  Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer

Shuai Zhang (1):
  Bluetooth: hci_qca: Don't use the serdev port after a failed reopen

 drivers/bluetooth/hci_qca.c    | 47 ++++++++++++++++++++++++++--------
 drivers/bluetooth/hci_serdev.c | 24 ++++++++++++-----
 2 files changed, 55 insertions(+), 16 deletions(-)


base-commit: bba45698ca6fbf59c8640ade52f99d6085ef2b71
--=20
2.98.0



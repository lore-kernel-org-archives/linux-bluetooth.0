Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284639;
	b=nlDEjgXj1akpJmmFkxf9320irKMv9hEPoepZpZSuxbGjdzcovyUZNNO25ghJTOlO8+yo
	 WDxvClqLpKgFlkIaySGF/Vo3iHwp75ZYqy9TVS/QRfaF3hDutxN1ntj3ueuvfN/RRBhIi
	 ya3NQ3FHu6wQfSazkiawNlJlJTuQbzz0+85UcQWXB42CXjJUW/rph/MtOxVKTIPp55fgW
	 XbfDsMY+e0QjVxQatk8dc7c7xBNMDzopjeZXOsG/qvaSuXAZCOr5MK0uLvGusC9hmGaRJ
	 NFwwgIokLe6Ra9UTmcUc8fjyHKK5qjC/NTITSmysJK84+qNr7RYeUFRwCcn947yuaxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284639;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=OO1xkRcQqiVWHJh//d4iT4T9RGC6qPMcjLJdVFxDk4E=;
	b=lp4tDK+rXr0WPHz74bw3Jz110Fes6MsYtth3w7ErMZgM2UNfnWfLBKGDdlVlO8Bx7MWB
	 6nafNVQbFCVhDbz8Chc0weQ4oZUtBmvpE6BoeGq3J5uo8lsCR3zAjUIxM1MoAS0fIlLN9
	 wuMDAaKMm7vCpbBjtDIf8GeUxf6ENvdWOwMZ2xk5aGkR6peM3lNJNNCp5A6s/ZqEj4Eec
	 i73ntnvOjfbwVwd0eDzGU2gHTRtn32ZTamiOLkiBlU9h8s12ezJ0zZiU1KYNI5l9Uwxyy
	 MxI7ddCsxzClIWob1NvNfA4xBw5Z9stHwIjmOnM3Yp4/A8IfbZZRLNDb5NIRbUgzFMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=e4VNnoTk;
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6E4606A321
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 11:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6E4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=e4VNnoTk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798284636; x=1798543836;
	bh=OO1xkRcQqiVWHJh//d4iT4T9RGC6qPMcjLJdVFxDk4E=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=e4VNnoTkRtImZhNNwa6SpjbzOGPqMbdsoZMqVFwS3Y9WZ62XbbnF4YDaYbiPCqMnC
	 f1ztDsXyw5do507WVHj5DRgbPqoN5l3m4vokuebataS2mCv00MpdByCCYII4ky5duf
	 1qMNG2CoYpYTnE34Lvi5zJI5BclpmBgUSVozTU8jvyK1TOMswERMj7XBV2qotQC9Fm
	 JLpT294N13EQND/1A5rM2WpLYCsE6akon5qbf1ci95abq35Q7s3klmQqDYjrnn8l4Z
	 3vI+jtyY9m1/VG/M3a+0uLZlOLEy9s6u00MXZPI1fo1NIAUIxPZtl93W2h8FJYHTxb
	 ejnjtUmrfsmXw==
Date: Sat, 26 Dec 2026 11:30:28 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.6.y v2 0/3] Bluetooth: hci_serdev: fix hang when unbinding during setup
Message-ID: <20261226113021.1323598-1-arsenova@a7snv.com>
In-Reply-To: <2026-12-25-1-daily-reply-r2-0001@kernel.org>
References: <20261224174346.3616894-1-arsenova@a7snv.com> <2026-12-25-1-daily-reply-r2-0001@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 53ac4d236b72fd01278a6f853700c37887ee49d6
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

These are the backports for 6.6.y, on top of 6.6.166. v2 adds
45e28b01e4d0 ("Bluetooth: hci_qca: Don't use the serdev port after a
failed reopen"), like v2 for 6.12.y.

6.6.166 has 21139b3ac62a ("Bluetooth: hci_serdev: Fix use-after-free in
hci_uart_unregister_device()"). It fixes the oops I reported, but now
unbinding hci_uart_qca while the controller setup is still running can
hang forever. Patch 3 fixes that. Upstream it comes after ee43bade37c4
("Bluetooth: hci_serdev: serialize flush with transmit work") and
62fd917f6d2d ("Bluetooth: hci_serdev: stop write_work before closing the
port"). Both need disable_work(), which 6.6.y does not have, so patch 3
is adapted to work without them, and the two races they fix stay open.
Patch 1 keeps hci_qca from writing to the serial port after it is
closed; 7.3 and 6.18 already have patches 1 and 2.

Tested on 6.6.166 in arm64 QEMU with KASAN and lockdep, hci_uart_qca
bound to an emulated WCN3990 on a serdev UART. Boots that hung while
unbinding during setup:

  Unbinds per boot                    6.6.166    with the series
  10, at fixed delays after bind       1 of 8         0 of 8
  14, aimed at the baudrate change     4 of 4         0 of 4

Unbinding after setup works too, in 3 boots with the series: adapter up,
adapter down, HCI socket and "ibs" debugfs file held open, and 10
bind/unbind cycles.

For patch 2 I made reopening the port fail, with a test-only change in
serdev-ttyport. With v1, KASAN reported a use-after-free in all 4 boots.
It is not the NULL pointer from the commit message, because
ttyport_open() does not clear serport->tty in 6.6.y. With v2 it reported
nothing in 6 boots, and the adapter came up once the port could be
opened again.

The same tests also pass with 54334774f6fa ("Bluetooth: hci_serdev:
serialize receive callbacks with protocol teardown") applied, in 12
boots.

Unbinding during setup can leave the regulators on and print a warning
from _regulator_put(), because setup turns them on again after the
driver has turned them off. Before 21139b3ac62a that was so too. 6.6.166
did not do it in my tests (0 of 15 boots), because setup fails there
when it is interrupted; with the series setup can finish again, and the
warning is back (15 of 15 boots). Powering off in qca_close(), as
upstream does since 9ff5ff0b9175 ("Bluetooth: hci_qca: Fix BT not
getting powered-off on rmmod"), makes it go away. That is not part of
this series.

The older race I mentioned on December 15 is still there:
qca_serdev_remove() powers the chip off while setup may be reopening the
port. Patch 2 makes it harder to hit: with two test-only delays that
widen it, KASAN reported it in 3 of 90 unbinds, with v1 in 22 of 90.
Michael McAllister's pending series "Bluetooth: qca: Power off WCN3950
safely" (v4) [1] fixes it.

The backports and the tests were done with the help of an AI assistant
(Claude).

Changes since v1 [2]:
- Patch 2 is new.
- Patches 1 and 3 are the same as patches 1 and 2 of v1.

[1] https://lore.kernel.org/all/179571958163.81221.3368253997777320112.wcn3=
950-poweroff-v4-0@michaelmcallister.org/
[2] https://lore.kernel.org/all/20261224180335.3999269-1-arsenova@a7snv.com=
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


base-commit: 92d8838b168bf8ed26c1ac4cc2704287f121cb75
--=20
2.98.0



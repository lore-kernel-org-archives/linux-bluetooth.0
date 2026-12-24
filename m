Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798135739;
	b=lagXhDbSggZSaRDLZ2lScL6BhAxxvd+tSb58Rwkxwj8SbKUzbpdT65aLf8a6TceOwqf2
	 mHx5nE4HXrTJQ7hYox6hoaJ+w+Mj/ILQQ8d5FdBEBlb8Ttv3DhcTX9VHKQPc3l9hzGD4d
	 JMU7TIRWZhUChUGGJlXbBUZ1R2+DGBUMgKjZjDA+F4SFdwZpZkaSMJIpfbe6DHdqPcnV2
	 SHgAaWMSd/mFi9l2Bk+x2XE/l+5anqK40EiYNmtjtMxN4Hxwl/Z2OuZMRft2w6Z9+ccoy
	 bolJGmyOlbRch/KSHaS9LNMYLWGnERvII5W6t8PunnX7theRHCcV3Sr7rILuaNnLYbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135739;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nQGpUlqPRJ1mif/FPp8WnrsxTc3w+wBzKw1Oazp3S1s=;
	b=K4SD311znt5CyVqZYhl46rGFaPDsoVaCz2YjuY3ofi3cWnBck66kcuEgIlUhJBdNWhhL
	 8VwTyXQZQU7NE8zFU0lBUP7tYnIVPpmzmWE3qG5yY7z/Jt5N7K8H5+PqmmzjsN1w0xNjL
	 43DIb96FmICq6UDTlfY0l1+V5gK4euIqjM4TDFjP+wFvTKGi1LsHlKqEyoVST+yiV/1XB
	 UUNyQApur4mp4a9GRqUb+zv7tTM7lLcQKKsRZHFxqTVykJmwXvfp6inWL71TyfKo/Vn3N
	 ole7NB+RK1tIw0DlRtVGyC2DKh1u4nPVLn+x0kpFuUTUijeUbi2BzjNeKCCKk0LnmCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=rtV+HkxB;
	arc=none smtp.remote-ip=185.70.43.98
Received: from mail-4398.protonmail.ch (mail-4398.protonmail.ch [185.70.43.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D129606A321;
	Thu, 24 Dec 2026 18:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D129606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=rtV+HkxB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798135736; x=1798394936;
	bh=nQGpUlqPRJ1mif/FPp8WnrsxTc3w+wBzKw1Oazp3S1s=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=rtV+HkxBQOubUyPaca6Vd3Q3gX+JUDKXcpU0OBgmEq4oS8dpw/CGMW3AGoA7DeyJU
	 vWjNqhUg34wzYkepPMEJnKRz4qFy3Oaoa8e5rDg4C8X5Ur1dCb7m+8R5uxHcfidkj1
	 YQ7RSTsNen5z70LdC2wiH5cZ8Hf5zAPXSgoYNPhAE81I2DzLIkC8MWkIHefyXLlwx5
	 g97C0azvJ7JhErZ0V3z82Icyu7Vsn1JWjL3TUN9e04DocnrCUgcFTW/XfwG4oVdw4q
	 B7MJlDLHRMJaMjOxy6AnITUra2BJ0wpywYOVVgMC/BlLYhdv5/8KbS88Ja61UR+fvC
	 wOxbRF542ZFYQ==
Date: Thu, 24 Dec 2026 18:08:50 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev
Subject: [PATCH 6.1.y 0/2] Bluetooth: hci_serdev: fix hang when unbinding during setup
Message-ID: <20261224180843.4019872-1-arsenova@a7snv.com>
In-Reply-To: <2026-12-23-1-daily-reply-0005@kernel.org>
References: <20261215115054.4052254-1-arsenova@a7snv.com> <2026-12-23-1-daily-reply-0005@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 56b103a53c8e7b463e02280b1fdd69a43ae6d128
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

These are the backports for 6.1.y, on top of 6.1.196.

6.1.196 has 21139b3ac62a ("Bluetooth: hci_serdev: Fix use-after-free in
hci_uart_unregister_device()"). It fixes the oops I reported, but now
unbinding hci_uart_qca while the controller setup is still running can
hang forever. Patch 2 fixes that. Upstream it comes after ee43bade37c4
("Bluetooth: hci_serdev: serialize flush with transmit work") and
62fd917f6d2d ("Bluetooth: hci_serdev: stop write_work before closing the
port"). Both need disable_work(), which 6.1.y does not have, so patch 2
is adapted to work without them. Patch 1 keeps hci_qca from writing to
the serial port after it is closed; 7.3 and 6.18 already have it.

Tested on 6.1.196 in arm64 QEMU with KASAN and lockdep, hci_uart_qca
bound to an emulated WCN3990 on a serdev UART. Boots that hung while
unbinding during setup:

  Unbinds per boot                    6.1.196    with the series
  10, at fixed delays after bind       2 of 8         0 of 8
  14, aimed at the baudrate change     4 of 4         0 of 4

Unbinding after setup works too, in 3 boots with the series: adapter up,
adapter down, HCI socket and "ibs" debugfs file held open, and 10
bind/unbind cycles.

Unbinding during setup can leave the regulators on and print a warning
from _regulator_put(), because setup turns them on again after the
driver has turned them off. Before 21139b3ac62a that was so too. 6.1.196
did not do it in my tests (0 of 15 boots), because setup fails there
when it is interrupted; with the series setup can finish again, and the
warning is back (15 of 15 boots). Powering off in qca_close(), as
upstream does since 9ff5ff0b9175 ("Bluetooth: hci_qca: Fix BT not
getting powered-off on rmmod"), makes it go away. That is not part of
this series. A rarer warning, from _regulator_disable(), was in 1 of 15
boots both with and without the series.

The older use-after-free I mentioned on December 15 is still there:
qca_serdev_remove() powers the chip off while setup may be reopening the
port. KASAN reported it in 1 of 15 boots without the series and in 0 of
15 with it. Michael McAllister's pending series "Bluetooth: qca: Power
off WCN3950 safely" (v4) [1] fixes it.

The backports and the tests were done with the help of an AI assistant
(Claude).

[1] https://lore.kernel.org/all/179571958163.81221.3368253997777320112.wcn3=
950-poweroff-v4-0@michaelmcallister.org/

Ibrahim Abdelkader (1):
  Bluetooth: hci_qca: Do not write to the serial port after it is closed

Michael McAllister (1):
  Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer

 drivers/bluetooth/hci_qca.c    | 14 ++++++++++----
 drivers/bluetooth/hci_serdev.c | 18 ++++++++++++++----
 2 files changed, 24 insertions(+), 8 deletions(-)


base-commit: bba45698ca6fbf59c8640ade52f99d6085ef2b71
--=20
2.98.0



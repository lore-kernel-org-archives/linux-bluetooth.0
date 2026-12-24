Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126250;
	b=aYvp2RtE+AlGDFcnDa0rHZA9/N9i3Tyx8XcCf4lWtbUmr2vx7zxR3gs3dWY557x4FYkz
	 rekIVdeS8pLl/dUd0vMHFhcOoKgZYLfRAG4ki2uDNH2a5650Jzq6oC7bK7BxxWnfOajyn
	 XkdQErtCN1NAFvRl5bMwAThaQifmBBE0N22gMS+Pc96bkuWKMVCO1sewpSqYFEObvAqt3
	 5zly9ST6wdO76YMm2Mpu2AoSvR/whqlhg7sG9CkupnWghnjsv761DOBk3ck5sYh4hAfJH
	 3RjAStklFXYFw8jmlOBy1zaH3jAAW3O4ISshWy55ed83Uih0/mNpFg4cg31VyF8cuxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126250;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kKgaL2pP2oD/cDtYR1CgVhf3P7BmDFthN79LNtncTg4=;
	b=WQVX9zShFCVn9fq2E14OA7HNtUZjdxFnGi8DuMkhwhgmrD7TDXVLgcu0iWTIc7zQyRsH
	 wjDYFjMGsPZuKNiBon9Te6LHkG3z5+WTqtysHt3+lE8NNxkPFUbLjXxzJZBkZrN4Yt2fu
	 /W4yX8HylbsV9jitxCcEH/n5wusROdU8lORfgisKtbm9Tu4Tt8/HYioGSmCYtSeaDTst2
	 qSotwlAdNZQ1O2SGTmn6MwEeg8y557RTID1/sw6PPphRINOZkC0Ok+wzJsB4s5WUCftvU
	 sx8hJQpQNzxzpDqYaFKx8rrjMrM3+8hTOscNkX+O//4Je5QRU5eqwxX7pOdcndAyYAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=TX1OAH2m;
	arc=none smtp.remote-ip=109.224.244.120
Received: from mail-244120.protonmail.ch (mail-244120.protonmail.ch [109.224.244.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B2F606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 15:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=TX1OAH2m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798126246; x=1798385446;
	bh=kKgaL2pP2oD/cDtYR1CgVhf3P7BmDFthN79LNtncTg4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=TX1OAH2m6/kvFpxK8NdcMtvKbY7YLBW1wHAsI07WkReftkE2PKHP8sWaSTNXBRqmK
	 TygZFB7kLnCvSHDhlfEuXXevXYtQPHsk4C1H2gr8Wl+U+tSb4a6ZF1OmnvqIV0Dfp9
	 JJIUasMO4Sx7bgFif4AShGBPzEqQmLsQKTva1wJxWn2NBHLcTkyg0E/TfTfz3BFwZD
	 oo+AOFo/0EBWhvXhuc8UcHSZsa83webZzxxYfQlDntxXNj9GHyGyav2CkInb4zPIa4
	 hRV7NQgmPPt4laxG+eZkr0GfquGSoKVUxDa1ZQVcvLQIv6RjK34IRcwsqUuVw13GSs
	 OViLT3I/lYwmQ==
Date: Thu, 24 Dec 2026 15:30:42 +0000
To: Michael McAllister <me@michaelmcallister.org>
From: Yun Wang <arsenova@a7snv.com>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, brgl@kernel.org, enderaoelyther@gmail.com, linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, lumag@kernel.org, markus.probst@posteo.de, mka@chromium.org, phone-devel@vger.kernel.org, quic_bgodavar@quicinc.com, shuai.zhang@oss.qualcomm.com, zhaojinming@uniontech.com, "mo@mowerk.net" <mo@mowerk.net>
Subject: Re: [PATCH v4 0/4] Bluetooth: qca: Power off WCN3950 safely
Message-ID: <TOyiIXrp7tS21FY-fQV1o_iERd3q3TF6nfYndkruoS6jqfys2MO9Crt3qMbgP_hiNc8BYZ1LJXhZrwGx79V6eMIRFpYEI3umdPr7_EicxDU=@a7snv.com>
In-Reply-To: <179571958163.81221.3368253997777320112.wcn3950-poweroff-v4-0@michaelmcallister.org>
References: <179484638195.54009.1916641645532262287.wcn3950-poweroff-v3-0@michaelmcallister.org> <hvwqozj3r7n7igxw5qogu7xxya4fkhqanb334sroj37ufzdizu@qarvtlkkulmj> <179571958163.81221.3368253997777320112.wcn3950-poweroff-v4-0@michaelmcallister.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 534c03bae493c0526cca044fcb33e41cb8e44721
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

On Friday, November 27th, 2026 at 2:59 AM, Michael McAllister <me@michaelmc=
allister.org> wrote:
> On my Moto G10, turning Bluetooth off leaves its four regulator votes
> enabled. This series adds the missing WCN3950 power-off handling and fixe=
s
> the UART teardown ordering needed to send the pulse safely.

I am backporting hci_serdev and hci_qca fixes to 6.12.y, 6.6.y and
6.1.y. While testing them, I ran into a use-after-free when hci_uart_qca
is unbound while its setup is still running. Patch 2 fixes it.

Without patch 2, qca_serdev_remove() powers the chip off while the
running setup can close and reopen the same port. On mainline, if the
port is closed at that moment, the kernel oopses:

  tty_set_termios
  ttyport_set_baudrate
  serdev_device_set_baudrate
  qca_power_off
  qca_serdev_remove

The window is small: 128 unbinds during setup did not hit it on
mainline. With two msleep() calls added to widen it, mainline crashes in
4 of 4 boots. With this series on top, all 32 unbinds in 4 boots finish.

Tested on mainline (19ccdec18fd3) in arm64 QEMU with KASAN and lockdep,
hci_uart_qca bound to an emulated controller on a serdev UART:

- WCN3950, Bluetooth off and on six times, then unbind. Without the
  series, all four supplies stay on after every power-off, and unbinding
  prints regulator_put() warnings. With it, they are off every time.
- WCN3990, unbind with the adapter up, with it down, and with an HCI
  socket and a debugfs file held open, plus 130 unbinds while setup was
  still running. No crash, hang or warning.
- Patch 3, with every fourth power pulse made to fail (0 bytes written
  or -EIO). Every failure is reported and Bluetooth still comes up.
  Without the patch, the 0-byte writes go unnoticed.

Patch 1 no longer applies to mainline, because 480c38b8e2c8 ("Bluetooth:
hci_serdev: initialize HCI state before publishing protocol readiness")
moved the serdev_device_open() call in hci_uart_register_device_priv().
I only adjusted the context, the changed lines are the same as yours.

Would you consider a Fixes: tag and Cc: stable for patch 2? The order in
qca_serdev_remove() goes back to fa9ad876b8e0 ("Bluetooth: hci_qca: Add
support for Qualcomm Bluetooth chip wcn3990"). On the three stable
trees, KASAN reports the use-after-free without any msleep(). Patches 1
to 3, adapted to them on top of 0b70f26a31f3 and 9ff5ff0b9175
("Bluetooth: hci_qca: Fix BT not getting powered-off on rmmod"), fix it
there as well.

An AI assistant (Claude) helped with the analysis, the tests and this
mail.

Tested-by: Yun Wang <arsenova@a7snv.com> # QEMU, emulated WCN3950/WCN3990

--=20
Thanks,
Yun Wang


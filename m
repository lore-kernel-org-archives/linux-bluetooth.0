Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398795;
	b=UhIcptDJeo1vGeSMrowuJ6Znqn4VHLEACbz4oMgFQjEZwwz6PSokk1R9ThZO4ZGoT9La
	 vuIVBi9KBmyM7FLqM60ptbt4EfdbFa6EQcsyR+di5NZmnexUYJyE7hylHZF/dyAXBRs/y
	 Tbb95XjY1Os/MCdEM/3diU0vDLppqyXis+RW4aIgU1tUVrlUQ9y+uc/QxbizMgAcLqUrB
	 AfcT95cfaX8i67yVqeQQfVIHz4oqU0g/o8Y7vwqY9tqWUOkkccFG/wN4XOpdbXLKPUzFt
	 7sfDepsAv5EwpXVtuYHvK13A0YHC2X0dxVApv7g3s+rO4LmHTeG7YMRQAf/twduyMDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398795;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ftmeZulz3amUNROGvTBTo9Mydel/p2KM9SsurGF1CuQ=;
	b=HC1UcFtdNO8B3cBkAfyEaQbvL4IyM7zgNvDeUSOT4vgowSZ0bk4nIve0WEEqY4OXQYK6
	 ayuJA1nRej12jbFmdS+Qz+VrhCy5OZHsOkVZxS92PxWqKNv9m3PzHBXH85nlVyE0Pp3Ou
	 m6JTfJ/CHb3UAqIu179w8e/cKEyqyNGuA9jxSyDjmEPFFC6OQJ/MJ+qq7qpdPPqkHpIgZ
	 FLvufhmHKixuqYXDsZS9lVsrZnKmmPs8w3L9mhXy1Qg8yBKks8B9HV8xjbbqVwiFuP3Hj
	 k2D7Ko/oZJ7x3ABEbK+7x+mcLQrJl4k437VoFsUYV1SETxraFT96fyiXSDDvinzuY0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=WYHPxq9O;
	arc=none smtp.remote-ip=79.135.106.117
Received: from mail-106117.protonmail.ch (mail-106117.protonmail.ch [79.135.106.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC865606A31A;
	Sun, 27 Dec 2026 19:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC865606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=WYHPxq9O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798398792; x=1798657992;
	bh=ftmeZulz3amUNROGvTBTo9Mydel/p2KM9SsurGF1CuQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=WYHPxq9OpxhqALPWLeI6rBVWxJpMH9hfeUVSo2pIegaVhkFD9kAXRsQLgpnEDRmi5
	 M8WGRN4grX8ATHvsLX4SVZ832hPiGRGzyaDjIftmj/KasotFM3PWTcnBVCB5cQzbG3
	 ySBkOYndYm9Xfbf2vL0WDM/SZQWwQ9AuRZfIWmj7tCwRianYu4GVYTgH0euEVI6gkZ
	 T91rk7FEG4eWFGc/alUvXiqkfSE+QqNNDXvZkgI+u6inSJKFFHpMZnOuvJCtH7P33g
	 hapg1a6nlr/stU0ygJ/rpQlA4tytVR+BaImzTqJBQj7vxapmzzHXMJOXW0Hb2MSZ1N
	 tXEtu+4wt3DEg==
Date: Sun, 27 Dec 2026 19:13:04 +0000
To: Sasha Levin <sashal@kernel.org>
From: Yun Wang <arsenova@a7snv.com>
Cc: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Zhao Li <enderaoelyther@gmail.com>, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: Re: [PATCH 6.12.y v2 0/5] Bluetooth: hci_serdev: fix hang when unbinding during setup
Message-ID: <mjDo960Edrk-ApEpEpPDNxU3JgaJ6m3yYhLQxHYvi-ocfRrny8YvCImbSQCMkspnAcpGh3uTe5udsN76UBmzkQ2jEtJXWkYNHwMtOOFHK70=@a7snv.com>
In-Reply-To: <2026-12-26-1-daily-reply-0001@kernel.org>
References: <20261226112640.1319452-1-arsenova@a7snv.com> <2026-12-26-1-daily-reply-0001@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 594d75f2492829f8e990ccbefb5f78655dc59ac4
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

On Sat, Dec 26, 2026 at 07:48:26PM -0500, Sasha Levin wrote:
>=20
> ee43bade37c4 ("Bluetooth: hci_serdev: serialize flush with transmit
> work"), patch 3 for 6.12, makes hci_uart_flush() wait for write_work
> before it discards the UART buffer. On hci_nokia that work can sleep in
> nokia_dequeue() with no deadline, so an HCI close or reset can block.
> Mainline has the same code. This is from reading it, not reproduced.

I reproduced it, and the problem is real. When the controller stops taking =
data, close and reset hang on mainline (19ccdec18fd3) and on 6.12.123 with =
my v2. On plain
6.12.123 and on mainline just before ee43bade37c4, they return.

I don't have the hardware, so I ran the tests in QEMU with an emulated Noki=
a controller. An LLM helped me set up the tests.

>=20
> Also, sashiko found a race in patch 3 of the 6.6 and 6.1 series [1].
>=20

The race is real, but harmless: the HCI core has already flushed the UART r=
ight before. A small change to patch 3 removes it, and I'll send v3 of both=
 series with that if you'd like.

These two series do not have ee43bade37c4, so the hang above does not happe=
n there. I ran the same test on 6.6.166 and 6.1.196 with my v2, and close a=
nd reset return.

Thanks,
Yun
 

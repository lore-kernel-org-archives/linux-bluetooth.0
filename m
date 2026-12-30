Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618855;
	b=lNezcHt2kn1gFIvYhvjhMjjVkRXuNwqby8QFbq5XLlYQVmRecKX22UMcQkJOOwV1lf1h
	 nHTF1LCYAs9OUUW0Qr2RFD6Xw9/YUFXQatd8tbgjvz7hM7bVEwVsUfYc90I48JLXGRGnt
	 43KPjHgKN8PsWHpZstQ5POc0aZuT9EE6MpQLEcghYzrnzHWiWtmwvrbwnhNpicAsYoi2t
	 BWtwcwLPYBFzkuQAOSHjzoircLsDkF4bhX+adfLGRUogR3j3ZsSVzs8NO4KElXBJY+cq/
	 92SIPSFZBHXOU/HN3FfOrFwsKyCnrXHDPHtHqw4psHSTLHsJU8UNVdoiltCAlcXR7xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618855;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=g5zIbTnfKpGXovZjlBSceCPOaFu6p1h6hVn01nPMRHE=;
	b=uD977dJa/15Y2dS3jdFdweaX5ZgYhlxeaYc840Igvcowj9114xr4KF7Jg+EKjvnUi4qI
	 7PRertwNYg4EgK7JrdFLKTHcvorKs9yfj223cw57e+UNXvTWmuXikEg6yyTFGz71vNBAC
	 yZsnMDUmtzsO+ehXToKLbdkP9n5x+Vx8radp+z4Ujsu7dWz28HSbED/lMEAo34kmfPjLI
	 yUfUqaYq7d79tnZZU/32+sZggMD6BJKR0UNCk3+a5yj5ck+zE4NmDjZzssk4mfnloBc+n
	 XAfQ3nZ8/R0AbYVUe7fHGgzb3+GDAO++z5aBy5NFb4zwsx7zgUNiE3T7XGR0jvRV3PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EhEEjE97;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759C4606A31F;
	Wed, 30 Dec 2026 08:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 759C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EhEEjE97
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=g5zIbTnfKpGXovZjlBSceCPOaFu6p1h6hVn01nPMRHE=;
	b=EhEEjE97YKgVYgBLUe+u5oKZqY9akPv8UCndAwDJkVwdboe7GBjYrXyQ0QD6ul
	Dt2TioMjAhahxyvGve0L8mw8/LKFb/K1kwZ57dH/3dWFBDK+Z6qZXqE/pfLl2bI5
	fLJDJOPhCELttCP7qkcLzXTNR1aa7OhAudKgyNWMz/Dhg=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBXX5jRvjRrHj2URQ--.59330S2;
	Wed, 30 Dec 2026 16:20:34 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: jjohnson@kernel.org, marcel@holtmann.org, luiz.dentz@gmail.com
Cc: linux-wireless@vger.kernel.org, linux-bluetooth@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, brgl@kernel.org, yunseong.kim@est.tech
Subject: Re: [PATCH v2 0/3] wifi: ath11k and Bluetooth hci_qca fixes
Date: Wed, 30 Dec 2026 16:20:33 +0800
Message-ID: <179861883308.15072.2940084189131726115@163.com>
In-Reply-To: <river-v2-10-wireless-cover-20261228@163.com>
References: <river-v2-10-wireless-cover-20261228@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wBXX5jRvjRrHj2URQ--.59330S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU5VbkUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xPLz2s0vtNDugAA33

Hi all,

I'm withdrawing this v2 series. Patches 1/3 and 2/3 are backports of
Yunseong Kim's ath11k series [1]; I should not resubmit them as separate
patches. I'll defer to Yunseong's series.

Patch 3/3 (Bluetooth hci_qca) also needs rework and will not be resent as-is.

[1] https://lore.kernel.org/linux-wireless/20261102-ath11k-oom-v1-0-f3c391bd6=
3f3@est.tech/

Thanks,
River


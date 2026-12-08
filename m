Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721161;
	b=Zd/4O66qoIvHppI3TWNaNo0rOZS93HGPRSkRAwR/aJjbYFncunCjjtELkJ6t2zIyfJup
	 nTuVw6/G8iaeoBfkaZ3fw0qjZ3f6yGGQxhQiQXyb0KnjVPNa47VJbDfDuHkbvTRNm4WDW
	 fOBimx4KDgiPlPiCJQps/i2P+2P5msV2zT3lIMoU/wbTW0EIoROBTwQTOrtQXaIgz4R7y
	 orThLQpsE566dDgnwiHjSvjqGDwDXFpwhsQVtiYpxYIBa+t7u/z9jOiE9EBlZXxWphv5I
	 wd3j/RaAaBDZSiauNvwadVCx9Nb9LMbGd8E+ThzaPq/d6LOtgWqkdj91D7QIwMdIMvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721161;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=8x92HZ/r/eR6OwrCCWS8yUXoPWTvDpGs+Zwa0nWEz0k=;
	b=pJdWaNB0rV6oLxLhM11Sod+M8rbtY2cBrmccw/A8Giask3aWvVSFLRESOaLFIXDSoe6T
	 cB3pLOfoYvikr50tK7HeyCv7REDBOH4IFUSxrEMWJvxvddNgGAVjuglnsDl2xM5p35jrh
	 HyM62sSJAG+XMRPJb2b3yCWNxDHGaQHnoaCoGKZzTOZ8GZAJLoz2lAYVgNmvNeGsJ1qxM
	 NTLnlZCUV02IXm+Br97xP9R2IPliyjuFyzqWhFw5hWayblz/83AbLTKN5z1VamCHm/kv7
	 tV9GNmiiY2WgPg9MRcmZTN9Z8ha1gt1FRn78ninRaI+J8p1hYTEvDQSaEVBZGDEg3iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=do2pHFEZ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A737A606A31D;
	Tue,  8 Dec 2026 09:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A737A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=do2pHFEZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 88F221A196E;
	Tue,  8 Dec 2026 09:12:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4A10960259;
	Tue,  8 Dec 2026 09:12:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BD35911EA090A;
	Tue, 08 Dec 2026 10:12:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796721152; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=8x92HZ/r/eR6OwrCCWS8yUXoPWTvDpGs+Zwa0nWEz0k=;
	b=do2pHFEZf7SnrkDSyISCHpPFX3ys6HzYEEXtLfLqJHL+OoYUB3frrsaRpsbHS2jRrya2Za
	gjr9HLy/SqkClSVNFoxV8rMfBFtNXeVo1SMBsIWc6Iww2oATCYxUPM+vWApJbqYULIFwDv
	atDPiXdjT6acCiYVtR8eavwP5PFpor3k1aSjXiEgLNB/FXGAzmiYnGD9zvCdprKBLTQ9Gg
	QYxvECl1YSfAF0/+TH7b5DlIa0yU4wHdknRKLX7i2N6VXR3b3pKb94FVD5wz7/kcBnJ5os
	2dp8r3LTnDS9aM7841MqVvnoelnwmQiouy2BsLh/X0mmQyali2UqQ05GjhUjbQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: patchwork-bot+bluetooth@kernel.org
Cc: Jiayi Zhang <zhangjiayi1014@gmail.com>,  alex.aring@gmail.com,
  davem@davemloft.net,  edumazet@kernel.org,  kuba@kernel.org,
  pabeni@redhat.com,  willemb@google.com,  horms@kernel.org,
  kaixuan.li@ntu.edu.sg,  linux-wpan@vger.kernel.org,
  linux-bluetooth@vger.kernel.org,  netdev@vger.kernel.org
Subject: Re: [PATCH net] 6lowpan: don't take RTNL in the short_addr debugfs
 getter
In-Reply-To: <179667901214.271656.5243092551303320580.git-patchwork-notify@kernel.org>
	(patchwork-bot's message of "Mon, 07 Dec 2026 21:30:12 +0000")
References: <20261207073618.4119793-1-zhangjiayi1014@gmail.com>
	<179667901214.271656.5243092551303320580.git-patchwork-notify@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 10:12:26 +0100
Message-ID: <87wlpk87b9.fsf@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Hi Luiz,

> This patch was applied to bluetooth/bluetooth-next.git (master)
> by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:
>
> On Mon,  7 Dec 2026 07:36:18 +0000 you wrote:
>> Reading /sys/kernel/debug/6lowpan/<dev>/ieee802154/short_addr can
>> deadlock against deleting that lowpan device.
>>=20
>> lowpan_short_addr_get() takes RTNL. The lowpan device is deleted with
>> RTNL held, either by "ip link del" or when the underlying wpan device
>> goes away, and the deletion removes the device's debugfs directory.
>> debugfs removal waits for reads that are still running on the removed
>> files. So if a read is waiting for RTNL at that moment, the deletion
>> waits for the read, the read waits for RTNL, and RTNL is never
>> released:
>>=20
>> [...]
>
> Here is the summary with links:
>   - [net] 6lowpan: don't take RTNL in the short_addr debugfs getter
>     https://git.kernel.org/bluetooth/bluetooth-next/c/6b29fb2a2d55

Not a problem, the patch is okay, but the target branch (bluetooth-next)
seems weird. Just raising this in case that was a mistake, but I guess
it's fine anyway.

Cheers,
Miqu=C3=A8l


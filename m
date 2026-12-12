Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055555;
	b=Swu1o+gHFy22qg1wS0YqQemmSDR/hRK80y7r4R/JywE2C6rFWZHzzbiH5Nooz4CBDY40
	 FD5d5RVFkUCRFOiPUUuNj879cQLS3SvU2nkr6euL9oZc9UJ7PiUkkK48ncBHch+MR0QnC
	 zTmvC95qP9huDEzphyH9sdyKd93J5a8mGZxdQ/lYGF/lstHVuLq9sBJkMbA7fJq/JhcWA
	 sz2EDjFDoBquMrfBYdVux3d0P5WbaDTCcPvD1XIx+dBfL1EyGH1xaFptYgmWLkxtVyhti
	 zxesew2WXZe9za1FOl4Z4bQBtuWBaWXUIsuU2qAJJG7o3uqiPW0qPbAACsTm4DA4N8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055555;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=XEMGNyhYlJ708RLPMsPGh1Nw7tV/QKNIW1K4HyfFbBM=;
	b=sJcpPnsTLq3CEyMtmIuBYARsEaO7azv/Gbnoru/4krie0dQQ3Hb6D3+3wH4v57yHYntb
	 c/pjvuE6mqkOYhAjIviFuyq/sWT/MpU6eKWuLBre3l2K/8H3gkllDFMIaLeNwnLqDu2zU
	 HKyz93KTdolQx48XJGhZb2+h88o9Yo0uSYU/H5DTrG/X8W03nCYr+nhWmNH9lq3uuw1Hm
	 AoN3+fQqv7IcJBN8tfa/KoClrHfLZkVDwXG/raJTc7/ZzJDQ7ioCWLk7/AvrToF7nFVbL
	 oRAVeuH8EHPfgjHxh6NJILk6HdZKkBjlyfEGBYF4G3KhdaCE5MDHD7hNTBjrL6lXyZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=rSTBEFTf;
	arc=none smtp.remote-ip=79.135.106.118
Received: from mail-106118.protonmail.ch (mail-106118.protonmail.ch [79.135.106.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43608606A31A;
	Sat, 12 Dec 2026 06:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43608606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=rSTBEFTf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797055552; x=1797314752;
	bh=XEMGNyhYlJ708RLPMsPGh1Nw7tV/QKNIW1K4HyfFbBM=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=rSTBEFTf3pydV9D+t7XdBICBjXOzRR0YD07QP8XowD8fK1w7ErFf3CMld2jvFdcO2
	 Me3RVYeEgaKbAuLyFHQMBccp2F4oKhphcGTETaeAkcXrOmUiPIGgRkoNB51ErPSzUY
	 cyNqOGVhN1j+xfBRrSd4xl7aO1AWElCYD7H806bGn5tPUUN5UVez8hnbe2SI+R83hX
	 I9y26cyBjYc/q/i2du2PIJlk8QX1140DfLth1mc9JOowDpUh0y4d9aiDRVMMGmdi0s
	 173UjF18mjBWxrDnvDb5KDSwbNBbHVPPE8OgNfLHfJoo1/O71to1ZYxEcWeiA12UtL
	 xZt925DIuR6uw==
Date: Sat, 12 Dec 2026 06:05:46 +0000
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Andrea Mastellone <artu72@gmail.com>
From: Kyle Pepper <cochcoder@proton.me>
Cc: Marcel Holtmann <marcel@holtmann.org>, linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v6 0/2] Bluetooth: Load LE connection event length hints
Message-ID: <20261212060523.182077-1-cochcoder@proton.me>
In-Reply-To: <CABBYNZ+bJHLCgiVzNomSR2m0tO95HQ22KHu1kpv1MnhQ1NoW6w@mail.gmail.com>
References: <20261210215230.929887-1-cochcoder@proton.me> <CABBYNZ+bJHLCgiVzNomSR2m0tO95HQ22KHu1kpv1MnhQ1NoW6w@mail.gmail.com>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 740430a77c75b4581e96001a9b0ed7a5a4db73df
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

Hi Luiz and Andrea,

For v7 the CE hint goes into the normal HCI commands for the selected peer.
That lets userspace choose the hint, and leaves the controller in charge of
scheduling.

While the second patch allows a client to temporarily set a
connection interval preference. This should stop Andrea's issue of
the keyboard's L2CAP Connection Parameter Update request overriding
what was set in userspace. As with this patch it sends 20=E2=80=9320 ms to
the controller and keeps 20=E2=80=9325 ms in stored parameters and MGMT
reporting.

I verified that the hint propagation works on my MT7922 with 7.5 ms
hints on both Cochlear links, which negotiated 20 ms and played successfull=
y.

I also fixed the hint-only Remove Device issue Sashiko reported and
dropped the independent credit-only change while its reset and
shutdown issues are open.

I'm hoping that I managed to get both of your points with v7.
Although I'm sending this very early in the morning so I could've
very well have misread something.

Thanks,
Kyle


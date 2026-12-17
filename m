Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542407;
	b=yM3b8+DHGBujpb1WvS5fEzAsvy40pISLwe66+goFO4BhpedP+q6vblPaUr94gH8zpyWA
	 a/L/IaF/yUzFbMRVwdMnB6rUxk4RtUBsNTLg3oD0EtsTdH6LvD9OHSezQETbJ7ek57Lel
	 w4d+sOzQZgVL/rOco1oCv2lx52BXHXLzRb0ot4yPt3w+C00ibvTRHtxJXuL++j9ByuuPe
	 9ubGRSXiXKmtgfBHCYEB5A5YOEUjWAmV04r20eTEOMXwPw6mghsyMt9/icfA/YzyTjzJC
	 v0F0Zj/BoVR06Bo3uU4J6RnIDVnPopw9X1L+C5t7kEPKnbqBM0vpDY26J9MWhxfW++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=uubOGkCjo0VhgMTDkdasFLD93wbuLsC2UAi6elWJnn4=;
	b=0/Ip/TV72xlUE1NfnCysTbA/J3/cia9X+32I+h1rXZJf+GlsGjzUhcym+guC5egj5zVn
	 hhj6BSWNJaiAn+toH+WMqMPur4B8M7Y4oofSef+ddZL2q9hsqY4+iwHOC3N6+apf0RWuF
	 hAs6wxBbom9YYzUyjoIQEddRJbA4rvV6SoO1WG+pc2k8kbuSBTTl0U2pWhJdI3L1mWIFq
	 2A8Cl94wHVkK08JH8Csy4zuxO6nQeytEJj9yuN42YR2dMB1vcbnQdY5wNfog+0oyWVxnY
	 nsSXUVCffIFKzc8cXPKQjs6itWpbRTeKdbY9ajNeUjY9fYA7FYn6H11yG6j3yFjcdNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EkSYYHM/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29A1606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 21:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkSYYHM/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 797EA1F000D9;
	Thu, 17 Dec 2026 21:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542407;
	bh=uubOGkCjo0VhgMTDkdasFLD93wbuLsC2UAi6elWJnn4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EkSYYHM/xCxfTqBLNM387EX40eMbMh3No3eONdeDCmkuIVNOjsmWxiqm1R5IVox18
	 cdJE+6wSsM6e3r8/7wOkk3EH0AyhxWijZCmodCJjmbvMUNWXHZVZXdECSYDBLy0nNp
	 G0w99eNosD+/y7ocNmkAqh0QGiY4qX+jLM87BzWo3Ygig2cp5WYq744mUvfnA/+pKw
	 kQpkdY4w14z+0SB3Qx30s7nVDQIBlDvDPUtza7jCF8I6/Kxus0yuXqhSH4zFunnoDb
	 S5VLfNfI7ZVIdbNHEpYIOmp3LJOZUcZajPNC2AL5S9Q9waztRgJrBJMZjACrqGevht
	 nGw83+j4Xx8oQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FCE1380823D;
	Thu, 17 Dec 2026 21:20:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH BlueZ 0/1] Fix BlueZ build with HFP-HF support disabled
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179754240598.717760.3159687753752878892.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 21:20:05 +0000
References: <20261215130344.202165-1-k.samburskiy@omp.ru>
In-Reply-To: <20261215130344.202165-1-k.samburskiy@omp.ru>
To: Kirill Samburskiy <k.samburskiy@omp.ru>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue, 15 Dec 2026 16:03:43 +0300 you wrote:
> See github issue for details:
> https://github.com/bluez/bluez/issues/3052
> 
> Kirill Samburskiy (1):
>   profiles/audio: Fix build errors when HFP is disabled
> 
>  profiles/audio/media.c     | 8 ++++++++
>  profiles/audio/transport.c | 2 ++
>  2 files changed, 10 insertions(+)

Here is the summary with links:
  - [BlueZ,1/1] profiles/audio: Fix build errors when HFP is disabled
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=ed0f6f1b9174

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835010;
	b=EMJuyUa+XOgw7rPoQzEnG8TTxNEKg3yg+f3mCpm+xfwkWzBH98fH51QL3755DpcwQZcm
	 0OR+c+4x/zYewbGN5wz3aYwnbyfNNak3CTdmMAFTOEQtkkaVE5/WR/Pd8ldRCWSUgAd8f
	 yXJeTv5Woztkabz4TWxKAA6yE8t5YE6ZxWWM7jvEcfEGGfqpMV7z3haMOVF76/mgwHlC2
	 kNemT7P0y4lBOGHpJ7fKpexmO11TJKESJclux8nZS7GJA8ax2LtkmuSV14tPc6NCWAgng
	 L0uaa477L12Z5a4t5fXH27cIHEPRlj51M9gz+u3Lqc7LA0lFRfJ+8CGMJNxqoLEA/RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=PIgv8x/CGNQtbpS3cGZbKvpZcAeMkLGsVm3cRZkcFVo=;
	b=MKzzkl0K8z7+qI/O/eOismUvOX9gOpK8HZInqw0aVyZCW/1vWxFGI+Pz+3QOoQ+iXq64
	 /rSEey1z9Be1B/VkKeVyh8UtrRXSPwzG2DCFInIiRaPPDAKWMVsqIoqYksEJCqvjaUGO9
	 NBka8iiNkrjCnS3ylS3Btrhna+rMEZp/bvpKggMcjYf+mCj78QNsie5gnqIZFvU5b5JOD
	 k/6DiA+u0+Ta0jaroS96JKlEuGx29CjN3GBi8ZGD8NYhpAYo5IXUbMU6m1sIRnTdMNjVA
	 jj827N8lu/QZgRsycFrLw2y5sAHvHE0YljQTOgDI17G5lSVtYVW/hlpif8jrsxhbrvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSk7gBrn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E8D606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 16:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSk7gBrn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02881F00936;
	Wed,  9 Dec 2026 16:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835010;
	bh=PIgv8x/CGNQtbpS3cGZbKvpZcAeMkLGsVm3cRZkcFVo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nSk7gBrnaKKGSATjxABkj6f7+qvwU+VFqkhYUmfgrF0TLbdC5z5D+eR/W7x67tNzR
	 f5BYzMyZPYHkSUySqJKpLBJa0ebUJprqEM0P+LuyzQfNFpZDKV83mCq3Ktx3lr+aq8
	 wGxDz31StiSTJeB1n5j0YIHa3R8pJTbK6OVwjax/JYR1dh8vfhPFYiiMxPfCDJqXVm
	 wUwCMX1ASc62tUSMqPIwROFy9ODbDSO8FWIRNW3hJsevW0YZuwBoiZiwDmCzomgHu3
	 3GPVt5TUcSK/36pFbLXPBWdhOEe4NnoXOZFP/xIVh8tro7TlpA81P6cQs5Fc0AytEY
	 OLkW3179eTauA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B3C3809A33;
	Wed,  9 Dec 2026 16:50:10 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2] gobex: Fix utf16 leak in g_obex_header_encode
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179683500941.2493506.15097472268541363664.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 16:50:09 +0000
References: <20261209105900.203365-1-akolesnik@astralinux.ru>
In-Reply-To: <20261209105900.203365-1-akolesnik@astralinux.ru>
To: Andrey Kolesnik <akolesnik@astralinux.ru>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed,  9 Dec 2026 10:58:58 +0000 you wrote:
> When encoding a unicode header, the UTF-16 buffer allocated by
> utf8_to_utf16() was not freed if the converted string did not fit
> into the output buffer, leaking it on that error path.
> ---
> v2: Remove trailing whitespace
> 
>  gobex/gobex-header.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)

Here is the summary with links:
  - [BlueZ,v2] gobex: Fix utf16 leak in g_obex_header_encode
    (no matching commit)
  - [BlueZ,v2,2/2] unit/test-gobex-header: Add non-BMP name test
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=8f0cdedee6c8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679605;
	b=L47dMD/OUxtJoL2CaZgJ9Iz1++pZDyWOoGPt1QTHltbaBAz3kz0OBPncrXXulLJg7Dqa
	 FJe2vIzYEBEcqZv0F9ph8VQ16usDaIjxw/oPVQFa+rtVHqgV6JfNqz8rb9P1Tw/+nAWJP
	 QPcEsmpoBHRsf0/noqYokmbVpiE4JgkFT/EYCnv4o7ubbd/DmGd4vnVc5+kmPzquqA2FW
	 7z0JH5OhG+T2LW+wKfoRc0ogwjWIh6ZmRKhnyXt0v2rpY34cUbdQCLFWi6abvzVGQQs8a
	 g2sFSI+KpsARQwun0gm1cdIVeFlPcAcphlbhx2iKL8m189NsfqXQAruwBnjOkn/Sn9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679605;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1DeZ5K1yCrVkf5YYxCTz8ZDl3KdQx2el+7z+kR1DFzo=;
	b=l3YZ/grGyBxkRn0DFMT8UApbPh/U2k987v8ObyPzrHS51gOn8bFwrzZvwpq7+9FdBRza
	 doyOqn4u8Pj++MERnSkfebuALvBx40JVKmjS8E2e7xrHHTAZUBQ+irxCH7r73QmwhJf1U
	 PFUb2j3uSwrAumTbb6dyD/pV30M+8XYLDpQrrb9VN8tGdEX7x7HdnbccTaNnPHGuV6kc0
	 5HCIqO8yvJAAy2w5HKWTjrt1oeoGbVPvKgEk6o2LGtZo9kuKSFK7hdap5BjbR8HsvDZFS
	 gJHuaI1Jf1jMMbMkhpkgn4kdZ5uuue2m4RIXLZDqlDRHxNuFUEebVsnRPBDJZ31/I0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VtGKzYn/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5473606A68F;
	Mon,  7 Dec 2026 21:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtGKzYn/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4481F0093B;
	Mon,  7 Dec 2026 21:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679605;
	bh=1DeZ5K1yCrVkf5YYxCTz8ZDl3KdQx2el+7z+kR1DFzo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VtGKzYn/fdZ9rc6BtOknC2yzn98sZ8tVNOva/D8LJAVqhAOSCUV85ytiWxUfFq0Ji
	 Eh63OnIOUEP7ztExbKMjHuKwluBCsr6VTGKpKOMhAQ7FXJfjIwaIZQWMLjOgGSkqgF
	 tIuu1EOTGGqtwNFUd1olCFWKBJU2TUP7mclbdJL22uQvaAZIiEhDsQPbGUdRiov5cV
	 6p/Sv4W9MraEhQ5GT7ThOhRgUJoEPLqAHlCfiQZK/Tn9IKfXDUPHlzdzr954OAL9u0
	 WawdXPeaZR+WXHX927hAs/GrLvqaslNcnu60ekibtY9oO5I/o1zNwrxgX31qL+xE1Z
	 kdq63QqO8X1oQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C13380044D;
	Mon,  7 Dec 2026 21:40:05 +0000 (UTC)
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
Subject: Re: [PATCH RESEND] Bluetooth: btusb: Do not set
 BROKEN_ENHANCED_SETUP_SYNC_CONN for newer MediaTek chips
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179667960415.279437.14996083203531912724.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:40:04 +0000
References: <20261207020345.22917-2-chris.lu@mediatek.com>
In-Reply-To: <20261207020345.22917-2-chris.lu@mediatek.com>
To: Chris Lu <chris.lu@mediatek.com>
Cc: marcel@holtmann.org, johan.hedberg@gmail.com, luiz.dentz@gmail.com,
 hao.qin@mediatek.com, sean.wang@mediatek.com, will-cy.Lee@mediatek.com,
 ss.wu@mediatek.com, linux-bluetooth@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 7 Dec 2026 10:03:44 +0800 you wrote:
> HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN was set for every MediaTek
> controller, which makes the host fall back to HCI_OP_SETUP_SYNC_CONN
> for SCO connections. MT7921/MT7920 and the older MT7663/MT7668 need
> this fallback, but the chips released after MT7921 are expected to
> handle HCI_OP_ENHANCED_SETUP_SYNC_CONN properly. Note that the chip
> model number does not follow the release order.
> 
> [...]

Here is the summary with links:
  - [RESEND] Bluetooth: btusb: Do not set BROKEN_ENHANCED_SETUP_SYNC_CONN for newer MediaTek chips
    https://git.kernel.org/bluetooth/bluetooth-next/c/37d36a7c7d90

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524410;
	b=pcyFSKM9aNBIVxep/Vv9UcCViRPMZHAmBjW3PzybV2ITV4jH35WHxCxpwKz63wBCTKZ3
	 ETKFQ1k2mrDV8zf5dFW7IU2fDEL4dfY/5BXaq5I4qOjD6JAyB4K/xtgK4MLF9NOaUmZJZ
	 Blsfl0JLxphkJARFduDz3Lf1qh/+/ZPVKW9BUyAAwt1oZx1fZHahxFh0j8lCa5Syd1V4A
	 0T/pv/g9pZIps5TSBDEHq3qya8IDv66Z2lYFRUw16cdLf9YAq/X2hJyJ6xMZlmisWDCeO
	 a/FIotMirkbUm+SuNnlQzIkUKV/UK2ycMY4AamFgr36IFEYnRH71a2tK7jKohTPx+Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524410;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dy0hjPurY2qIN6/PEyZvopfUenbOL97lF4cg8MZiYwU=;
	b=K6r1RYLoahkVuAZP4K90ScLIwFwJbGmG7aBABIawpKYx/PKHejIPSefC+1N//0Kyec5Y
	 tz4KJDZsAjtc0yoIz517pB71jsLrkjPGqsWUrjCVA9OU4Rw/J0Olg9yvZGGzxRjSRRjMD
	 Py6ODp4dYhXXN8WjCqw+z2iN9fTn5ZfekZXydJ8fXhCAw4OH6KH3U12j2VUASsHLU2Yva
	 f7sbK8y96DkP0vi9IpR/rPBWR8LOmYz/fXp2zMQ3TAtvkzwSvw7G018RZdrxutdbxh5Tk
	 6kN7hHdmv+Q5RfTmJFxS891OQZ/xIMYF+XGMfIy1XftT7zfCAXM4MIdbGqaTorSETHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nv4kM4aI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF6A606A69A
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nv4kM4aI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B55171F000E7;
	Thu, 17 Dec 2026 16:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524409;
	bh=dy0hjPurY2qIN6/PEyZvopfUenbOL97lF4cg8MZiYwU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nv4kM4aIlfuDKwkNRmIdrl+80HULJA+ZHXCgGuVFHhLP0ryVDFz7UW7DS3nrpdhQc
	 GrKWxIVFvlJwELNYw5Cu57PhcbiT7US0BYezgtG58Lr7g9GrVyv3+7MvwoauNUSWNS
	 px6lwzs5jxinsV0bAnituodR8PUccct9LbtvBut3VTf4w2p4TbwnkJwR5iIMxIoDKB
	 U0dTNKXSP9gkCz7pwmxy/Ml3K72yRs3Fh4FmjsQt0AhJbp+yaOmYY12jtQOUg3gPG8
	 MEAvoShcicQqA690PcCa+yAalJyB1XhzApiU6rKTRgy6hs7svEIGe1AchdhuydBwT/
	 s3yKsABHugqzw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB61380823D;
	Thu, 17 Dec 2026 16:20:09 +0000 (UTC)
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
Subject: Re: [PATCH v2 0/5] Bluetooth: btintel_pcie: Add TOP silent reset
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179752440823.63488.10500683404101717162.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 16:20:08 +0000
References: <20261217023321.504760-1-luiz.dentz@gmail.com>
In-Reply-To: <20261217023321.504760-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed, 16 Dec 2026 21:33:16 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> Intel PCIe Bluetooth controllers currently request a product level reset
> (PLDR) for hardware error 0x13. This also resets the WiFi function. On
> supported controllers, a TOP silent reset lets Bluetooth recover without
> unbinding the WiFi driver.
> 
> [...]

Here is the summary with links:
  - [v2,1/5] Bluetooth: btintel_pcie: Centralize reset admission and lifetime
    (no matching commit)
  - [v2,2/5] Bluetooth: btintel: Add TOP silent reset hooks
    https://git.kernel.org/bluetooth/bluetooth-next/c/e2f15cb01d5e
  - [v2,3/5] Bluetooth: btintel_pcie: Implement the TOP silent reset handshake
    (no matching commit)
  - [v2,4/5] Bluetooth: btintel_pcie: Coordinate TOP reset requests with WiFi
    (no matching commit)
  - [v2,5/5] Bluetooth: btintel_pcie: Add KUnit tests for TOP reset recovery
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



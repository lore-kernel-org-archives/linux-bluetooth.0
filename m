Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702015;
	b=Pq2MnbdWFnv7jEEYujO6m0PdAdvSgRKDqZchaSOevrAmK2ccJOisLqp3IlHZNLnPTJao
	 3MCUS+W6NicPnTYZX/w3i0pwMLc6XWXCfYfJyMaveZMuqRj25RKHtCBdLEx/AOumSy3j9
	 dWUTrqfFmMbAlhcW+FlztRSDbjUtDT8k84+A6i0ErqgMra5QSD2BMNkk4JfAvR9ZAGMar
	 AbfpCAJO5tqfUgz41IWmrHlevGYVk5Fd9fUyQhJQLIPTq7srpr42dpKypxzrzz7mTHfn2
	 Z/t+Lp8bVDpTUq33YalcQJGYzsQYf2fuDPi0f6yaRUB+wC1aiHodBJDc7qQuJzS+kuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702015;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Z+/I6BfmorEfKqJSeELOI83CG/amBmGBAHhXaSetiN0=;
	b=KIkt9w5P2uyaZJv3fowhd0PxlZlfMk6nk9TeqNsFJ/wX3MfSikyfjUwRz57oasBkwnNQ
	 gZSOulc5rsua6kPmO+JbeoNwBjISjqGJ+Hxba5QHQtBHAj/ZooK8o6UiPx24gOSTOPoYr
	 2PNrOFUyFZpVlEwtJz3NvbYbnOljhPgMz2hH1lMiS6qotUFRc9yfcSfqoxHuklIxozZb3
	 oZfKnMUn1iuyn4x+CyI6D+a8hVDJe09m+hCUs+/8LqF/TbozOcwoNsLMB6jS/Y5i2k9gB
	 oFfG3rsYxFCBPV8cIvqeDbFERKQX2ABqv7YwBsVPtJ/Y33UiKGxSX4p19XDbJ23iZ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+2ZGA0H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78744606A33E;
	Sat, 19 Dec 2026 17:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+2ZGA0H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CA451F000DB;
	Sat, 19 Dec 2026 17:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702015;
	bh=Z+/I6BfmorEfKqJSeELOI83CG/amBmGBAHhXaSetiN0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=b+2ZGA0HReIhz/Ol2n2N6noSvxlymUijXbPZkSHrEjBa9bYmgpKLrucsYERqJzSqG
	 G6+6sio90/rvLOzxGDZrCdxmMMDtwQmonJyx+rSpL02g3qobGJEaskzfBNuLny/9QF
	 KpYYKZ9vqnTmXM2XDFpLgkchkp9QlrOUZV0eGED3JyworRaaRzAK0dShCx5V9xOC3r
	 uIM8kTI0f6OBDCrQv6bSfNhzH5Qb2iTPaJxDPA5/CEA0GJH2RIa1kkJsYSODZuYGuV
	 iA7FwZWHz4XaglE8XSoEtPejwji/jwijXztyar8t/Q1Smi00gHSNfHlqqXs6kVfYCO
	 M68wdbNveG2IA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B0B39D0C3A;
	Sat, 19 Dec 2026 17:40:15 +0000 (UTC)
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
Subject: Re: [GIT PULL] bluetooth-next 2026-12-18
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770201374.2412725.6743269415582012860.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 17:40:13 +0000
References: <20261218162448.1993124-1-luiz.dentz@gmail.com>
In-Reply-To: <20261218162448.1993124-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org,
 netdev@vger.kernel.org

Hello:

This pull request was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 11:24:47 -0500 you wrote:
> The following changes since commit 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845:
> 
>   Bluetooth: L2CAP: Keep credits from completing security upgrades (2026-12-09 12:11:10 -0500)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git tags/for-net-next-2026-12-18
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] bluetooth-next 2026-12-18
    https://git.kernel.org/netdev/net-next/c/7e79f4a7efa1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



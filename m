Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005420;
	b=R5bAzpwTs26DHxA+zi31dPa8R14R7qXhGdaVfEVMk9OOjQ8LApQuXvlyaG5gXNNLsV00
	 P3KKyl+IB3SIQzLDemSc9apCj46Ft/ikPAEUNAbv4LRcFBULJN9hI6Gq9gcrkrCtg2Hdb
	 W9a3tF6I+Ii34n5OVboMePHBVhe1t5DEQKuVCDB+PE/+CSsp0fRLYfcg2rLomFljPhs5Y
	 HwWAS6RlT5SXGtcNqEJOnYThAm0vvm+YHH4llUPgYIkldIhHCm3ufopp6gfrx+qT2XMA/
	 WiAvMFjVvpaVfjKAhgJLpL7dGlSgLa3DysdU/oOTc4cKKNqosAo/O/gy/HSyH/sEt+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005420;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=J7hKqzhX4cJzU4Y/HW4sDZ8HEts1TLk5+GQE6iE75o8=;
	b=o0jPjfdxNrAHp5Q5zE+XVFRH6EXmjCitwJLdGhNVM5hDlx/tiIpEkr4pTiWKbNXRleG6
	 RbbPpZ6iCp+3bHBpZWnfMq64bbRKfI9G3KRqFFG1+6c3+iNwEXI82CDUg2CPt5xt3y8RZ
	 TXSR6yek2QInvgYYvHYZQ4G2PEMfbei1B9fYDo0HIjqBhQrOxRgy/0QEOK3WkLEOSK0rU
	 I3JWVMmR6SNOgqXfeE+Z8d6+5kv1ajeu9+WncXID1vdF5JdAg+mc4JD+nfkC930+Jj4V9
	 T7U9AGz+ut44vu+iya7nSCRTiQtumavGE4/A08F6JS8+N0+76ZtIq/CKUHITw1+IWwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFXcMIth;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C868606A681;
	Fri, 11 Dec 2026 16:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFXcMIth
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC9781F01563;
	Fri, 11 Dec 2026 16:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005419;
	bh=J7hKqzhX4cJzU4Y/HW4sDZ8HEts1TLk5+GQE6iE75o8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bFXcMIthDgGAXhrf3hgJGDMSBawZC6Cbh+9WgM9WH2+rNPHHozf3A3lw6clLVouWl
	 Mu4c9yFkUF0qQRi/QsdHMosn9peizMhxm9IzNgv1YKMwA8fwHmDRhTOSRDqHnhe3ZU
	 gnjUvu+bHUnCCxJBSVIJDq6hRWStV7jMdJ+YwWWaqPTCRirv/s1H+pQf3kz3wZKE3e
	 IYxLxg/HlZm6xup2OygXguivqbweMNNAKtt6tBkt5/q8IxTN6/+fo3AyPofH0OQqEJ
	 pZgQorfEI6VZVqbaxGobeWlS+7o4a/NLy3/w5rCuz8CRrTzo6Yl5yIM9cTvNdT6jqz
	 j5vddpX4nxz9w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B30391B053;
	Fri, 11 Dec 2026 16:10:19 +0000 (UTC)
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
Subject: Re: [GIT PULL] bluetooth-next 2026-12-09
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179700541839.763066.10249645372036757964.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:10:18 +0000
References: <20261209172216.3169356-1-luiz.dentz@gmail.com>
In-Reply-To: <20261209172216.3169356-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org,
 netdev@vger.kernel.org

Hello:

This pull request was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  9 Dec 2026 12:22:15 -0500 you wrote:
> The following changes since commit 77bc0f253ff9fe1656f6e0fe9e9f5d3da91faf60:
> 
>   Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference (2026-11-24 11:54:40 -0500)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git tags/for-net-next-2026-12-09
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] bluetooth-next 2026-12-09
    https://git.kernel.org/netdev/net-next/c/018bd271a2e3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



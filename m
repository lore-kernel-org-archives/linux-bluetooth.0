Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572013;
	b=s0ZUguI+jlP4TSngoVMLmDhpFgEJhuO7xfGNLGRTHkaoKXmer7MW3SV0tnbHA3DSV6mj
	 35pDM99X6Fdzgz5amsWZDWx4Gtf50SIUlFYDXMbOB5IQSvxHpcNP56s9G0iaJYJuzxtK4
	 riC+QlNPZ5eSzo829ZUh08N5t2COUng0S2aS/YEWMQN3DsaXV5gY2uWHPY3NGy1JD6gDA
	 o/LY5okxGn0a4Ng1EigvWhlfidPXm37ZrW8OhXGBZ2BGNMT+7bw3abi92v8vN9BHTUE6T
	 h5ZWIBdgRwtqL/Z5w2uQPvA1XzW9Sg0u70vQ6KeIfA4fOLvxD5hZyerC06086HONaqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572013;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=L+dNyy4YWFGBTjEpgUxekrFIL1F8N9qNWUKENCKFeOQ=;
	b=xajh/y7Aeu/hVpZ5S4Y2DClJYBWTcYxrpp4bZijMfcNPQTZh6e7UOG5Yq0pdrLOd0ukr
	 1TujBd2p6Pk3togVHZOklHDzhppKpPJ8fYF+zKjf6Yc4efg9xyZNrQLVEsA3GFt5MjWaU
	 jXWHbawZwiIQVOWZcSpcavs6zhhEq4O2Hb0wraKoykn2Y+9wk5Mnq03uiUEd29/kIirzo
	 bByH5UTJh93+5CVzJzH4Km40rSk1Jydm5P6486nzO3zgT+ObUatFJTwYBjz1H/B5d2PcP
	 9H1wnREAJ/FjgrX2YQ+Efxc4mHiEz6ke/NjJvl0EOFz1m84mxFhftFImTrRbhf78Mhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBeiE3Cx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B24606A685
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 19:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBeiE3Cx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 855701F000D9;
	Tue, 29 Dec 2026 19:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572013;
	bh=L+dNyy4YWFGBTjEpgUxekrFIL1F8N9qNWUKENCKFeOQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fBeiE3Cx6D1QDTQd0eL61JN066DMmJWz1hp/bH5K1ydLCuEWKy2MU0iMllOMxT1WR
	 PitVUpKUbfGe9wCK7pCRLil9++bHFxYbLqT9eoqk/uIhq0YiROQ6d2ybMaZDJ8z9Kb
	 a1vanOTiX7kURzxd0pbp18VMjiF+/QdM/3a+TZ437hrj1LTun3lzxmVsLHITB5rssW
	 1Tubflr8VJJSnvZGaI3A8SBbRQVboTHOyNDfVgFdTyeZbK2malupRtGZUK6lS3Oqkr
	 QU2yI4SiARWJX5XBmrPeLn2u98Ekd1sw6K7etJtrWjCOg+9k4wKqrj/Elu+CrLm/h8
	 mF4pYcWB+YtBQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79B4D380820F;
	Tue, 29 Dec 2026 19:20:13 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ 1/2] shared/ad: Fix regression in pattern matching
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179857201203.3016627.175400580843664049.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 19:20:12 +0000
References: <20261226034234.509114-1-jason@dickson.st>
In-Reply-To: <20261226034234.509114-1-jason@dickson.st>
To: Jason Lewis <jason@dickson.st>
Cc: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Sat, 26 Dec 2026 14:42:33 +1100 you wrote:
> Without controller offload, advertisement monitor patterns for names and
> service UUIDs never match, and patterns for service data only match if
> the UUID is left out. A client that needs those has to keep a discovery
> running instead of scanning passively.
> 
> They all matched until commit bc2ab4ba3c61 ("shared/ad: Make use of
> util_iov_pull_* to parse data"), which moved these fields out of the
> queue that patterns are matched against. Commit b0656c2cf14d ("Pattern
> match on service- and manufacturer data") only restored part of it.
> 
> [...]

Here is the summary with links:
  - [BlueZ,1/2] shared/ad: Fix regression in pattern matching
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=008e3d545333
  - [BlueZ,2/2] unit/test-ad: Add tests for bt_ad_pattern_match
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=712eb54cf032

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



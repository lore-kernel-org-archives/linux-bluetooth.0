Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768415;
	b=Jgbndux4yK7JCf4JEEQucetLxvGM4f0wEwAapNGE8AZ82VT8KIVJ9wLOTBVij8VUT1hw
	 08Lt8UbApVUExNP53H0odSuUjh1+2zzdEB9VHM6e2fAWfSuYymOSnfoSzu0DqtKe7L0vj
	 wNiHlLjDJkN3ucQwHcUrXcsQRkcaNmY7iYjOTevZ0L3gStzAC6mBoIBSxtNMfGRqlbTSY
	 /1HJ3sJKrNBDgf//2lh1AGHjGj6FIugPRXTROslMvfayI3Y4sBxkbwEzJBPneRRVoYwwu
	 8FyYDhm52TEVLNB/6eiPUf5UTrzVLb081sMlVBCyZAoj0wguUSDtHNq5WUugDPLiU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768415;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=BMQcxSgLbsklhX8/+m40Uf3zvIquYa1JWf7GMViI63c=;
	b=3SziprJB/b64P04lPsdGYANCYPy7rPt+G3uKuZbjV3/aMK1LUqAfWSLkhSzWnewVuvke
	 gpgZxZ0U6rXzwNURfrrE2x6uKc2k1gEgdt9/dVqZEqS3dm9js3jvlXlP0wv/kU1e3+wma
	 Fkm6yhRLHLXg14Bc8Yo3ZGaWxZy0So+555I8yjDK3Fb/MsSB+OcdG0uqLWVMEDljNd0D1
	 8CyNjk9rfJkubYi1h6Hr2+NUB3KISmDtVaqR2cK6Z9PzIhWe5rxzDThUpEhV4+/b0IeKz
	 lof0+zAyxt1sLy9oZRWzBePOHqB70avXM9gMMmrcPzT9029tRxbRp388Kc55NYlQVig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eBwpXn/X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A589606A334
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 22:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBwpXn/X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBCDA1F00936;
	Tue,  8 Dec 2026 22:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768414;
	bh=BMQcxSgLbsklhX8/+m40Uf3zvIquYa1JWf7GMViI63c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eBwpXn/X+DEcpbhEpk41RpH2c5er8sgezrxaebXY3jjSD+5KKYnf9iPK951R7XStB
	 Y97wqLq5pnOpexRNRVA4V7u2l/p2kO3OkEJavzTup0ydyEDyBHUflgdbWSgCfh6QzL
	 JzCb4OraF5Q8VIQtHsKy7+L3x1iXJOyNaDfUJMGNsIDh8e7MUGNqhUKZkL8W+1BNo4
	 V6Ck1vWdKEWR7wlbG8Wyr2eKjEHsfTovVHGfuK6PxIE02tbot2P5akj/SwUhXAuzEA
	 d5mf+TqDnB3QR160NapQkh0fF0K7fc7NXbQ3KXFmZVKSbXg0oHW+5vi/O0PzaJFOCI
	 +MnQM/nJXX7zw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3A463808236;
	Tue,  8 Dec 2026 22:20:14 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v1 0/2] l2cap-tester: Add tests for changing LE
 security
 with SMP pending
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179676841340.1486307.6308000801626383093.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 22:20:13 +0000
References: <20261203181442.774979-1-luiz.dentz@gmail.com>
In-Reply-To: <20261203181442.774979-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu,  3 Dec 2026 13:14:40 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> This adds emulator helpers to hold SMP while a security upgrade is
> pending and to send LE credits from the peer, and l2cap-tester cases
> using them to check that credits don't resume an LE CoC before the
> upgrade completes and that data received meanwhile is not dropped.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v1,1/2] emulator: Add helpers to hold SMP and send LE credits
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=4da565dbb921
  - [BlueZ,v1,2/2] l2cap-tester: Add tests for changing LE security with SMP pending
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=aa32e7bd2c66

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



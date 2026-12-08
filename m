Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768408;
	b=EbdWCywDvLu2f9q0MWLPkXxW9gBV+AoVQ2uukx7HWntbXYBlfQCAaKdx8f68kDNEBmbs
	 +dRaQr7sHs+4CY+qP4X39IrzfIQK23zGlLLSlyCFhrx366e8N2ZrnIa6eCB4/R6fD4Wip
	 4s1kN8CjsT9CQ3EurZrbHjWNB4iXFcEbeeJ/0H3FjCHH2bQ4i+qfGWO8zGeBmIVt9qY9k
	 gQjeWXGkUYiMYSUXW/pLzRFMGIIrrb19mGpbvAZFjm2unfnKxv7ynD9TP9mdFU+jFyvNe
	 +i4W3HChF2skd49fHnKR5bMI3DnotdyL9K8gmx+5k2tps+dBKnyUQ93qMTwIkA0eCfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=4HrRvIhbmr2l5tSfHlUZnBqwYh19xrmYZVrd2WofmNM=;
	b=yPoB18NcBBvhHkUpBLV2Odeq4pEY/qLh9q2BzEN24/a78Q9UnIuLVDN4ii2LZJLpw0IH
	 vAR7m9vu4Sl4es4aAAbXTmdrBWM+gIFMY1+6+ODgzzFO9yqKN1YCUk4BS9u9R5LRlGIoi
	 sAf+BLFpOzvBkFYQDMkIQJ20amDldfzsq9vMsC7kThb3T37MWHLwSN+q2weMw0MD4sYLC
	 AqJFSrncaRzhCHKHhQfq9NDwMJQAAo9Jd9bYcVlXUWw3zsqJstEZd+UTQUVsCYlWRhEHX
	 biqVvvav87gEmBLSSeKJXFsquzGrhHgtmVP92LsCLwg6MJlT4MeUguvRYqLplZG5Rig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqhPQMC0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CF9606A33B
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 22:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqhPQMC0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD9501F00936;
	Tue,  8 Dec 2026 22:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768407;
	bh=4HrRvIhbmr2l5tSfHlUZnBqwYh19xrmYZVrd2WofmNM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZqhPQMC0qo0k28kC4b5DkFWZn33HybsJFmBBgws8DWxnr0PBnFfuX4QOJVbZlEO8W
	 IIZvPG3qtek/+7V0+SBCUfsJtD60hRLYYIZyMLAH6ICFir98ub7eyZnGXpVBLfFKzK
	 qyVbgRZqqIxsiGDrD5vEcYHKiQlFRLUa0SPFPXRVf9QyGUVymXLE85VCCReqkrmHbz
	 ixrwQdXquEb7jlJfCzoG00p6Iu2/AwgdfkX05IQTMxr6SfpIB/J897yvAFNxjTgWxp
	 6JbXIBSmDZRfwj+wIiX4rp47SU5BOUcVviliOOgaWsp7Q7RYPzS+BalajvJE/zm47B
	 +qyVQwSHyplzw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C8F3808236;
	Tue,  8 Dec 2026 22:20:07 +0000 (UTC)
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
Subject: Re: [PATCH v22 0/2] Bluetooth: L2CAP: Fix LE credits resuming
 channels
 pending security
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179676840640.1486307.15604875502603848858.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 22:20:06 +0000
References: <20261208165913.2736018-1-luiz.dentz@gmail.com>
In-Reply-To: <20261208165913.2736018-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue,  8 Dec 2026 11:59:11 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> An LE Flow Control Credit packet resumes the channel, which on a CoC
> waiting for a security upgrade requested with BT_SECURITY drains queued
> data and clears the socket suspension before the upgrade completes.
> 
> While the upgrade is pending, an established CoC is now moved to
> BT_CONFIG with FLAG_PENDING_SECURITY set, like ATT, so credits are only
> accounted, not acted upon, and the existing l2cap_security_cfm() path
> resumes or closes the channel once the upgrade completes.
> 
> [...]

Here is the summary with links:
  - [v22,1/2] Bluetooth: L2CAP: Restrict LE credits to connected CoCs
    https://git.kernel.org/bluetooth/bluetooth-next/c/853ecfd5068a
  - [v22,2/2] Bluetooth: L2CAP: Keep credits from completing security upgrades
    https://git.kernel.org/bluetooth/bluetooth-next/c/bbf6914f106d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


